import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import 'secure_locale_store.dart';

/// Boundary penyimpanan bahasa (tiket 15). Dipisah dari [LocaleController]
/// supaya persistence bisa diganti di test tanpa menyentuh plugin native —
/// mengikuti pola seam `TokenStore` yang sudah dipakai di core/auth.
abstract interface class LocaleStore {
  Future<String?> readLanguageCode();

  Future<void> writeLanguageCode(String code);
}

final localeStoreProvider = Provider<LocaleStore>(
  (ref) => SecureLocaleStore(const FlutterSecureStorage()),
);

/// Dua bahasa yang didukung; nilai lain diabaikan saat restore.
bool isSupportedLanguageCode(String? code) => code == 'id' || code == 'en';
