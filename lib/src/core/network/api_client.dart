import 'package:aftertone/src/core/network/interceptors/request_logging_interceptor.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

/// Shared HTTP transport. Each API owns a client with its own base URL.
class ApiClient {
  new({
    required String baseUrl,
    Map<String, dynamic>? headers,
    Set<String> omittedBodyFields = const {},
  }) : _dio = Dio(
         BaseOptions(
           baseUrl: baseUrl,
           connectTimeout: const Duration(seconds: 12),
           receiveTimeout: const Duration(seconds: 20),
           headers: headers,
         ),
       ) {
    if (kDebugMode) {
      _dio.interceptors.add(
        RequestLoggingInterceptor(omittedBodyFields: omittedBodyFields),
      );
    }
  }

  final Dio _dio;

  Future<Response<T>> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) => _dio.get<T>(
    path,
    queryParameters: queryParameters,
    options: options,
    cancelToken: cancelToken,
  );

  /// Fetches and decodes a required response body.
  Future<R> getDecoded<T, R>(
    String path, {
    required R Function(T data) decoder,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    final response = await get<T>(
      path,
      queryParameters: queryParameters,
      options: options,
      cancelToken: cancelToken,
    );
    return await _decode(response, decoder);
  }

  /// Returns null for a missing resource (HTTP 404), not other failures.
  Future<R?> getDecodedOrNull<T, R>(
    String path, {
    required R Function(T data) decoder,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    final Response<T> response;
    try {
      response = await get<T>(
        path,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
    } on DioException catch (error) {
      if (error.type == DioExceptionType.badResponse &&
          error.response?.statusCode == 404) {
        return null;
      }
      rethrow;
    }

    if (response.statusCode == 404) return null;
    return await _decode(response, decoder);
  }

  /// Decodes a top-level JSON array using the supplied item decoder.
  Future<List<R>> getDecodedList<T, R>(
    String path, {
    required R Function(T data) decoder,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) => getDecoded<List<dynamic>, List<R>>(
    path,
    queryParameters: queryParameters,
    options: options,
    cancelToken: cancelToken,
    decoder: (data) => data.map((item) => decoder(item as T)).toList(),
  );

  R _decode<T, R>(Response<T> response, R Function(T data) decoder) {
    final data = response.data;
    if (data == null) {
      throw FormatException(
        'Missing response body for ${response.requestOptions.path}',
      );
    }
    return decoder(data);
  }

  Future<Response<T>> request<T>(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) => _dio.request<T>(
    path,
    data: data,
    queryParameters: queryParameters,
    options: options,
    cancelToken: cancelToken,
  );

  void close() => _dio.close(force: true);
}
