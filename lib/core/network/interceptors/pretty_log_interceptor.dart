import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

class PrettyLogInterceptor extends Interceptor {
  final bool logHeaders;
  final bool logRequestBody;
  final bool logResponseBody;
  final bool logError;

  PrettyLogInterceptor({
    this.logHeaders = false,
    this.logRequestBody = true,
    this.logResponseBody = true,
    this.logError = true,
  });

  // ANSI Colors
  static const _reset = '\x1B[0m';
  static const _cyan = '\x1B[36m';
  static const _green = '\x1B[32m';
  static const _yellow = '\x1B[33m';
  static const _red = '\x1B[31m';
  static const _bold = '\x1B[1m';

  static const _divider = '─────────────────────────────────────────────────────────────';

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    options.extra['startTime'] = DateTime.now().millisecondsSinceEpoch;

    final method = options.method.toUpperCase();
    final uri = options.uri.toString();

    final buffer = StringBuffer();
    buffer.writeln('$_cyan$_bold🚀 [REQ] $method ➔ $uri$_reset');

    if (options.queryParameters.isNotEmpty) {
      buffer.writeln('$_cyan┌ Query Parameters:$_reset');
      _formatJson(options.queryParameters, buffer, _cyan);
    }

    if (logHeaders && options.headers.isNotEmpty) {
      buffer.writeln('$_cyan┌ Headers:$_reset');
      _formatJson(options.headers, buffer, _cyan);
    }

    if (logRequestBody && options.data != null) {
      buffer.writeln('$_cyan┌ Body:$_reset');
      _formatJson(options.data, buffer, _cyan);
    }

    buffer.write('$_cyan└$_divider$_reset');
    _print(buffer.toString());

    super.onRequest(options, handler);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    final startTime = response.requestOptions.extra['startTime'] as int?;
    final duration = startTime != null
        ? '${DateTime.now().millisecondsSinceEpoch - startTime}ms'
        : '';
    final statusCode = response.statusCode ?? 200;
    final statusMsg = response.statusMessage ?? 'OK';
    final uri = response.requestOptions.uri.toString();

    final color = statusCode >= 200 && statusCode < 300
        ? _green
        : (statusCode >= 300 && statusCode < 400 ? _yellow : _red);

    final buffer = StringBuffer();
    buffer.writeln('$color$_bold✅ [RES $statusCode $statusMsg] ($duration) ➔ $uri$_reset');

    if (logResponseBody && response.data != null) {
      buffer.writeln('$color┌ Data:$_reset');
      _formatJson(response.data, buffer, color);
    }

    buffer.write('$color└$_divider$_reset');
    _print(buffer.toString());

    super.onResponse(response, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (!logError) {
      return super.onError(err, handler);
    }

    final startTime = err.requestOptions.extra['startTime'] as int?;
    final duration = startTime != null
        ? '${DateTime.now().millisecondsSinceEpoch - startTime}ms'
        : '';
    final statusCode = err.response?.statusCode;
    final statusMsg = err.response?.statusMessage ?? err.type.name;
    final uri = err.requestOptions.uri.toString();

    final buffer = StringBuffer();
    buffer.writeln('$_red$_bold❌ [ERR ${statusCode ?? ''} $statusMsg] ($duration) ➔ $uri$_reset');

    buffer.writeln('$_red┌ Error Type: ${err.type}$_reset');
    if (err.message != null) {
      buffer.writeln('$_red│ Message: ${err.message}$_reset');
    }

    if (err.response?.data != null) {
      buffer.writeln('$_red┌ Response Body:$_reset');
      _formatJson(err.response!.data, buffer, _red);
    }

    buffer.write('$_red└$_divider$_reset');
    _print(buffer.toString());

    super.onError(err, handler);
  }

  void _formatJson(dynamic data, StringBuffer buffer, String color) {
    try {
      dynamic jsonObject = data;
      if (data is String) {
        try {
          jsonObject = jsonDecode(data);
        } catch (_) {
          // Plain string
          _printMultiline(data, buffer, color);
          return;
        }
      }

      if (jsonObject is Map || jsonObject is List) {
        const encoder = JsonEncoder.withIndent('  ');
        final prettyJson = encoder.convert(jsonObject);
        _printMultiline(prettyJson, buffer, color);
      } else {
        _printMultiline(data.toString(), buffer, color);
      }
    } catch (_) {
      _printMultiline(data.toString(), buffer, color);
    }
  }

  void _printMultiline(String text, StringBuffer buffer, String color) {
    final lines = text.split('\n');
    for (final line in lines) {
      buffer.writeln('$color│ $line$_reset');
    }
  }

  void _print(String message) {
    // Dùng debugPrint giúp chia nhỏ dòng, không bị Android logcat cắt bớt khi JSON quá dài
    debugPrint(message);
  }
}
