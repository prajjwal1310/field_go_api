import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';

class DioClient {
  final Dio dio;

  DioClient(this.dio);

  Map<String, dynamic> getHeader({String? token}) {
    final headers = {
      "Accept": "application/json",
      "content-type": Headers.jsonContentType,
      'contentType': 'application/json',
    };
    if (token != null) {
      headers.addAll({"X-Auth-Token": token});
    }
    return headers;
  }

  Future<Response?> post(String url, Object? data) async {
    dio.options.headers = getHeader();
    try {
      Response response = await dio.post(url, data: data);
      if (response.data["status"] == 200) {
        return response;
      }
    } catch (e) {
      debugPrint(e.toString());
    }
    return null;
  }

  Future<Response?> get(String url, {String? token}) async {
    dio.options.headers = getHeader(token: token);
    Response response = await dio.get(url);
    if (response.data["status"] == 200 || response.data["status"] == 201) {
      return response;
    }
    return null;
  }

  Future<String?> put(String url, Object? data) async {
    dio.options.headers = getHeader();
    Response response = await dio.put(url, data: data);
    if (response.data["status"] == 200 || response.data["status"] == 201) {
      return jsonEncode(response.data);
    }
    return null;
  }

  Future<String?> delete(String url) async {
    dio.options.headers = getHeader();
    Response response = await dio.delete(url);
    if (response.data["status"] == 200) {
      return jsonEncode(response.data);
    }
    return null;
  }
}
