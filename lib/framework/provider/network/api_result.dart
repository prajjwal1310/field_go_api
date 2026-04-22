import 'package:field_go_api/framework/provider/network/network_exceptions.dart';

abstract class ApiResult<T> {
  const ApiResult();

  void when({required void Function(T data) success, required void Function(NetworkExceptions error) failure});
}

class Success<T> extends ApiResult<T> {
  final T data;

  const Success({required this.data});

  @override
  void when({required void Function(T data) success, required void Function(NetworkExceptions error) failure}) {
    success(data);
  }
}

class Failure<T> extends ApiResult<T> {
  final NetworkExceptions error;

  const Failure({required this.error});

  @override
  void when({required void Function(T data) success, required void Function(NetworkExceptions error) failure}) {
    failure(error);
  }
}