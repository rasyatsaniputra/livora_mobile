import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import 'locale_store.dart';

/// Implementasi [LocaleStore] dengan flutter_secure_storage — dependency
/// yang sudah ada (tidak menambah shared_preferences) dan konsisten dengan
/// penyimpanan sesi di core/auth.
class SecureLocaleStore implements LocaleStore {
  SecureLocaleStore(this._storage);

  final FlutterSecureStorage _storage;

  static const _languageKey = 'soundtix_language';

  @override
  Future<String?> readLanguageCode() => _storage.read(key: _languageKey);

  @override
  Future<void> writeLanguageCode(String code) =>
      _storage.write(key: _languageKey, value: code);
}
