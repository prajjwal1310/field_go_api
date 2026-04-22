import 'package:dio/dio.dart';
import 'package:field_go_api/framework/provider/network/dio/dio_client.dart';
import 'package:field_go_api/framework/provider/network/dio/network_interceptors.dart';
import 'package:injectable/injectable.dart';

@module
abstract class DioSetup {
  @lazySingleton
  DioClient getDioClientInstance() {
    Dio dio = Dio(
      BaseOptions(
        baseUrl: "http://cloud1.kodyinfotech.com:9551/field-go",
        contentType: Headers.jsonContentType,
        receiveTimeout: Duration(seconds: 5),
        sendTimeout: Duration(seconds: 5),
      ),
    );

    dio.interceptors.add(networkInterceptor(dio));

    return DioClient(dio);
  }
}