import 'package:field_go_api/framework/repository/dasboard/models/dashboard_trip_model.dart';

abstract class DashboardContractRepository {
  Future<DashboardModel?> getDashboardData(String accessToken);
}