import 'package:freezed_annotation/freezed_annotation.dart';

import '../../catalog/data/json_parsing.dart';

part 'e_ticket_models.freezed.dart';
part 'e_ticket_models.g.dart';

/// Satu tiket aktif milik user dari `GET /tickets/`.
///
/// Backend mengembalikan daftar e-tiket (status active/used/cancelled/refunded).
/// Hanya active yang bisa ditampilkan sebagai QR valid (story 31).
@freezed
abstract class EticketSummary with _$EticketSummary {
  const factory EticketSummary({
    @JsonKey(name: 'ticket_code') @Default('') String ticketCode,
    @JsonKey(name: 'kode_tiket') @Default('') String ticketCodeAlt,
    @JsonKey(name: 'event_id', fromJson: idFromJson) String? eventId,
    @JsonKey(name: 'event_name') String? eventName,
    @JsonKey(name: 'nama_event') String? eventNameAlt,
    @JsonKey(name: 'category_name') String? categoryName,
    @JsonKey(name: 'nama_kategori') String? categoryNameAlt,
    @JsonKey(name: 'owner_name') String? ownerName,
    @JsonKey(name: 'pemegang_tiket') String? ownerNameAlt,
    @JsonKey(name: 'status') @Default('') String status,
    @JsonKey(name: 'used_at', fromJson: dateFromJson) DateTime? usedAt,
    @JsonKey(name: 'created_at', fromJson: dateFromJson) DateTime? createdAt,
  }) = _EticketSummary;

  factory EticketSummary.fromJson(Map<String, Object?> json) =>
      _$EticketSummaryFromJson(json);
}

extension EticketSummaryX on EticketSummary {
  String get resolvedTicketCode =>
      ticketCode.trim().isNotEmpty ? ticketCode : ticketCodeAlt;

  String get resolvedEventName {
    if (eventName != null && eventName!.trim().isNotEmpty) return eventName!;
    if (eventNameAlt != null && eventNameAlt!.trim().isNotEmpty) return eventNameAlt!;
    return '';
  }

  String get resolvedCategoryName {
    if (categoryName != null && categoryName!.trim().isNotEmpty) return categoryName!;
    if (categoryNameAlt != null && categoryNameAlt!.trim().isNotEmpty) return categoryNameAlt!;
    return '';
  }

  String get resolvedOwnerName {
    if (ownerName != null && ownerName!.trim().isNotEmpty) return ownerName!;
    if (ownerNameAlt != null && ownerNameAlt!.trim().isNotEmpty) return ownerNameAlt!;
    return '';
  }

  bool get isActive => status.toLowerCase() == 'active';
  bool get isUsed => status.toLowerCase() == 'used';
  bool get isCancelled => status.toLowerCase() == 'cancelled';
}

/// Detail tiket lengkap dari `GET /tickets/{ticket_code}` — termasuk QR secret.
///
/// Respons berisi rincian event, kategori, owner, status, dan field
/// qr_secret / qr_code yang dipakai untuk rendering QR di aplikasi.
@freezed
abstract class EticketDetail with _$EticketDetail {
  const factory EticketDetail({
    @JsonKey(name: 'ticket_code') @Default('') String ticketCode,
    @JsonKey(name: 'kode_tiket') @Default('') String ticketCodeAlt,
    @JsonKey(name: 'event_id', fromJson: idFromJson) String? eventId,
    @JsonKey(name: 'event_name') String? eventName,
    @JsonKey(name: 'nama_event') String? eventNameAlt,
    @JsonKey(name: 'category_name') String? categoryName,
    @JsonKey(name: 'nama_kategori') String? categoryNameAlt,
    @JsonKey(name: 'category_id', fromJson: idFromJson) String? categoryId,
    @JsonKey(name: 'owner_name') String? ownerName,
    @JsonKey(name: 'pemegang_tiket') String? ownerNameAlt,
    @JsonKey(name: 'status') @Default('') String status,
    @JsonKey(name: 'qr_secret') String? qrSecret,
    @JsonKey(name: 'qr_code') String? qrCode,
    @JsonKey(name: 'qr_data') String? qrData,
    @JsonKey(name: 'used_at', fromJson: dateFromJson) DateTime? usedAt,
    @JsonKey(name: 'created_at', fromJson: dateFromJson) DateTime? createdAt,
    @JsonKey(name: 'event_start', fromJson: dateFromJson) DateTime? eventStart,
    @JsonKey(name: 'tanggal_mulai', fromJson: dateFromJson) DateTime? eventStartAlt,
    @JsonKey(name: 'venue') String? venue,
    @JsonKey(name: 'alamat') String? venueAlt,
  }) = _EticketDetail;

  factory EticketDetail.fromJson(Map<String, Object?> json) =>
      _$EticketDetailFromJson(json);
}

extension EticketDetailX on EticketDetail {
  String get resolvedTicketCode =>
      ticketCode.trim().isNotEmpty ? ticketCode : ticketCodeAlt;

  String get resolvedEventName {
    if (eventName != null && eventName!.trim().isNotEmpty) return eventName!;
    if (eventNameAlt != null && eventNameAlt!.trim().isNotEmpty) return eventNameAlt!;
    return '';
  }

  String get resolvedCategoryName {
    if (categoryName != null && categoryName!.trim().isNotEmpty) return categoryName!;
    if (categoryNameAlt != null && categoryNameAlt!.trim().isNotEmpty) return categoryNameAlt!;
    return '';
  }

  String get resolvedOwnerName {
    if (ownerName != null && ownerName!.trim().isNotEmpty) return ownerName!;
    if (ownerNameAlt != null && ownerNameAlt!.trim().isNotEmpty) return ownerNameAlt!;
    return '';
  }

  String get resolvedVenue {
    if (venue != null && venue!.trim().isNotEmpty) return venue!;
    if (venueAlt != null && venueAlt!.trim().isNotEmpty) return venueAlt!;
    return '';
  }

  DateTime? get resolvedEventStart => eventStart ?? eventStartAlt;

  /// Data yang dirender sebagai QR — prioritas qr_secret (16-byte hex),
  /// lalu qr_code/qr_data bila tersedia.
  String get qrPayload {
    if (qrSecret != null && qrSecret!.trim().isNotEmpty) return qrSecret!.trim();
    if (qrCode != null && qrCode!.trim().isNotEmpty) return qrCode!.trim();
    if (qrData != null && qrData!.trim().isNotEmpty) return qrData!.trim();
    // Fallback: kode tiket itu sendiri (masih valid untuk ditampilkan)
    return resolvedTicketCode;
  }

  bool get isActive => status.toLowerCase() == 'active';
  bool get isUsed => status.toLowerCase() == 'used';
  bool get isCancelled => status.toLowerCase() == 'cancelled';
}
