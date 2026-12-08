import 'package:dio/dio.dart';

class ApiService {
  final Dio _dio;

  ApiService(this._dio);

  getRequest({
    required String endpoint,
    Map<String, dynamic>? queryParameters,
  }) async {
    Response response = await _dio.get(
      endpoint,
      queryParameters: queryParameters,
    );
    return response;
  }
}
