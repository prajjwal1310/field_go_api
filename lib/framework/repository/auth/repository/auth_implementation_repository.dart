import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:field_go_api/framework/provider/network/api_endpoints.dart';
import 'package:field_go_api/framework/provider/network/dio/dio_client.dart';
import 'package:field_go_api/framework/repository/auth/contract/auth_contract_repository.dart';
import 'package:field_go_api/framework/repository/auth/models/auth_model.dart';
import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: AuthContractRepository)
class AuthImplementationRepository implements AuthContractRepository {
  final DioClient dioClient;

  AuthImplementationRepository(this.dioClient);

  @override
  Future<AuthModel?> login(
    String email,
    String userType,
    String password,
  ) async {
    try {
      Response? response = await dioClient.post(ApiEndpoints.apiLoginUrl, {
        "email": email,
        "userType": userType,
        "password": password,
      });
      if (response != null) {
        return authModelFromJson(jsonEncode(response.data));
      }
    } catch (e) {
      debugPrint(e.toString());
    }
    return null;
  }
}