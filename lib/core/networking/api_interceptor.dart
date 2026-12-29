import 'package:dio/dio.dart';

class ApiInterceptor extends Interceptor {
  final String _token;

  ApiInterceptor({required String token}) : _token = token;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    options.headers['Authorization'] = 'Bearer $_token';
    options.headers['accept'] = 'application/json';
    handler.next(options);
  }
}
