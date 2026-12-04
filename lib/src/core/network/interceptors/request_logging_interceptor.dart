import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart' show debugPrintSynchronously;

/// Bounded, debug-only HTTP logging, shared by every API client.
class RequestLoggingInterceptor extends Interceptor {
  new({
    Set<String> omittedBodyFields = const {},
    this.logRequestHeaders = false,
    this.logRequestBody = true,
    this.logResponseHeaders = false,
    this.logResponseBody = true,
  }) : _omittedBodyFields = Set<String>.unmodifiable(
         omittedBodyFields.map((field) => field.toLowerCase()),
       );

  final bool logRequestHeaders;
  final bool logRequestBody;
  final bool logResponseHeaders;
  final bool logResponseBody;
  final Set<String> _omittedBodyFields;

  static const _stopwatchKey = 'aftertone.http.stopwatch';
  static const _requestIdKey = 'aftertone.http.requestId';
  static const _maxWidth = 100;
  static const _maxItems = 4;
  static const _maxFields = 16;
  static const _maxDepth = 5;
  static const _maxStringLength = 160;
  static const _maxSectionLines = 100;
  static const _encoder = JsonEncoder.withIndent('  ');
  static const _sensitiveFields = {
    'authorization',
    'proxy-authorization',
    'cookie',
    'set-cookie',
    'api-key',
    'api_key',
    'apikey',
    'x-api-key',
    'token',
    'access_token',
    'refresh_token',
    'password',
    'secret',
    'client_secret',
  };
  static int _nextRequestId = 0;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    options.extra[_stopwatchKey] = Stopwatch()..start();
    options.extra[_requestIdKey] = ++_nextRequestId;
    _log(
      options,
      event: 'Request',
      sections: [
        if (options.queryParameters.isNotEmpty)
          ('Query parameters', _format(options.queryParameters)),
        if (logRequestHeaders && options.headers.isNotEmpty)
          ('Request headers', _format(options.headers)),
        if (logRequestBody && options.data != null)
          ('Request body', _format(options.data)),
      ],
    );
    handler.next(options);
  }

  @override
  void onResponse(
    Response<dynamic> response,
    ResponseInterceptorHandler handler,
  ) {
    final options = response.requestOptions;
    _log(
      options,
      event: 'Response',
      status: _status(response),
      duration: _elapsed(options),
      sections: [
        if (logResponseHeaders && response.headers.map.isNotEmpty)
          ('Response headers', _format(response.headers.map)),
        if (logResponseBody)
          (_bodyTitle(response.data), _format(response.data)),
      ],
    );
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final options = err.requestOptions;
    final response = err.response;
    final duration = _elapsed(options);
    if (err.type == DioExceptionType.cancel) {
      _log(options, event: 'Cancelled', duration: duration);
      handler.next(err);
      return;
    }
    _log(
      options,
      event: 'Error',
      status: _status(response),
      duration: duration,
      sections: [
        (
          'Error details',
          [
            'Type: ${err.type.name}',
            'Message: ${_errorMessage(err)}',
          ].join('\n'),
        ),
        if (logResponseHeaders &&
            response != null &&
            response.headers.map.isNotEmpty)
          ('Response headers', _format(response.headers.map)),
        if (logResponseBody && response?.data != null)
          (_bodyTitle(response?.data), _format(response?.data)),
      ],
    );
    handler.next(err);
  }

  String _status(Response<dynamic>? response) {
    if (response == null) return 'No HTTP response';
    final code = response.statusCode;
    final message = response.statusMessage ?? '';
    return '$code $message'.trimRight();
  }

  String _elapsed(RequestOptions options) {
    final stopwatch = options.extra.remove(_stopwatchKey) as Stopwatch?;
    stopwatch?.stop();
    return stopwatch == null
        ? 'Unknown duration'
        : '${stopwatch.elapsedMilliseconds} ms';
  }

  String _bodyTitle(Object? data) {
    if (data is Uint8List) return 'Response body · ${data.length} bytes';
    if (data is List<Object?>) return 'Response body · ${data.length} items';
    return 'Response body';
  }

  String _format(Object? value) =>
      value == null ? '(none)' : _encoder.convert(_preview(value));

  Object? _preview(Object? value, {int depth = 0}) {
    if (value == null || value is bool) return value;
    if (value is num) return value.isFinite ? value : value.toString();
    if (value is String) return _truncate(value, _maxStringLength);
    if (value is Uint8List) return '<binary data: ${value.length} bytes>';
    if (depth >= _maxDepth) return '<nested value omitted>';

    if (value is FormData) {
      return <String, Object?>{
        'fields': <Object?>[
          for (final entry in value.fields.take(_maxFields))
            {
              entry.key: _previewField(
                entry.key,
                entry.value,
                depth: depth + 1,
              ),
            },
          if (value.fields.length > _maxFields)
            '<${value.fields.length - _maxFields} more fields omitted>',
        ],
        'files': <Object?>[
          for (final entry in value.files.take(_maxItems))
            {
              'field': entry.key,
              'filename': _previewField(
                entry.key,
                entry.value.filename,
                depth: depth + 1,
              ),
              'length': entry.value.length,
              'contentType': entry.value.contentType.toString(),
            },
          if (value.files.length > _maxItems)
            '<${value.files.length - _maxItems} more files omitted>',
        ],
      };
    }
    if (value is Map<Object?, Object?>) {
      return <String, Object?>{
        for (final entry in value.entries.take(_maxFields))
          entry.key.toString(): _previewField(
            entry.key.toString(),
            entry.value,
            depth: depth + 1,
          ),
        if (value.length > _maxFields)
          '…': '<${value.length - _maxFields} more fields omitted>',
      };
    }
    if (value is List<Object?>) {
      return <Object?>[
        for (final item in value.take(_maxItems))
          _preview(item, depth: depth + 1),
        if (value.length > _maxItems)
          '<${value.length - _maxItems} more items omitted>',
      ];
    }
    return '<${value.runtimeType}>';
  }

  Object? _previewField(String key, Object? value, {required int depth}) {
    if (_isSensitive(key)) return '<redacted>';
    if (_omittedBodyFields.contains(key.toLowerCase())) {
      return switch (value) {
        null => null,
        String() => '<omitted: ${value.length} chars>',
        _ => '<omitted>',
      };
    }
    return _preview(value, depth: depth);
  }

  bool _isSensitive(String key) => _sensitiveFields.contains(key.toLowerCase());

  Uri _safeUri(Uri uri) {
    final parameters = uri.queryParametersAll;
    if (!parameters.keys.any(_isSensitive) && uri.userInfo.isEmpty) {
      return uri;
    }
    return uri.replace(
      userInfo: '',
      queryParameters: {
        for (final entry in parameters.entries)
          entry.key: _isSensitive(entry.key) ? ['REDACTED'] : entry.value,
      },
    );
  }

  String _errorMessage(DioException error) {
    final uri = error.requestOptions.uri;
    var message = error.message ?? 'Unknown error';
    message = message.replaceAll(uri.toString(), _safeUri(uri).toString());
    return _truncate(message, _maxStringLength);
  }

  String _truncate(String value, int limit) {
    if (value.length <= limit) return value;
    final preview = String.fromCharCodes(value.runes.take(limit));
    return '$preview… (${value.length} chars total)';
  }

  Iterable<String> _wrap(String value) sync* {
    const width = _maxWidth - 3;
    for (final line in value.split('\n')) {
      final characters = line.runes.iterator;
      var chunk = <int>[];
      while (characters.moveNext()) {
        chunk.add(characters.current);
        if (chunk.length == width) {
          yield String.fromCharCodes(chunk);
          chunk = <int>[];
        }
      }
      if (chunk.isNotEmpty || line.isEmpty) yield String.fromCharCodes(chunk);
    }
  }

  void _writeLines(StringBuffer buffer, String value) {
    final lines = _wrap(value).take(_maxSectionLines + 1).toList();
    for (final line in lines.take(_maxSectionLines)) {
      buffer.writeln('║  $line');
    }
    if (lines.length > _maxSectionLines) {
      buffer.writeln('║  … remaining lines omitted');
    }
  }

  void _log(
    RequestOptions options, {
    required String event,
    String? status,
    String? duration,
    List<(String, String)> sections = const [],
  }) {
    final id = options.extra[_requestIdKey] ?? '?';
    final header = [
      '$event #$id',
      options.method,
      ?status,
      ?duration,
    ].join(' ║ ');
    final buffer = StringBuffer()
      ..writeln()
      ..writeln('╔╣ $header');
    _writeLines(buffer, _safeUri(options.uri).toString());
    for (final (title, content) in sections) {
      buffer.writeln('╟─ $title');
      _writeLines(buffer, content);
    }
    buffer.write('╚${'═' * (_maxWidth - 1)}');

    // Print synchronously, one bounded line at a time, to avoid throttled
    // debugPrint queues and platform log-entry length limits.
    buffer.toString().split('\n').forEach(debugPrintSynchronously);
  }
}
