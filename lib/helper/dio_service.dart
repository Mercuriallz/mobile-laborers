import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:dio/io.dart';
import 'package:mobile_laborers/certs/certs.dart';
import 'package:mobile_laborers/config/env_manager.dart';


class DioService {
  static Dio? _instance;
  
  static Future<Dio> getInstance() async {
    if (_instance != null) return _instance!;
    
    final dio = Dio(BaseOptions(
      followRedirects: false,
      validateStatus: (status) {
        return status! < 500;
      },
      baseUrl: EnvManager.apiUrl,
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
    ));
    
    if (dio.options.baseUrl.startsWith('https://')) {
      try {
        final certData = await rootBundle.load(Certs().certs);
        (dio.httpClientAdapter as IOHttpClientAdapter).createHttpClient = () {
          final sc = SecurityContext(withTrustedRoots: false);
          sc.setTrustedCertificatesBytes(certData.buffer.asUint8List());
          final httpClient = HttpClient(context: sc);
          httpClient.badCertificateCallback = (X509Certificate cert, String host, int port) {
            final baseUri = Uri.parse(EnvManager.apiUrl);
            final allowedHost = baseUri.host;
            
            return host == allowedHost;
          };
          return httpClient;
        };
      } catch (e) {
        // print("Error configuring SSL: $e");
      }
    }
    
    _instance = dio;
    return dio;
  }
}