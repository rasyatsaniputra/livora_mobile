import 'package:flutter/material.dart';

import '../../../core/presentation/currency_format.dart';

/// Satu baris ringkasan harga (label + nilai rupiah) — dipakai layar
/// checkout dan layar ringkasan pesanan agar bentuknya konsisten.
class PriceRow extends StatelessWidget {
  const PriceRow({
    required this.label,
    required this.value,
    this.emphasized = false,
    this.prefixed = false,
    this.color,
    super.key,
  });

  final String label;

  /// Nilai rupiah dalam angka (boleh ditampilkan dengan tanda kurang via
  /// [prefixed], mis. baris potongan voucher).
  final int value;

  /// Tebal — untuk baris penting seperti total.
  final bool emphasized;

  /// Tanda kurang (−) sebelum angka — untuk baris potongan.
  final bool prefixed;

  /// Warna teks khusus (mis. warna primary untuk potongan); null = warna
  /// teks standar dari tema.
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.textTheme.bodyMedium?.copyWith(
      fontWeight: emphasized ? FontWeight.w700 : FontWeight.w400,
      color: color,
    );
    final formatted = prefixed ? '− ${formatRupiah(value)}' : formatRupiah(value);

    return Row(
      children: [
        Expanded(child: Text(label, style: style)),
        Text(formatted, style: style),
      ],
    );
  }
}
