import 'package:dio/dio.dart';
import 'package:docdoc_app/core/data/local_data/flutter_secure_storafe.dart';

 class ApiService {
  final   Dio dio;

  ApiService({required this.dio});
  

   Future<Response> post({
    required String endpoint,
    Map<String, dynamic>? data = const {},
    Map<String, dynamic>? queryParameters,
  }) async {
    var response = await dio.post(
      endpoint,
      data: FormData.fromMap(data!),
      queryParameters: queryParameters,
      options: Options(
        sendTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 15),
        headers: {
          'Accept': "application/json",
          "Authorization": 'Bearer ${LocalUserData.token}'
        },
      ),
    );
    return response;
  }

   Future<Response> get({
    required String endpoint,
    Map<String, dynamic>? queryParameters
  }) async {
    return await dio.get(
      endpoint,
      queryParameters: queryParameters,
      options: Options(
        sendTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 15),
        headers: {
          // 'Content-Type': 'application/json',
          'Accept': "application/json",
          "Authorization": 'Bearer ${LocalUserData.token}'
        }, //Bearer
      ),
    );
  }

   Future<Response> delete({
    required String endpoint,
    Map<String, dynamic>? queryParameters,
  }) async {
    return await dio.delete(
      endpoint,
      queryParameters: queryParameters,
      options: Options(
        sendTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 15),
        headers: {
          'Accept': 'application/json',
          "Authorization": 'Bearer ${LocalUserData.token}'
        },
      ),
    );
  }
}