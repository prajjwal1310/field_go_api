import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:field_go_api/framework/provider/network/api_endpoints.dart';
import 'package:field_go_api/framework/provider/network/dio/dio_client.dart';
import 'package:field_go_api/framework/repository/dasboard/contract/dashboard_contract_repository.dart';
import 'package:field_go_api/framework/repository/dasboard/models/dashboard_trip_model.dart';
import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: DashboardContractRepository)
class DashboardImplementationRepository implements DashboardContractRepository {
  final DioClient dioClient;

  DashboardImplementationRepository(this.dioClient);

  @override
  Future<DashboardModel?> getDashboardData(String accessToken) async {
    try {
      Response? response = await dioClient.get(
        ApiEndpoints.apiDashboardUrl,
        token: accessToken,
      );
      if (response != null) {
        return dashboardModelFromJson(jsonEncode(response.data));
      }
    } catch (e) {
      debugPrint(e.toString());
    }
    return null;
  }
}