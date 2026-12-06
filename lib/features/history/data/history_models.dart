import 'package:freezed_annotation/freezed_annotation.dart';

import '../../catalog/data/json_parsing.dart';

part 'history_models.freezed.dart';
part 'history_models.g.dart';

/// Item tiket dalam ringkasan order (serupa [OrderLineItem] di modul order aktif,
/// namun didefinisikan sendiri agar modul riwayat mandiri).
@freezed
abstract class HistoryLineItem with _$HistoryLineItem {
  const factory HistoryLineItem({
    @JsonKey(name: 'categoryId', fromJson: idFromJson) String? categoryId,
    @JsonKey(name: 'category_id', fromJson: idFromJson) String? categoryIdAlt,
    @JsonKey(fromJson: intFromJson) @Default(0) int qty,
    @JsonKey(name: 'harga', fromJson: intFromJson) @Default(0) int price,
    @JsonKey(name: 'itemSubtotal', fromJson: intFromJson) @Default(0)
    int itemSubtotal,
    @JsonKey(name: 'namaKategori') @Default('') String categoryName,
    @JsonKey(name: 'nama_kategori') @Default('') String categoryNameAlt,
  }) = _HistoryLineItem;

  factory HistoryLineItem.fromJson(Map<String, Object?> json) =>
      _$HistoryLineItemFromJson(json);
}

extension HistoryLineItemX on HistoryLineItem {
  String get resolvedCategoryName {
    if (categoryName.trim().isNotEmpty) return categoryName;
    if (categoryNameAlt.trim().isNotEmpty) return categoryNameAlt;
    return (categoryId ?? categoryIdAlt ?? '').toString();
  }

  int get resolvedSubtotal {
    if (itemSubtotal > 0) return itemSubtotal;
    return price * qty;
  }
}

/// Ringkasan order dalam daftar riwayat — dari `GET /orders/`.
///
/// Backend mengembalikan daftar dengan beragam field (order_code, status,
/// final_amount, event_name, dll). Parsing toleran agar perubahan minor tidak
/// melumpuhkan daftar.
@freezed
abstract class HistoryOrderSummary with _$HistoryOrderSummary {
  const factory HistoryOrderSummary({
    @JsonKey(name: 'order_code') @Default('') String orderCode,
    @JsonKey(name: 'event_id', fromJson: idFromJson) String? eventId,
    @JsonKey(name: 'event_name') String? eventName,
    @JsonKey(name: 'nama_event') String? eventNameAlt,
    @JsonKey(name: 'total_amount', fromJson: intFromJson) @Default(0)
    int totalAmount,
    @JsonKey(name: 'diskon_amount', fromJson: intFromJson) @Default(0)
    int discountAmount,
    @JsonKey(name: 'platform_fee', fromJson: intFromJson) @Default(0)
    int platformFee,
    @JsonKey(name: 'final_amount', fromJson: intFromJson) @Default(0)
    int finalAmount,
    @Default('') String status,
    @JsonKey(name: 'payment_expires_at', fromJson: dateFromJson)
    DateTime? paymentExpiresAt,
    @JsonKey(name: 'created_at', fromJson: dateFromJson)
    DateTime? createdAt,
    @Default(<HistoryLineItem>[]) List<HistoryLineItem> items,
  }) = _HistoryOrderSummary;

  factory HistoryOrderSummary.fromJson(Map<String, Object?> json) =>
      _$HistoryOrderSummaryFromJson(json);
}

extension HistoryOrderSummaryX on HistoryOrderSummary {
  String get resolvedEventName {
    if (eventName != null && eventName!.trim().isNotEmpty) return eventName!;
    if (eventNameAlt != null && eventNameAlt!.trim().isNotEmpty) {
      return eventNameAlt!;
    }
    return '';
  }

  bool get isPending => status.toLowerCase() == 'pending';
  bool get isPaid => status.toLowerCase() == 'paid';
  bool get isCancelled => status.toLowerCase() == 'cancelled';
  bool get isExpired => status.toLowerCase() == 'expired';
  bool get isRefunded => status.toLowerCase() == 'refunded';
}

/// Detail order lama dari `GET /orders/{order_code}` — memiliki struktur serupa
/// ringkasan dengan items yang lebih lengkap dan berbagai alternatif alias
/// (event_name / nama_event).
@freezed
abstract class HistoryOrderDetail with _$HistoryOrderDetail {
  const factory HistoryOrderDetail({
    @JsonKey(name: 'order_code') @Default('') String orderCode,
    @JsonKey(name: 'event_id', fromJson: idFromJson) String? eventId,
    @JsonKey(name: 'event_name') String? eventName,
    @JsonKey(name: 'nama_event') String? eventNameAlt,
    @JsonKey(name: 'total_amount', fromJson: intFromJson) @Default(0)
    int totalAmount,
    @JsonKey(name: 'diskon_amount', fromJson: intFromJson) @Default(0)
    int discountAmount,
    @JsonKey(name: 'platform_fee', fromJson: intFromJson) @Default(0)
    int platformFee,
    @JsonKey(name: 'final_amount', fromJson: intFromJson) @Default(0)
    int finalAmount,
    @Default('') String status,
    @JsonKey(name: 'payment_expires_at', fromJson: dateFromJson)
    DateTime? paymentExpiresAt,
    @JsonKey(name: 'created_at', fromJson: dateFromJson) DateTime? createdAt,
    @JsonKey(name: 'payment_method') String? paymentMethod,
    @JsonKey(name: 'payment_channel') String? paymentChannel,
    @JsonKey(name: 'paid_at', fromJson: dateFromJson) DateTime? paidAt,
    @Default(<HistoryLineItem>[]) List<HistoryLineItem> items,
  }) = _HistoryOrderDetail;

  factory HistoryOrderDetail.fromJson(Map<String, Object?> json) =>
      _$HistoryOrderDetailFromJson(json);
}

extension HistoryOrderDetailX on HistoryOrderDetail {
  String get resolvedEventName {
    if (eventName != null && eventName!.trim().isNotEmpty) return eventName!;
    if (eventNameAlt != null && eventNameAlt!.trim().isNotEmpty) {
      return eventNameAlt!;
    }
    return '';
  }

  String get resolvedStatusLower => status.toLowerCase();
  bool get isPaid => resolvedStatusLower == 'paid';
  bool get isPending => resolvedStatusLower == 'pending';

  /// Order lunas maupun yang sudah direfund tetap menyimpan bukti pembayaran
  /// dan e-tiket — keduanya boleh membuka kuitansi dan resend.
  bool get canViewReceipt => isPaid || resolvedStatusLower == 'refunded';
}

/// Kuitansi — dari `GET /orders/{code}/receipt` atau
/// `GET /payments/receipt/{code}`. Struktur sama dengan `OrderReceipt` modul
/// order aktif, namun disalin di modul ini agar riwayat mandiri.
@freezed
abstract class HistoryReceipt with _$HistoryReceipt {
  const factory HistoryReceipt({
    @JsonKey(name: 'order_code') @Default('') String orderCode,
    @JsonKey(name: 'status') @Default('') String status,
    @JsonKey(name: 'total_amount', fromJson: intFromJson) @Default(0)
    int totalAmount,
    @JsonKey(name: 'diskon_amount', fromJson: intFromJson) @Default(0)
    int discountAmount,
    @JsonKey(name: 'platform_fee', fromJson: intFromJson) @Default(0)
    int platformFee,
    @JsonKey(name: 'final_amount', fromJson: intFromJson) @Default(0)
    int finalAmount,
    @JsonKey(name: 'payment_method') String? paymentMethod,
    @JsonKey(name: 'payment_channel') String? paymentChannel,
    @JsonKey(name: 'paid_at', fromJson: dateFromJson) DateTime? paidAt,
    @JsonKey(name: 'event_name') String? eventName,
    @JsonKey(name: 'nama_event') String? eventNameAlt,
    @Default(<HistoryLineItem>[]) List<HistoryLineItem> items,
  }) = _HistoryReceipt;

  factory HistoryReceipt.fromJson(Map<String, Object?> json) =>
      _$HistoryReceiptFromJson(json);
}

extension HistoryReceiptX on HistoryReceipt {
  String get resolvedEventName {
    if (eventName != null && eventName!.trim().isNotEmpty) return eventName!;
    if (eventNameAlt != null && eventNameAlt!.trim().isNotEmpty) {
      return eventNameAlt!;
    }
    return '';
  }
}

/// Respons `POST /orders/{code}/resend` — berisi pesan sukses.
@freezed
abstract class HistoryResendResult with _$HistoryResendResult {
  const factory HistoryResendResult({
    @JsonKey(name: 'order_code') @Default('') String orderCode,
    @Default('') String message,
  }) = _HistoryResendResult;

  factory HistoryResendResult.fromJson(Map<String, Object?> json) =>
      _$HistoryResendResultFromJson(json);
}


