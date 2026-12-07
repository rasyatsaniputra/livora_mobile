import 'package:flutter/material.dart';

import '../../../core/l10n/generated/app_localizations.dart';
import '../data/history_models.dart';

/// Tampilan status order yang dipakai bersama kartu daftar dan detail agar
/// pemetaan status tidak diduplikasi di dua layar.
class HistoryStatusPresentation {
  const HistoryStatusPresentation({
    required this.label,
    required this.icon,
    required this.color,
    required this.background,
  });

  final String label;
  final IconData icon;
  final Color? color;
  final Color? background;
}

HistoryStatusPresentation historyStatusPresentation(
  String status,
  AppLocalizations l10n,
  ThemeData theme,
) {
  final color = theme.colorScheme;
  return switch (status.toLowerCase()) {
    'paid' => HistoryStatusPresentation(
        label: l10n.historyStatusPaid,
        icon: Icons.check_circle,
        color: color.primary,
        background: color.primaryContainer.withValues(alpha: 0.5),
      ),
    'pending' => HistoryStatusPresentation(
        label: l10n.historyStatusPending,
        icon: Icons.schedule,
        color: null,
        background: color.surfaceContainerHighest,
      ),
    'cancelled' => HistoryStatusPresentation(
        label: l10n.historyStatusCancelled,
        icon: Icons.cancel_outlined,
        color: color.error,
        background: color.surfaceContainerHighest,
      ),
    'expired' => HistoryStatusPresentation(
        label: l10n.historyStatusExpired,
        icon: Icons.timer_off_outlined,
        color: color.error,
        background: color.surfaceContainerHighest,
      ),
    'refunded' => HistoryStatusPresentation(
        label: l10n.historyStatusRefunded,
        icon: Icons.account_balance_wallet_outlined,
        color: null,
        background: null,
      ),
    _ => HistoryStatusPresentation(
        label: l10n.historyStatusUnknown,
        icon: Icons.receipt_long_outlined,
        color: null,
        background: null,
      ),
  };
}

/// Tampilan badge refund: menunggu diproses vs selesai sengaja dibedakan
/// warna dan ikonnya (issue 14).
class RefundStatusPresentation {
  const RefundStatusPresentation({
    required this.label,
    required this.icon,
    required this.color,
    required this.background,
  });

  final String label;
  final IconData icon;
  final Color? color;
  final Color? background;
}

RefundStatusPresentation refundStatusPresentation(
  RefundStage stage,
  AppLocalizations l10n,
  ThemeData theme,
) {
  final color = theme.colorScheme;
  return switch (stage) {
    RefundStage.pending => RefundStatusPresentation(
        label: l10n.refundStatusPending,
        icon: Icons.hourglass_top,
        color: color.tertiary,
        background: color.tertiaryContainer.withValues(alpha: 0.5),
      ),
    RefundStage.completed => RefundStatusPresentation(
        label: l10n.refundStatusCompleted,
        icon: Icons.check_circle,
        color: color.primary,
        background: color.primaryContainer.withValues(alpha: 0.5),
      ),
    RefundStage.unknown => RefundStatusPresentation(
        label: l10n.refundStatusUnknown,
        icon: Icons.help_outline,
        color: null,
        background: null,
      ),
  };
}
