import 'package:mealtrips_vendor_v2/global_export.dart';

final networkServiceProvider = Provider<NetworkServiceImpl>((_) {
  return NetworkServiceImpl();
});

class NetworkServiceImpl implements NetworkService {
  final Dio _dio;
  NetworkServiceImpl() : _dio = Dio() {
    final baseOptions = BaseOptions(
      baseUrl: MealTripsRequestUrlStrings.BASE_URL,
      connectTimeout: const Duration(seconds: 60),
      receiveTimeout: const Duration(seconds: 60),
      contentType: 'application/json',
      validateStatus: _validateStatus,
    );
    // set the options

    _dio.options = baseOptions;

    final presetHeaders = <String, String>{
      Headers.acceptHeader: '*/*',
      HttpHeaders.contentTypeHeader: 'application/json',
    };

    _dio.options.headers = presetHeaders;
    _dio.interceptors.addAll(
      [
        if (kDebugMode)
          LogInterceptor(
            requestHeader: true,
            requestBody: true,
            responseBody: true,
            error: true,
          ),
      ],
    );
  }

  @override
  Future<Response> get(
    String uri, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
  }) async {
      final response = await _dio.get(
        uri,
        data: data,
        queryParameters: queryParameters,
      );

      return response;
  }

  @override
  Future<Response> post(
    String uri, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
  }) async {
    final response = await _dio.post(
      uri,
      data: data,
      queryParameters: queryParameters,
    );

    return response;
  }

   @override
  Future<Response> patch(
    String uri, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
  }) async {
    final response = await _dio.patch(
      uri,
      data: data,
      queryParameters: queryParameters,
    );

    return response;
  }

  @override
  Future<Response> delete(
    String uri, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
  }) async {
    final response = await _dio.delete(
      uri,
      data: data,
      queryParameters: queryParameters,
    );

    return response;
  }

  @override
  Future<Response> put(
    String uri, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
  }) async {
    final response = await _dio.put(
      uri,
      data: data,
      queryParameters: queryParameters,
    );

    return response;
  }

  @override
  Future<Response> formDataRequest(
    String uri, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
  }) async {
    FormData formData = FormData.fromMap(data);

    final response = await _dio.post(
      uri,
      data: formData,
      options: Options(contentType: 'multipart/form-data'),
    );
    return response;
  }

  @override
  Future<Response> formData(String uri, {required File file}) async {
    String fileName = file.path.split('/').last;
    FormData formData = FormData.fromMap(
      {
        "file": await MultipartFile.fromFile(file.path, filename: fileName),
      },
    );
    final response = await _dio.post(
      uri,
      data: formData,
    );
    return response;
  }

  /// validate the status of a request
  bool _validateStatus(int? status) {
    return status! == 200 || status == 201;
  }

  /// method to add a token or authorization on the created dio object
  @override
  void addAuthorization(String token) {
    _dio.options.headers.addAll({
      HttpHeaders.authorizationHeader: 'Bearer $token',
    });
  }

  @override
  void removeAuthorization() {
    _dio.options.headers.remove(HttpHeaders.authorizationHeader);
  }
}

extension ResponseExtension on Response {
  bool get isSuccess {
    final is200 = statusCode == HttpStatus.ok;
    final is201 = statusCode == HttpStatus.created;
    return is200 || is201;
  }
}