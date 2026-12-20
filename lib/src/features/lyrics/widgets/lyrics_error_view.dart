import 'dart:io';

import 'package:aftertone/src/core/localization/generated/strings.g.dart';
import 'package:aftertone/src/widgets/app_state_view.dart';
import 'package:dio/dio.dart';
import 'package:material_ui/material_ui.dart';

/// Shared error presentation for lyrics requests and song searches.
class LyricsErrorView extends StatelessWidget {
  const new({
    super.key,
    required this.error,
    required this.onRetry,
    required this.retrying,
  });

  final Object error;
  final VoidCallback onRetry;
  final bool retrying;

  @override
  Widget build(BuildContext context) => AppErrorView(
    message: _errorMessage(context.t, error),
    onRetry: onRetry,
    retrying: retrying,
  );
}

/// Describes what failed without assuming that a connection error means
/// the device is offline. An HTTP response can identify a service failure,
/// but DNS, connection and timeout failures cannot establish its cause.
String _errorMessage(Translations t, Object error) {
  final cause = error is DioException ? error.error : error;
  if (cause is TlsException) return t.lyrics.secureConnectionError;

  if (error is! DioException) {
    return cause is SocketException
        ? t.lyrics.networkError
        : t.common.loadError;
  }

  return switch (error.type) {
    DioExceptionType.connectionError => t.lyrics.networkError,
    DioExceptionType.connectionTimeout ||
    DioExceptionType.sendTimeout ||
    DioExceptionType.receiveTimeout ||
    DioExceptionType.transformTimeout => t.lyrics.timeoutError,
    DioExceptionType.badCertificate => t.lyrics.secureConnectionError,
    DioExceptionType.badResponse => switch (error.response?.statusCode) {
      408 => t.lyrics.timeoutError,
      429 => t.lyrics.rateLimitError,
      final int status when status >= 500 && status < 600 =>
        t.lyrics.serviceError,
      _ => t.common.loadError,
    },
    DioExceptionType.unknown when cause is SocketException =>
      t.lyrics.networkError,
    DioExceptionType.cancel || DioExceptionType.unknown => t.common.loadError,
  };
}
