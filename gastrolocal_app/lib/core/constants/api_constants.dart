import 'package:flutter/foundation.dart';

abstract final class ApiConstants {
  static const String serverUrl = kIsWeb
      ? 'http://localhost:8080/'
      : 'http://10.0.2.2:8080/';

  static const String baseUrl = '${serverUrl}api/';

  static const String catalogo = 'catalogo';

  static String imagenUrl(String ruta) {
    if (ruta.trim().isEmpty) {
      return '';
    }

    if (ruta.startsWith('http://') ||
        ruta.startsWith('https://')) {
      return ruta;
    }

    return Uri.parse(serverUrl)
        .resolve(ruta.trim())
        .toString();
  }
}