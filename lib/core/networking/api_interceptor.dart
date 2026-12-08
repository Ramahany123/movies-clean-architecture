import 'package:dio/dio.dart';

class ApiInterceptor extends Interceptor {
  static const String _token =
      "eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiI2YzRiZjExZGQxZGFmMDE5MmIwNmNkNjBhZGRjYmVhYSIsIm5iZiI6MTc3NDUwNDA1NS4zMDMsInN1YiI6IjY5YzRjODc3OTQzMmRmYjI5YjgzM2I5ZSIsInNjb3BlcyI6WyJhcGlfcmVhZCJdLCJ2ZXJzaW9uIjoxfQ.5NVu30mVQ-kgQwHzuWTC0-ps-7vbBTrfn2kpTwQn_Zo";
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    // 1. Add the Bearer Token to the Authorization header
    options.headers['Authorization'] = 'Bearer $_token';

    // 2. Add the accept header as per the curl command
    options.headers['accept'] = 'application/json';

    // 3. Forward the request
    super.onRequest(options, handler);
  }
}
