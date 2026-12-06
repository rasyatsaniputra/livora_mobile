library;

// Fixture respons Soundtix untuk e-tiket (tiket 11 & 12).

Map<String, Object?> eticketSummaryJson({
  String ticketCode = 'TKT-0123456789ABCDEF01234567',
  String eventId = '1',
  String? eventName = 'Soundtix Fest 2026: The Grand Stage',
  String? categoryName = 'VIP Front Row',
  String? ownerName = 'Budi Santoso',
  String status = 'active',
  String? createdAt = '2026-11-28T10:20:00.000Z',
}) => {
  'ticket_code': ticketCode,
  'kode_tiket': ticketCode,
  'event_id': eventId,
  'event_name': eventName,
  'nama_event': eventName,
  'category_name': categoryName,
  'nama_kategori': categoryName,
  'owner_name': ownerName,
  'pemegang_tiket': ownerName,
  'status': status,
  'created_at': createdAt,
};

Map<String, Object?> eticketDetailJson({
  String ticketCode = 'TKT-0123456789ABCDEF01234567',
  String eventId = '1',
  String? eventName = 'Soundtix Fest 2026: The Grand Stage',
  String? categoryName = 'VIP Front Row',
  String? ownerName = 'Budi Santoso',
  String status = 'active',
  String? qrSecret = '1a2b3c4d5e6f7a8b9c0d1e2f3a4b5c6d',
  String? qrCode,
  String? qrData,
  String? createdAt = '2026-11-28T10:20:00.000Z',
  String? venue = 'GBK Stadium',
  String? eventStart = '2026-12-01T19:00:00.000Z',
}) => {
  'ticket_code': ticketCode,
  'kode_tiket': ticketCode,
  'event_id': eventId,
  'event_name': eventName,
  'nama_event': eventName,
  'category_name': categoryName,
  'nama_kategori': categoryName,
  'owner_name': ownerName,
  'pemegang_tiket': ownerName,
  'status': status,
  'qr_secret': qrSecret,
  'qr_code': qrCode,
  'qr_data': qrData,
  'created_at': createdAt,
  'venue': venue,
  'alamat': venue,
  'event_start': eventStart,
  'tanggal_mulai': eventStart,
};

Map<String, Object?> ticketListResponse([List<Map<String, Object?>>? list]) => {
  'success': true,
  'message': 'Daftar tiket',
  'data': list ?? [eticketSummaryJson(), eticketSummaryJson(ticketCode: 'TKT-AAAABBBBCCCCDDDDEEEEFFFF')],
};

Map<String, Object?> ticketDetailResponse([Map<String, Object?>? detail]) => {
  'success': true,
  'message': 'Detail tiket',
  'data': detail ?? eticketDetailJson(),
};

Map<String, Object?> ticketListEmptyResponse() => {
  'success': true,
  'message': 'Belum ada tiket',
  'data': <Object>[],
};

Map<String, Object?> ticketTransferResponse({
  String ticketCode = 'TKT-0123456789ABCDEF01234567',
  String newOwner = 'Ahmad Dahlan',
}) => {
  'success': true,
  'message': 'Pemegang tiket diperbarui',
  'data': eticketDetailJson(ticketCode: ticketCode, ownerName: newOwner),
};

Map<String, Object?> ticketErrorResponse(String message, {String code = 'TICKET_NOT_FOUND'}) => {
  'success': false,
  'error_code': code,
  'message': message,
};
