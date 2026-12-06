/// Contoh respons Soundtix untuk checkout + voucher (tiket 09). Bentuknya
/// mengikuti backend (`Backend-Ukk12/src/services/eventServices.ts` dan
/// `orderServices.ts`) lewat envelope `{success, message, data}`.
library;

/// Respons `POST /vouchers/validate` — pratinjau potongan diskon voucher
/// sebelum checkout (validateVoucherService).
Map<String, Object?> voucherValidateJson({
  Object? voucherId = 7,
  String kodeVoucher = 'SOUNDTIXUKK',
  int diskonAmount = 150000,
  int platformFee = 67500,
  int netTicketAmount = 1350000,
  int finalAmount = 1417500,
}) => {
  'voucher_id': voucherId,
  'kode_voucher': kodeVoucher,
  'diskon_amount': diskonAmount,
  'platform_fee': platformFee,
  'net_ticket_amount': netTicketAmount,
  'final_amount': finalAmount,
};

Map<String, Object?> voucherValidateResponse([Map<String, Object?>? voucher]) =>
    {
      'success': true,
      'message': 'Voucher valid',
      'data': voucher ?? voucherValidateJson(),
    };

/// Respons `POST /orders/checkout` — kode order + ringkasan total dari
/// backend (orderServices.checkoutService → responsePayload).
Map<String, Object?> checkoutOrderJson({
  String orderCode = 'ORD-20261128-A1B2C3D4',
  int totalAmount = 1500000,
  int diskonAmount = 150000,
  int platformFee = 67500,
  int finalAmount = 1417500,
  String status = 'pending',
  String paymentUrl = '/payments/mock-pay/ORD-20261128-A1B2C3D4',
  String paymentExpiresAt = '2026-11-28T10:15:00.000Z',
  List<Map<String, Object?>>? items,
}) => {
  'order_code': orderCode,
  'event_id': 1,
  'total_amount': totalAmount,
  'diskon_amount': diskonAmount,
  'platform_fee': platformFee,
  'final_amount': finalAmount,
  'status': status,
  'payment_mode': 'mock',
  'payment_url': paymentUrl,
  'xendit_invoice_id': null,
  'payment_expires_at': paymentExpiresAt,
  'items':
      items ??
      [
        {
          'categoryId': 1,
          'qty': 1,
          'harga': 1500000,
          'itemSubtotal': 1500000,
          'namaKategori': 'VIP Front Row',
        },
      ],
};

Map<String, Object?> checkoutOrderResponse([Map<String, Object?>? order]) => {
  'success': true,
  'message': 'Pesanan berhasil dibuat',
  'data': order ?? checkoutOrderJson(),
};
