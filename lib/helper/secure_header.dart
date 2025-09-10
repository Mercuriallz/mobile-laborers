import 'dart:convert';
import 'package:crypto/crypto.dart';

class SecureHeader {
  static const _secret = '';
  static const _acceptVersion = '1.0.0';
  
  static Map<String, String> getHeadersForGet() {
    return {
      'accept-version': _acceptVersion,
    };
  }
  
  static Map<String, String> getHeadersForModification(dynamic body) {
    final rawBody = jsonEncode(body);
    final timestamp = DateTime.now().millisecondsSinceEpoch.toString();
    final hmac = Hmac(sha256, utf8.encode(_secret));
    final digest = hmac.convert(utf8.encode(rawBody + timestamp)).toString();
    
    return {
      'accept-version': _acceptVersion,
      'x-timestamp': timestamp,
      'x-signature': digest,
      'Content-Type': "application/json",
    };
  }
  
  static Map<String, String> generateHeaders(dynamic body) {
    return getHeadersForModification(body);
  }
}