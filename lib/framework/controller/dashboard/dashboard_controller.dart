import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:field_go_api/framework/repository/dasboard/models/dashboard_trip_model.dart';
import 'package:field_go_api/ui/utils/app_constants.dart';

final dashboardProviderController = ChangeNotifierProvider<DashboardController>((ref) => DashboardController());

class DashboardController extends ChangeNotifier {
  List<Web> web = [];

  Future<void> loadHomeJsonData() async {
    if(web.isNotEmpty) return ;
    String homeStringData = await rootBundle.loadString(AppConstants.strUpcomingTripJson);
    dynamic mappedData = dashboardModelFromJson(homeStringData);
    DashboardModel data = mappedData;
    web = data.web ?? [];

    notifyListeners();
  }
}