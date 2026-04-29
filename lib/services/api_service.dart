import 'package:dio/dio.dart';

class ApiService {
  final Dio dio = Dio(
    BaseOptions(
      baseUrl: 'https://jsonplaceholder.typicode.com',
      connectTimeout: const Duration(seconds: 5),
      receiveTimeout: const Duration(seconds: 5),
      headers: {
        'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/122.0.0.0 Safari/537.36',
        'Accept': 'application/json',
      },
    ),
  );

  Future<Response> get(String endpoint) async {
    try {
      return await dio.get(endpoint);
    } on DioException catch (e) {
      throw handleError(e);
    }
  }

  Future<Response> post(String endpoint, Map data) async {
    try {
      return await dio.post(endpoint, data: data);
    } on DioException catch (e) {
      throw handleError(e);
    }
  }

  String handleError(DioException e) {
    if (e.type == DioExceptionType.connectionTimeout) {
      return "Koneksi timeout";
    } else if (e.type == DioExceptionType.badResponse) {
      return "Server error: ${e.response?.statusCode}";
    } else {
      return "Terjadi kesalahan";
    }
  }
}
