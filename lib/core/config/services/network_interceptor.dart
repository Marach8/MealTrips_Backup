part of 'network_service.dart';

class _TokenInterceptor extends Interceptor {
  // final _db = locator<DBService>();
  final _api = locator<NetworkService>();

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    const token = "_db.getToken()";
    options.headers['Authorization'] = 'Bearer $token';
    super.onRequest(options, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    if (err.response?.statusCode == 401) {
      final newToken = await _refreshToken();
      if (newToken != null) {
        err.requestOptions.headers['Authorization'] = 'Bearer $newToken';
        try {
          final response = await Dio().request(
            err.requestOptions.path,
            options: Options(headers: err.requestOptions.headers),
          );
          handler.resolve(response);
          return;
        } catch (e) {
          err = e as DioException;
        }
      }
    }

    handler.next(err);
  }

  Future<String?> _refreshToken() async {
    final refreshToken = await _api.get(
      endpoint: "/refresh-token",
    );
    return refreshToken.data['token'];
  }
}
