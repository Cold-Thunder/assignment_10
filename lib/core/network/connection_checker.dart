
import 'dart:io';

class ConnectionChecker {
  static Future<bool> hasConnection() async {
    try {
      final result = await InternetAddress.lookup(
        'google.com',
      ).timeout(const Duration(seconds: 5));

      return result.isNotEmpty &&
          result.any((address) => address.rawAddress.isNotEmpty);
    } catch (_) {
      return false;
    }
  }
}
