/// Perhitungan harga checkout (tiket 09) — logika krusial yang diuji unit
/// test sesuai spesifikasi (bagian Testing Decisions: "validasi voucher dan
/// perhitungan checkout (potongan harga, total)").
///
/// Rumus mengikuti backend Soundtix (`Backend-Ukk12/src/repositories/
/// orderRepositories.ts` langkah 3–6):
///
/// 1. subtotal = Σ (harga kategori × jumlah tiket);
/// 2. potongan dibatasi maksimal sebesar subtotal;
/// 3. nilai tiket bersih = subtotal − potongan;
/// 4. biaya layanan platform = 5% dari nilai tiket bersih, dibulatkan ke
///    rupiah terdekat (`Math.round`);
/// 5. total bayar = nilai tiket bersih + biaya layanan.
library;

/// Hasil perhitungan harga satu pesanan — dipakai layar checkout untuk
/// ringkasan (subtotal, potongan, biaya, total).
class OrderTotals {
  const OrderTotals({
    required this.subtotal,
    required this.discount,
    required this.netTicketAmount,
    required this.platformFee,
    required this.finalAmount,
  });

  /// Nilai tiket sebelum potongan.
  final int subtotal;

  /// Potongan voucher setelah dibatasi maksimal sebesar subtotal.
  final int discount;

  /// Subtotal − potongan.
  final int netTicketAmount;

  /// Biaya layanan platform 5% dari [netTicketAmount].
  final int platformFee;

  /// Total yang harus dibayar: [netTicketAmount] + [platformFee].
  final int finalAmount;
}

/// Menghitung ringkasan harga dari subtotal dan potongan voucher.
OrderTotals computeOrderTotals({required int subtotal, int discount = 0}) {
  final cappedDiscount = discount.clamp(0, subtotal);
  final net = subtotal - cappedDiscount;
  // Pembulatan mengikuti `Math.round` backend (0,5 ke atas) — operasi ganda
  // yang sama sehingga hasilnya identik.
  final fee = (net * 0.05).round();
  return OrderTotals(
    subtotal: subtotal,
    discount: cappedDiscount,
    netTicketAmount: net,
    platformFee: fee,
    finalAmount: net + fee,
  );
}

/// Entri pilihan tiket untuk [orderSubtotal] — harga satuan dan jumlah.
typedef OrderQuantity = ({int price, int qty});

/// Subtotal dari pilihan tiket per kategori (harga × jumlah, dijumlahkan).
int orderSubtotal(Iterable<OrderQuantity> selections) =>
    selections.fold(0, (sum, s) => sum + s.price * s.qty);
