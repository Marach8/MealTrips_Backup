import 'package:dio/dio.dart';
import 'package:mealtrips_vendor_v2/core/config/config.dart';
import 'package:mealtrips_vendor_v2/shared/shared.dart';
import 'package:super_network_logger/super_network_logger.dart';

part 'network_interceptor.dart';

class NetworkService {
  late Dio _dio;
  // final _db = locator<DBService>();

  NetworkService() {
    _dio = Dio(
      BaseOptions(
        baseUrl: AppConstants.BASE_URL,
        headers: {
          'Content-type': 'application/json',
          'Accept': 'application/json',
        },
        connectTimeout: const Duration(seconds: 60),
        receiveTimeout: const Duration(seconds: 60),
      ),
    );
    _dio.interceptors.add(_TokenInterceptor());
    _dio.interceptors.add(SuperNetworkLogger());
  }

  Future<Response> get({
    required String endpoint,
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      final response = await _dio.get(
        endpoint,
        queryParameters: queryParameters,
      );
      return response;
    } on DioException {
      rethrow;
    } catch (e) {
      rethrow;
    }
  }

  Future<Response> post({
    required String endpoint,
    required Map<String, dynamic> body,
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      final response = await _dio.post(
        endpoint,
        data: body,
        queryParameters: queryParameters,
      );
      return response;
    } on DioException {
      rethrow;
    } catch (e) {
      rethrow;
    }
  }

  Future<Response> delete({
    required String endpoint,
    Map<String, dynamic>? body,
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      final response = await _dio.delete(
        endpoint,
        data: body ?? {},
        queryParameters: queryParameters,
      );
      return response;
    } on DioException {
      rethrow;
    } catch (e) {
      rethrow;
    }
  }

  Future<Response> put({
    required String endpoint,
    String? token,
    Map<String, dynamic>? body,
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      final response = await _dio.put(
        endpoint,
        data: body ?? {},
        queryParameters: queryParameters,
      );
      return response;
    } on DioException {
      rethrow;
    } catch (e) {
      rethrow;
    }
  }
}
