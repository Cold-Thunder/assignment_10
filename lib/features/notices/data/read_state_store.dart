import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

/// Persists read flags locally so they survive an app restart.
class ReadStateStore {
  ReadStateStore(this._prefs);

  static const _key = 'notice_read_flags_v1';
  final SharedPreferences _prefs;

  Map<String, bool> load() {
    final raw = _prefs.getString(_key);
    if (raw == null) return {};
    try {
      final decoded = jsonDecode(raw) as Map<String, dynamic>;
      return decoded.map((id, value) => MapEntry(id, value == true));
    } on Object {
      return {};
    }
  }

  Future<void> save(Map<String, bool> flags) =>
      _prefs.setString(_key, jsonEncode(flags));
}
