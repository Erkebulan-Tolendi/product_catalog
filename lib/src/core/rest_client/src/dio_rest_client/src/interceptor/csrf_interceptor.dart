import 'dart:io';
import 'package:dio/dio.dart';
import 'package:product_catalog/src/core/utils/talker_logger_util.dart';

/// Пока не будет использоваться
/// Вместе этого будем просто поставить уникальный uuid
class CsrfInterceptor extends Interceptor {

  CsrfInterceptor();

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    // 1) Извлекаем csrf_token из заголовков Set-Cookie
    final setCookieHeaders = response.headers['set-cookie'] ?? [];
    for (final header in setCookieHeaders) {
      try {
        final cookie = Cookie.fromSetCookieValue(header);
        if (cookie.name.toLowerCase() == 'csrf_token') {
          // Сохраняем только значение токена, т.к. для передачи в заголовке

          break;
        }
      } catch (e, st) {
        TalkerLoggerUtil.talker.error('[CsrfInterceptor] #onResponse 1 $e', e, st);
      }
    }
    handler.next(response);
  }

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    // 2) Для любых изменяющих запросов добавляем заголовок
    final method = options.method.toUpperCase();
    if (['POST', 'PUT', 'DELETE'].contains(method)) {
    }
    handler.next(options);
  }
}
