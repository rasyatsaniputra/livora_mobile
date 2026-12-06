// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'e_ticket_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_EticketSummary _$EticketSummaryFromJson(Map<String, dynamic> json) =>
    _EticketSummary(
      ticketCode: json['ticket_code'] as String? ?? '',
      ticketCodeAlt: json['kode_tiket'] as String? ?? '',
      eventId: idFromJson(json['event_id']),
      eventName: json['event_name'] as String?,
      eventNameAlt: json['nama_event'] as String?,
      categoryName: json['category_name'] as String?,
      categoryNameAlt: json['nama_kategori'] as String?,
      ownerName: json['owner_name'] as String?,
      ownerNameAlt: json['pemegang_tiket'] as String?,
      status: json['status'] as String? ?? '',
      usedAt: dateFromJson(json['used_at']),
      createdAt: dateFromJson(json['created_at']),
    );

Map<String, dynamic> _$EticketSummaryToJson(_EticketSummary instance) =>
    <String, dynamic>{
      'ticket_code': instance.ticketCode,
      'kode_tiket': instance.ticketCodeAlt,
      'event_id': instance.eventId,
      'event_name': instance.eventName,
      'nama_event': instance.eventNameAlt,
      'category_name': instance.categoryName,
      'nama_kategori': instance.categoryNameAlt,
      'owner_name': instance.ownerName,
      'pemegang_tiket': instance.ownerNameAlt,
      'status': instance.status,
      'used_at': instance.usedAt?.toIso8601String(),
      'created_at': instance.createdAt?.toIso8601String(),
    };

_EticketDetail _$EticketDetailFromJson(Map<String, dynamic> json) =>
    _EticketDetail(
      ticketCode: json['ticket_code'] as String? ?? '',
      ticketCodeAlt: json['kode_tiket'] as String? ?? '',
      eventId: idFromJson(json['event_id']),
      eventName: json['event_name'] as String?,
      eventNameAlt: json['nama_event'] as String?,
      categoryName: json['category_name'] as String?,
      categoryNameAlt: json['nama_kategori'] as String?,
      categoryId: idFromJson(json['category_id']),
      ownerName: json['owner_name'] as String?,
      ownerNameAlt: json['pemegang_tiket'] as String?,
      status: json['status'] as String? ?? '',
      qrSecret: json['qr_secret'] as String?,
      qrCode: json['qr_code'] as String?,
      qrData: json['qr_data'] as String?,
      usedAt: dateFromJson(json['used_at']),
      createdAt: dateFromJson(json['created_at']),
      eventStart: dateFromJson(json['event_start']),
      eventStartAlt: dateFromJson(json['tanggal_mulai']),
      venue: json['venue'] as String?,
      venueAlt: json['alamat'] as String?,
    );

Map<String, dynamic> _$EticketDetailToJson(_EticketDetail instance) =>
    <String, dynamic>{
      'ticket_code': instance.ticketCode,
      'kode_tiket': instance.ticketCodeAlt,
      'event_id': instance.eventId,
      'event_name': instance.eventName,
      'nama_event': instance.eventNameAlt,
      'category_name': instance.categoryName,
      'nama_kategori': instance.categoryNameAlt,
      'category_id': instance.categoryId,
      'owner_name': instance.ownerName,
      'pemegang_tiket': instance.ownerNameAlt,
      'status': instance.status,
      'qr_secret': instance.qrSecret,
      'qr_code': instance.qrCode,
      'qr_data': instance.qrData,
      'used_at': instance.usedAt?.toIso8601String(),
      'created_at': instance.createdAt?.toIso8601String(),
      'event_start': instance.eventStart?.toIso8601String(),
      'tanggal_mulai': instance.eventStartAlt?.toIso8601String(),
      'venue': instance.venue,
      'alamat': instance.venueAlt,
    };
