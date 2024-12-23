import 'dart:io';
import 'package:dio/dio.dart';

abstract class NetworkService {
  /// get
  Future<Response> get(
    String uri, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
  });

  /// post
  Future<Response> post(
    String uri, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
  });

  /// put
  Future<Response> put(
    String uri, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
  });

  /// put
  Future<Response> patch(
    String uri, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
  });

  /// delete
  Future<Response> delete(
    String uri, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
  });

  ///For requests in form type (like changing of passwords)
  Future<Response> formDataRequest(
    String uri, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
  });

  Future<Response> formData(String uri, {required File file});


  void addAuthorization(String token);

  void removeAuthorization();
}
