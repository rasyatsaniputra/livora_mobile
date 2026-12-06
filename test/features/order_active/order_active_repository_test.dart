import 'package:flutter_test/flutter_test.dart';
import 'package:livora_mobile/core/network/api_client.dart';
import 'package:livora_mobile/features/order_active/data/order_active_models.dart';
import 'package:livora_mobile/features/order_active/data/order_active_repository.dart';

import '../../support/fake_http_adapter.dart';
import '../../support/order_active_fixtures.dart';

void main() {
  group('OrderActiveRepository lewat seam HTTP', () {
    test('fetchActiveOrder parsing order aktif + items', () async {
      final adapter = FakeHttpAdapter(200, activeOrderResponse());
      final repo = OrderActiveRepository(client: ApiClient(adapter: adapter));

      final order = await repo.fetchActiveOrder();

      expect(order, isNotNull);
      expect(order!.orderCode, 'ORD-20261128-A1B2C3D4');
      expect(order.finalAmount, 1417500);
      expect(order.items.length, 2);
      expect(order.isPending, isTrue);
      expect(order.resolvedEventName, contains('Soundtix'));
    });

    test('fetchActiveOrder null bila tidak ada pesanan pending', () async {
      final adapter = FakeHttpAdapter(200, activeOrderNullResponse());
      final repo = OrderActiveRepository(client: ApiClient(adapter: adapter));

      final order = await repo.fetchActiveOrder();

      expect(order, isNull);
    });

    test('mockPay mengubah status menjadi paid', () async {
      final adapter = FakeHttpAdapter(200, mockPayResponse());
      final repo = OrderActiveRepository(client: ApiClient(adapter: adapter));

      final result = await repo.mockPay('ORD-20261128-A1B2C3D4');

      expect(result.status, 'paid');
      expect(result.orderCode, 'ORD-20261128-A1B2C3D4');
      final req = adapter.requests.single;
      expect(req.url, contains('/payments/mock-pay/ORD-20261128-A1B2C3D4'));
      expect(req.method, 'POST');
    });

    test('syncPayment mengembalikan order terbaru (manual refresh)', () async {
      final adapter = FakeHttpAdapter(
        200,
        syncPaymentResponse(status: 'paid'),
      );
      final repo = OrderActiveRepository(client: ApiClient(adapter: adapter));

      final order = await repo.syncPayment('ORD-20261128-A1B2C3D4');

      expect(order.isPaid, isTrue);
      expect(adapter.requests.single.url, contains('/sync-payment'));
    });

    test('fetchReceipt dari payments/receipt lalu fallback orders/receipt', () async {
      // Sukses pada endpoint pertama
      var adapter = FakeHttpAdapter(200, receiptResponse());
      var repo = OrderActiveRepository(client: ApiClient(adapter: adapter));
      var receipt = await repo.fetchReceipt('ORD-20261128-A1B2C3D4');
      expect(receipt.orderCode, 'ORD-20261128-A1B2C3D4');
      expect(receipt.finalAmount, 1417500);

      // 404 pada payments, sukses pada orders/receipt
      adapter = FakeHttpAdapter.queue([
        FakeResponse(404, {'success': false, 'message': 'Not found'}),
        FakeResponse(200, receiptResponse()),
      ]);
      repo = OrderActiveRepository(client: ApiClient(adapter: adapter));
      receipt = await repo.fetchReceipt('ORD-20261128-A1B2C3D4');
      expect(receipt.orderCode, 'ORD-20261128-A1B2C3D4');
      expect(adapter.requests.length, 2);
      expect(adapter.requests[0].url, contains('/payments/receipt/'));
      expect(adapter.requests[1].url, contains('/orders/') );
    });

    test('cancelOrder mengirim POST cancel', () async {
      final adapter = FakeHttpAdapter(200, cancelResponse());
      final repo = OrderActiveRepository(client: ApiClient(adapter: adapter));

      await repo.cancelOrder('ORD-20261128-A1B2C3D4');

      final req = adapter.requests.single;
      expect(req.url, contains('/cancel'));
      expect(req.method, 'POST');
    });
  });
}
