import 'package:dio/dio.dart';

import '../../../core/constants/api_constants.dart';

class ApiService {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: ApiConstants.baseUrl,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      headers: {
        'Accept': 'application/json',
      },
    ),
  );

  Future<Map<String, dynamic>> obtenerCatalogo() async {
    final response = await _dio.get(
      ApiConstants.catalogo,
    );

    return Map<String, dynamic>.from(response.data);
  }
}