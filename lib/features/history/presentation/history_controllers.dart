import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_exception.dart';
import '../data/history_models.dart';
import '../data/history_repository.dart';

/// Generic rejection membawa pesan server bila ada (voucher gagal, dll).
class HistoryRejection {
  const HistoryRejection(this.kind, {this.serverMessage});

  final ApiExceptionKind kind;
  final String? serverMessage;
}

HistoryRejection _rejectionOf(Object e) => switch (e) {
      ApiException ex => HistoryRejection(ex.kind, serverMessage: ex.serverMessage),
      _ => const HistoryRejection(ApiExceptionKind.request),
    };

// ------------------------------------------------------------
// Daftar riwayat
// ------------------------------------------------------------

sealed class HistoryListState {
  const HistoryListState();
}

final class HistoryListLoading extends HistoryListState {
  const HistoryListLoading();
}

final class HistoryListFailed extends HistoryListState {
  const HistoryListFailed(this.kind);

  final ApiExceptionKind kind;
}

final class HistoryListReady extends HistoryListState {
  const HistoryListReady(this.orders);

  final List<HistoryOrderSummary> orders;
}

class HistoryListController extends Notifier<HistoryListState> {
  @override
  HistoryListState build() => const HistoryListLoading();

  HistoryRepository get _repo => ref.read(historyRepositoryProvider);

  Future<void> load() async {
    state = const HistoryListLoading();
    try {
      final orders = await _repo.fetchHistory();
      if (!ref.mounted) return;
      state = HistoryListReady(orders);
    } on ApiException catch (e) {
      if (!ref.mounted) return;
      state = HistoryListFailed(e.kind);
    } on Exception {
      if (!ref.mounted) return;
      state = const HistoryListFailed(ApiExceptionKind.request);
    }
  }

  Future<void> retry() => load();
}

final historyListControllerProvider =
    NotifierProvider<HistoryListController, HistoryListState>(
  HistoryListController.new,
);

// ------------------------------------------------------------
// Detail riwayat + kuitansi + resend e-tiket
// ------------------------------------------------------------

sealed class HistoryDetailState {
  const HistoryDetailState();
}

final class HistoryDetailLoading extends HistoryDetailState {
  const HistoryDetailLoading();
}

final class HistoryDetailFailed extends HistoryDetailState {
  const HistoryDetailFailed(this.kind);

  final ApiExceptionKind kind;
}

final class HistoryDetailReady extends HistoryDetailState {
  const HistoryDetailReady({
    required this.order,
    this.receipt,
    this.receiptLoading = false,
    this.receiptError,
    this.resending = false,
    this.resendError,
    this.resendSuccess = false,
  });

  final HistoryOrderDetail order;
  final HistoryReceipt? receipt;
  final bool receiptLoading;
  final HistoryRejection? receiptError;
  final bool resending;
  final HistoryRejection? resendError;
  final bool resendSuccess;

  static const _absent = Object();

  HistoryDetailReady copyWith({
    HistoryOrderDetail? order,
    Object? receipt = _absent,
    bool? receiptLoading,
    Object? receiptError = _absent,
    bool? resending,
    Object? resendError = _absent,
    bool? resendSuccess,
  }) =>
      HistoryDetailReady(
        order: order ?? this.order,
        receipt: receipt == _absent ? this.receipt : receipt as HistoryReceipt?,
        receiptLoading: receiptLoading ?? this.receiptLoading,
        receiptError: receiptError == _absent
            ? this.receiptError
            : receiptError as HistoryRejection?,
        resending: resending ?? this.resending,
        resendError:
            resendError == _absent ? this.resendError : resendError as HistoryRejection?,
        resendSuccess: resendSuccess ?? this.resendSuccess,
      );
}

class HistoryDetailController extends Notifier<HistoryDetailState> {
  @override
  HistoryDetailState build() => const HistoryDetailLoading();

  HistoryRepository get _repo => ref.read(historyRepositoryProvider);

  Future<void> load(String orderCode) async {
    state = const HistoryDetailLoading();
    try {
      final order = await _repo.fetchOrderDetail(orderCode);
      if (!ref.mounted) return;
      state = HistoryDetailReady(order: order);
      if (order.canViewReceipt) unawaited(loadReceipt());
    } on ApiException catch (e) {
      if (!ref.mounted) return;
      state = HistoryDetailFailed(e.kind);
    } on Exception {
      if (!ref.mounted) return;
      state = const HistoryDetailFailed(ApiExceptionKind.request);
    }
  }

  Future<void> retry(String orderCode) => load(orderCode);

  Future<void> loadReceipt() async {
    final current = state;
    if (current is! HistoryDetailReady) return;
    state = current.copyWith(receiptLoading: true, receiptError: null);
    try {
      final receipt = await _repo.fetchReceipt(current.order.orderCode);
      if (!ref.mounted) return;
      final latest = state;
      if (latest is HistoryDetailReady) {
        state = latest.copyWith(receipt: receipt, receiptLoading: false);
      }
    } on ApiException catch (e) {
      if (!ref.mounted) return;
      final latest = state;
      if (latest is HistoryDetailReady) {
        state = latest.copyWith(
          receiptLoading: false,
          receiptError: _rejectionOf(e),
        );
      }
    } on Exception catch (e) {
      if (!ref.mounted) return;
      final latest = state;
      if (latest is HistoryDetailReady) {
        state = latest.copyWith(
          receiptLoading: false,
          receiptError: _rejectionOf(e),
        );
      }
    }
  }

  Future<bool> resend() async {
    final current = state;
    if (current is! HistoryDetailReady) return false;
    if (current.resending) return false;
    state = current.copyWith(resending: true, resendError: null, resendSuccess: false);
    try {
      await _repo.resendEticket(current.order.orderCode);
      if (!ref.mounted) return false;
      final latest = state;
      if (latest is HistoryDetailReady) {
        state = latest.copyWith(resending: false, resendSuccess: true);
      }
      return true;
    } on ApiException catch (e) {
      if (!ref.mounted) return false;
      final latest = state;
      if (latest is HistoryDetailReady) {
        state = latest.copyWith(resending: false, resendError: _rejectionOf(e));
      }
      return false;
    } on Exception catch (e) {
      if (!ref.mounted) return false;
      final latest = state;
      if (latest is HistoryDetailReady) {
        state = latest.copyWith(resending: false, resendError: _rejectionOf(e));
      }
      return false;
    }
  }
}

final historyDetailControllerProvider =
    NotifierProvider<HistoryDetailController, HistoryDetailState>(
  HistoryDetailController.new,
);

// ------------------------------------------------------------
// Daftar refund (issue 14)
// ------------------------------------------------------------

sealed class RefundListState {
  const RefundListState();
}

final class RefundListLoading extends RefundListState {
  const RefundListLoading();
}

final class RefundListFailed extends RefundListState {
  const RefundListFailed(this.kind);

  final ApiExceptionKind kind;
}

final class RefundListReady extends RefundListState {
  const RefundListReady(this.refunds);

  final List<RefundItem> refunds;
}

class RefundListController extends Notifier<RefundListState> {
  @override
  RefundListState build() => const RefundListLoading();

  HistoryRepository get _repo => ref.read(historyRepositoryProvider);

  Future<void> load() async {
    state = const RefundListLoading();
    try {
      final refunds = await _repo.fetchRefunds();
      if (!ref.mounted) return;
      state = RefundListReady(refunds);
    } on ApiException catch (e) {
      if (!ref.mounted) return;
      state = RefundListFailed(e.kind);
    } on Exception {
      if (!ref.mounted) return;
      state = const RefundListFailed(ApiExceptionKind.request);
    }
  }

  Future<void> retry() => load();
}

final refundListControllerProvider =
    NotifierProvider<RefundListController, RefundListState>(
  RefundListController.new,
);


