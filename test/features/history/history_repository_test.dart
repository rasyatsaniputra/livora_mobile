import 'package:flutter_test/flutter_test.dart';
import 'package:livora_mobile/core/network/api_client.dart';
import 'package:livora_mobile/core/network/api_exception.dart';
import 'package:livora_mobile/features/history/data/history_models.dart';
import 'package:livora_mobile/features/history/data/history_repository.dart';

import '../../support/fake_http_adapter.dart';
import '../../support/history_fixtures.dart';

void main() {
  group('HistoryRepository lewat seam HTTP (issue 13 + 14)', () {
    test('fetchHistory parsing daftar riwayat + status', () async {
      final adapter = FakeHttpAdapter(200, historyListResponse());
      final repo = HistoryRepository(client: ApiClient(adapter: adapter));

      final orders = await repo.fetchHistory();

      expect(orders.length, 3);
      expect(orders.first.orderCode, 'ORD-20261128-A1B2C3D4');
      expect(orders.first.isPaid, isTrue);
      expect(orders[1].isCancelled, isTrue);
      expect(orders[1].resolvedEventName, contains('AFTERGLOW'));
      expect(orders.first.items, isNotEmpty);
    });

    test('fetchHistory empty list', () async {
      final adapter = FakeHttpAdapter(200, historyEmptyResponse());
      final repo = HistoryRepository(client: ApiClient(adapter: adapter));

      final orders = await repo.fetchHistory();

      expect(orders, isEmpty);
    });

    test('fetchOrderDetail parsing detail order lama', () async {
      final adapter = FakeHttpAdapter(200, orderHistoryDetailResponse());
      final repo = HistoryRepository(client: ApiClient(adapter: adapter));

      final detail = await repo.fetchOrderDetail('ORD-20261128-A1B2C3D4');

      expect(detail.orderCode, 'ORD-20261128-A1B2C3D4');
      expect(detail.isPaid, isTrue);
      expect(detail.finalAmount, 1417500);
      expect(detail.resolvedEventName, contains('Soundtix'));
    });

    test('fetchReceipt dari orders/receipt utama, fallback ke payments', () async {
      // Sukses pada endpoint pertama
      var adapter = FakeHttpAdapter(200, historyReceiptResponse());
      var repo = HistoryRepository(client: ApiClient(adapter: adapter));
      var receipt = await repo.fetchReceipt('ORD-20261128-A1B2C3D4');
      expect(receipt.orderCode, 'ORD-20261128-A1B2C3D4');
      expect(receipt.finalAmount, 1417500);

      // 404 pada orders/receipt, sukses pada payments/receipt
      adapter = FakeHttpAdapter.queue([
        FakeResponse(404, {'success': false, 'message': 'Not found'}),
        FakeResponse(200, historyReceiptResponse()),
      ]);
      repo = HistoryRepository(client: ApiClient(adapter: adapter));
      receipt = await repo.fetchReceipt('ORD-20261128-A1B2C3D4');
      expect(receipt.orderCode, 'ORD-20261128-A1B2C3D4');
      expect(adapter.requests.length, 2);
      expect(adapter.requests[0].url, contains('/orders/'));
      expect(adapter.requests[1].url, contains('/payments/receipt/'));
    });

    test('resendEticket mengirim POST ke /orders/{code}/resend', () async {
      final adapter = FakeHttpAdapter(200, resendResponse());
      final repo = HistoryRepository(client: ApiClient(adapter: adapter));

      final result = await repo.resendEticket('ORD-20261128-A1B2C3D4');

      expect(result.orderCode, 'ORD-20261128-A1B2C3D4');
      final req = adapter.requests.single;
      expect(req.url, contains('/ORD-20261128-A1B2C3D4/resend'));
      expect(req.method, 'POST');
    });

    test('resendEticket menolak envelope success:false meski HTTP 200', () async {
      final adapter = FakeHttpAdapter(200, {
        'success': false,
        'message': 'Order belum lunas',
        'data': null,
      });
      final repo = HistoryRepository(client: ApiClient(adapter: adapter));

      await expectLater(
        repo.resendEticket('ORD-20261128-A1B2C3D4'),
        throwsA(isA<ApiException>().having(
          (e) => e.serverMessage,
          'serverMessage',
          'Order belum lunas',
        )),
      );
    });
  });
}
