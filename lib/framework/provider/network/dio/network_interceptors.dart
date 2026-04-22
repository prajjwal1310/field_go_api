import 'dart:developer';
import 'package:dio/dio.dart';

InterceptorsWrapper networkInterceptor(Dio dio) {
  return InterceptorsWrapper(
    onRequest: (request, handler) {
      log('REQUEST => ${request.method} ${request.uri}', name: 'ContactListDio');
      handler.next(request);
    },
    onResponse: (response, handler) {
      log('RESPONSE[${response.statusCode}] => ${response.realUri.path}', name: 'ContactListDio');
      handler.next(response);
    },
    onError: (error, handler) {
      log('ERROR[${error.response?.statusCode}] => ${error.requestOptions.uri}', name: 'ContactListDio');
      handler.next(error);
    },
  );
}