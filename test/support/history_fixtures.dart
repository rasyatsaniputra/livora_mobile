library;

// Fixture respons Soundtix untuk riwayat order + kuitansi + resend e-tiket
// (issue 13) dan refund (issue 14).

Map<String, Object?> historyLineItemJson({
  String categoryId = '1',
  int qty = 2,
  int price = 500000,
  String categoryName = 'Festival',
}) =>
    {
      'categoryId': categoryId,
      'category_id': categoryId,
      'qty': qty,
      'harga': price,
      'itemSubtotal': qty * price,
      'namaKategori': categoryName,
    };

Map<String, Object?> historyOrderSummaryJson({
  String orderCode = 'ORD-20261128-A1B2C3D4',
  String? eventId = '1',
  String? eventName = 'Soundtix Fest 2026: The Grand Stage',
  int finalAmount = 1417500,
  int totalAmount = 1500000,
  int diskonAmount = 150000,
  int platformFee = 67500,
  String status = 'paid',
  String? createdAt = '2026-11-28T10:00:00.000Z',
  List<Map<String, Object?>>? items,
}) =>
    {
      'order_code': orderCode,
      'event_id': ?eventId,
      'event_name': ?eventName,
      'nama_event': ?eventName,
      'total_amount': totalAmount,
      'diskon_amount': diskonAmount,
      'platform_fee': platformFee,
      'final_amount': finalAmount,
      'status': status,
      'created_at': ?createdAt,
      'items': items ?? [historyLineItemJson()],
    };

Map<String, Object?> historyListResponse([
  List<Map<String, Object?>>? orders,
]) =>
    {
      'success': true,
      'message': 'Order history',
      'data': orders ??
          [
            historyOrderSummaryJson(status: 'paid'),
            historyOrderSummaryJson(
              orderCode: 'ORD-20261129-X9Y8Z7W6',
              eventName: 'AFTERGLOW Live 2026',
              finalAmount: 800000,
              totalAmount: 800000,
              diskonAmount: 0,
              platformFee: 40000,
              status: 'cancelled',
            ),
            historyOrderSummaryJson(
              orderCode: 'ORD-20261130-Q1W2E3R4',
              eventName: 'Electronic Night',
              finalAmount: 350000,
              totalAmount: 350000,
              diskonAmount: 0,
              platformFee: 17500,
              status: 'expired',
            ),
          ],
    };

Map<String, Object?> historyEmptyResponse() => {
      'success': true,
      'message': 'Tidak ada order',
      'data': <Object?>[],
    };

Map<String, Object?> orderHistoryDetailJson({
  String orderCode = 'ORD-20261128-A1B2C3D4',
  String status = 'paid',
  String? eventName = 'Soundtix Fest 2026: The Grand Stage',
  int finalAmount = 1417500,
}) =>
    {
      'order_code': orderCode,
      'event_id': '1',
      'event_name': eventName,
      'nama_event': eventName,
      'total_amount': 1500000,
      'diskon_amount': 150000,
      'platform_fee': 67500,
      'final_amount': finalAmount,
      'status': status,
      'created_at': '2026-11-28T10:00:00.000Z',
      'payment_method': 'MOCK',
      'payment_channel': 'MOCK',
      'paid_at': '2026-11-28T10:20:00.000Z',
      'items': [historyLineItemJson()],
    };

Map<String, Object?> orderHistoryDetailResponse({
  String orderCode = 'ORD-20261128-A1B2C3D4',
  String status = 'paid',
}) =>
    {
      'success': true,
      'message': 'Detail order',
      'data': orderHistoryDetailJson(orderCode: orderCode, status: status),
    };

Map<String, Object?> historyReceiptJson({
  String orderCode = 'ORD-20261128-A1B2C3D4',
  int finalAmount = 1417500,
}) =>
    {
      'order_code': orderCode,
      'status': 'paid',
      'total_amount': 1500000,
      'diskon_amount': 150000,
      'platform_fee': 67500,
      'final_amount': finalAmount,
      'payment_method': 'MOCK',
      'payment_channel': 'MOCK',
      'paid_at': '2026-11-28T10:20:00.000Z',
      'event_name': 'Soundtix Fest 2026: The Grand Stage',
      'items': [historyLineItemJson()],
    };

Map<String, Object?> historyReceiptResponse([Map<String, Object?>? receipt]) =>
    {
      'success': true,
      'message': 'Kuitansi',
      'data': receipt ?? historyReceiptJson(),
    };

Map<String, Object?> resendResponse({
  String orderCode = 'ORD-20261128-A1B2C3D4',
}) =>
    {
      'success': true,
      'message': 'E-tiket dikirim ulang ke email',
      'data': {
        'order_code': orderCode,
        'message': 'E-tiket dikirim ulang ke email',
      },
    };

// Respons GET /users/refunds (issue 14) — status `pending` = menunggu
// diproses organizer/admin, `completed` = dana sudah dikembalikan.
Map<String, Object?> refundJson({
  String id = '1',
  String orderCode = 'ORD-20261128-A1B2C3D4',
  String? eventName = 'Soundtix Fest 2026: The Grand Stage',
  int amount = 1417500,
  String status = 'pending',
  String? createdAt = '2026-11-28T10:00:00.000Z',
  String? processedAt,
}) =>
    {
      'id': id,
      'order_code': orderCode,
      'event_name': ?eventName,
      'nama_event': ?eventName,
      'amount': amount,
      'refund_amount': amount,
      'status': status,
      'created_at': ?createdAt,
      'processed_at': ?processedAt,
    };

Map<String, Object?> refundListResponse([
  List<Map<String, Object?>>? refunds,
]) =>
    {
      'success': true,
      'message': 'Riwayat pengembalian dana',
      'data': refunds ??
          [
            refundJson(),
            refundJson(
              id: '2',
              orderCode: 'ORD-20261129-X9Y8Z7W6',
              eventName: 'AFTERGLOW Live 2026',
              amount: 800000,
              status: 'completed',
              processedAt: '2026-12-01T09:00:00.000Z',
            ),
          ],
    };

Map<String, Object?> refundEmptyResponse() => {
      'success': true,
      'message': 'Tidak ada refund',
      'data': <Object?>[],
    };


