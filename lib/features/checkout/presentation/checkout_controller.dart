import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_exception.dart';
import '../../catalog/data/event_detail.dart';
import '../../catalog/data/event_detail_repository.dart';
import '../data/checkout_models.dart';
import '../data/checkout_repository.dart';
import '../data/order_pricing.dart';

/// Penyebab penolakan voucher/checkout: alasan spesifik dari backend bila
/// ada (voucher kedaluwarsa, kuota habis, …), selain itu jenis error untuk
/// dipetakan ke pesan l10n di layar.
class CheckoutRejection {
  const CheckoutRejection(this.kind, {this.serverMessage});

  final ApiExceptionKind kind;

  /// Alasan spesifik dari backend — null bila tidak ada (mis. server mati).
  final String? serverMessage;
}

/// Status layar checkout (tiket 09).
sealed class CheckoutState {
  const CheckoutState();
}

final class CheckoutLoading extends CheckoutState {
  const CheckoutLoading();
}

/// Gagal memuat detail event — pesan per jenis error + tombol coba lagi.
final class CheckoutLoadFailed extends CheckoutState {
  const CheckoutLoadFailed(this.kind);

  final ApiExceptionKind kind;
}

/// Detail event siap: kategori tiket bisa dipilih, voucher bisa dicoba,
/// dan ringkasan harga dihitung ulang pada setiap perubahan.
final class CheckoutReady extends CheckoutState {
  const CheckoutReady({
    required this.detail,
    this.quantities = const {},
    this.voucher,
    this.voucherError,
    this.submitting = false,
    this.submitError,
    this.completedOrder,
  });

  final EventDetail detail;

  /// Jumlah tiket terpilih per id kategori (0 = tidak dipilih).
  final Map<String, int> quantities;

  /// Pratinjau voucher yang sedang dipakai, atau null bila tidak ada.
  final VoucherPreview? voucher;

  /// Penolakan voucher terakhir — null bila tidak ada percobaan yang gagal.
  final CheckoutRejection? voucherError;

  /// Permintaan checkout sedang berjalan — tombol submit terkunci.
  final bool submitting;

  /// Penolakan checkout terakhir (kuota habis, server gagal, …).
  final CheckoutRejection? submitError;

  /// Pesanan yang berhasil dibuat — layar menampilkan ringkasan kode order.
  final CheckoutOrder? completedOrder;

  /// Subtotal dari pilihan tiket saat ini (harga × jumlah, dijumlahkan).
  int get subtotal {
    final byId = {
      for (final category in detail.categories) if (category.id != null)
        category.id!: category,
    };
    final selections = <OrderQuantity>[];
    for (final entry in quantities.entries) {
      if (entry.value <= 0) continue;
      final category = byId[entry.key];
      if (category != null) {
        selections.add((price: category.price.toInt(), qty: entry.value));
      }
    }
    return orderSubtotal(selections);
  }

  /// Ringkasan harga pesanan saat ini — subtotal dikurangi potongan voucher
  /// (bila ada) lalu ditambah biaya layanan, dihitung ulang pada setiap
  /// perubahan pilihan tiket.
  OrderTotals get totals => computeOrderTotals(
    subtotal: subtotal,
    discount: voucher?.discountAmount ?? 0,
  );

  /// Salin state dengan perubahan — penugasan langsung: beri `null` untuk
  /// menghapus (mis. voucher dihapus), dan kirim nilai lama untuk
  /// mempertahankannya.
  CheckoutReady copyWith({
    Map<String, int>? quantities,
    VoucherPreview? voucher,
    CheckoutRejection? voucherError,
    bool? submitting,
    CheckoutRejection? submitError,
    CheckoutOrder? completedOrder,
  }) => CheckoutReady(
    detail: detail,
    quantities: quantities ?? this.quantities,
    voucher: voucher,
    voucherError: voucherError,
    submitting: submitting ?? this.submitting,
    submitError: submitError,
    completedOrder: completedOrder,
  );
}

/// Controller checkout: memuat kategori tiket dari detail event, mengelola
/// pilihan jumlah per kategori (validasi kuota + maksimum per transaksi),
/// validasi voucher, dan submit pesanan.
class CheckoutController extends Notifier<CheckoutState> {
  CheckoutController(this.eventId);

  final String eventId;

  @override
  CheckoutState build() => const CheckoutLoading();

  /// Batas maksimum tiket per checkout yang disyaratkan backend (1–10).
  static const _maxPerCheckout = 10;

  CheckoutRepository get _repository => ref.read(checkoutRepositoryProvider);

  /// Muat detail event sebagai sumber kategori tiket; dipanggil saat layar
  /// dibuka dan oleh tombol coba lagi. Pilihan direset ke awal.
  Future<void> load() async {
    state = const CheckoutLoading();
    try {
      final detail = await ref
          .read(eventDetailRepositoryProvider)
          .fetchEventDetail(eventId);
      if (!ref.mounted) return;
      state = CheckoutReady(detail: detail);
    } on ApiException catch (e) {
      if (!ref.mounted) return;
      state = CheckoutLoadFailed(e.kind);
    } on Exception {
      if (!ref.mounted) return;
      state = const CheckoutLoadFailed(ApiExceptionKind.request);
    }
  }

  Future<void> retry() => load();

  /// Batas atas jumlah untuk satu kategori: kuota tersedia, maksimum per
  /// transaksi kategori, dan batas checkout backend — yang paling kecil.
  int maxQtyFor(TicketCategory category) {
    final quota = category.quotaAvailable > 0 ? category.quotaAvailable : 0;
    final perTransaction = category.maxPerTransaction > 0
        ? category.maxPerTransaction
        : _maxPerCheckout;
    return [quota, perTransaction, _maxPerCheckout].reduce(
      (a, b) => a < b ? a : b,
    );
  }

  /// Menetapkan batas maksimum saat kuota berubah; dipakai layar untuk
  /// mendapatkan batas efektif satu kategori.
  int setMaxQty(String categoryId, int requested) {
    final category = _categoryOf(categoryId);
    if (category == null) return 0;
    final max = maxQtyFor(category);
    final effective = requested < max ? requested : max;
    if (effective < (_state.quantities[categoryId] ?? 0)) {
      _setQty(categoryId, effective);
    }
    return effective;
  }

  /// Naikkan jumlah satu kategori — mentok di batas kuota/per transaksi.
  int increment(String categoryId) {
    final current = _state.quantities[categoryId] ?? 0;
    final max = _maxFor(categoryId);
    if (current >= max) return current;
    _setQty(categoryId, current + 1);
    return current + 1;
  }

  /// Turunkan jumlah satu kategori — tidak pernah negatif.
  int decrement(String categoryId) {
    final current = _state.quantities[categoryId] ?? 0;
    if (current <= 0) return 0;
    _setQty(categoryId, current - 1);
    return current - 1;
  }

  /// Subtotal dari pilihan tiket saat ini.
  int get subtotal => _state.subtotal;

  /// Mencoba kode voucher: potongan tampil bila valid; ditolak dengan
  /// alasan (pesan backend untuk 4xx, jenis error untuk pesan generik).
  Future<void> applyVoucher(String code) async {
    final trimmed = code.trim();
    if (trimmed.isEmpty || subtotal <= 0) return;
    try {
      final voucher = await _repository.validateVoucher(
        code: trimmed,
        eventId: eventId,
        subtotal: subtotal,
      );
      if (!ref.mounted) return;
      state = _state.copyWith(
        voucher: voucher,
        voucherError: null,
        quantities: _state.quantities,
        submitting: _state.submitting,
        submitError: _state.submitError,
        completedOrder: _state.completedOrder,
      );
    } on ApiException catch (e) {
      if (!ref.mounted) return;
      // Voucher yang sudah terpasang dipertahankan; alasan baru tampil.
      state = _state.copyWith(
        voucher: _state.voucher,
        voucherError: CheckoutRejection(e.kind, serverMessage: e.serverMessage),
        quantities: _state.quantities,
        submitting: _state.submitting,
        submitError: _state.submitError,
        completedOrder: _state.completedOrder,
      );
    } on Exception {
      if (!ref.mounted) return;
      state = _state.copyWith(
        voucher: _state.voucher,
        voucherError: const CheckoutRejection(ApiExceptionKind.request),
        quantities: _state.quantities,
        submitting: _state.submitting,
        submitError: _state.submitError,
        completedOrder: _state.completedOrder,
      );
    }
  }

  /// Menghapus voucher yang sedang dipakai; potongan hilang.
  void removeVoucher() {
    state = _state.copyWith(
      voucher: null,
      voucherError: null,
      quantities: _state.quantities,
      submitting: _state.submitting,
      submitError: _state.submitError,
      completedOrder: _state.completedOrder,
    );
  }

  /// Membuat pesanan dari pilihan saat ini. Mengembalikan pesanan bila
  /// sukses; null bila ditolak (belum ada tiket, kuota, atau server).
  Future<CheckoutOrder?> submit() async {
    final current = _state;
    final items = <CheckoutItem>[];
    for (final entry in current.quantities.entries) {
      if (entry.value <= 0) continue;
      items.add(CheckoutItem(categoryId: entry.key, qty: entry.value));
    }
    if (items.isEmpty) return null;

    state = current.copyWith(submitting: true, submitError: null);
    try {
      final order = await _repository.checkout(
        eventId: eventId,
        items: items,
        voucherCode: current.voucher?.code,
      );
      if (!ref.mounted) return null;
      state = _state.copyWith(
        submitting: false,
        completedOrder: order,
        quantities: _state.quantities,
        voucher: _state.voucher,
        voucherError: _state.voucherError,
      );
      return order;
    } on ApiException catch (e) {
      if (!ref.mounted) return null;
      state = _state.copyWith(
        submitting: false,
        submitError: CheckoutRejection(e.kind, serverMessage: e.serverMessage),
        quantities: _state.quantities,
        voucher: _state.voucher,
        voucherError: _state.voucherError,
        completedOrder: _state.completedOrder,
      );
      return null;
    } on Exception {
      if (!ref.mounted) return null;
      state = _state.copyWith(
        submitting: false,
        submitError: const CheckoutRejection(ApiExceptionKind.request),
        quantities: _state.quantities,
        voucher: _state.voucher,
        voucherError: _state.voucherError,
        completedOrder: _state.completedOrder,
      );
      return null;
    }
  }

  CheckoutReady get _state {
    final current = state;
    if (current is CheckoutReady) return current;
    throw StateError('checkout belum siap');
  }

  TicketCategory? _findCategory(EventDetail detail, String id) {
    for (final category in detail.categories) {
      if (category.id == id) return category;
    }
    return null;
  }

  TicketCategory? _categoryOf(String categoryId) =>
      _findCategory(_state.detail, categoryId);

  int _maxFor(String categoryId) {
    final category = _categoryOf(categoryId);
    return category == null ? 0 : maxQtyFor(category);
  }

  void _setQty(String categoryId, int qty) {
    state = _state.copyWith(
      quantities: {..._state.quantities, categoryId: qty},
      submitError: null,
    );
  }
}

final checkoutControllerProvider =
    NotifierProvider.family<CheckoutController, CheckoutState, String>(
      CheckoutController.new,
    );
