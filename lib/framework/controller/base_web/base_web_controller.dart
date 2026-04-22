import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:field_go_api/ui/attendance/web/attendance_web.dart';
import 'package:field_go_api/ui/cms/web/cms_web.dart';
import 'package:field_go_api/ui/field_agent/web/field_agent_web.dart';
import 'package:field_go_api/ui/home/web/home_web.dart';
import 'package:field_go_api/ui/malls/web/malls_web.dart';
import 'package:field_go_api/ui/master/city/city_web.dart';
import 'package:field_go_api/ui/master/country/country_web.dart';
import 'package:field_go_api/ui/master/employee_type/employee_web.dart';
import 'package:field_go_api/ui/master/expense_category/expense_web.dart';
import 'package:field_go_api/ui/master/speciality/speciality_web.dart';
import 'package:field_go_api/ui/master/state/state_web.dart';
import 'package:field_go_api/ui/trip/web/trip_web.dart';
import 'package:field_go_api/ui/utils/app_constants.dart';

final baseWebProviderController = ChangeNotifierProvider<BaseWebController>((ref) {
  return BaseWebController();
});

class BaseWebController extends ChangeNotifier {
  List<String> drawerList = ["Dashboard", "Master", "Field Agent", "Malls", "Expense", "Trip", "Attendace", "CMS"];

  List<String> masterList = [
    AppConstants.strCountry,
    AppConstants.strState,
    AppConstants.strCity,
    AppConstants.strExpenseCategory,
    AppConstants.strSpeciality,
    AppConstants.strEmployeeType,
  ];

  List<String> svgList = [
    AppConstants.svgDashboard,
    AppConstants.svgSetting,
    AppConstants.svgSales,
    AppConstants.svgClient,
    AppConstants.svgClient,
    AppConstants.svgBriefcase,
    AppConstants.strAttendanceIcon,
    AppConstants.svgCms,
  ];

  bool showMasterList = false;
  int selectedIndex = 0;
  int masterIndex = -1;

  List screens = [
    HomeWeb(),
    [
      CountryWeb(),
      StateWeb(),
      CityWeb(),
      ExpenseWeb(),
      SpecialityWeb(),
      EmployeeWeb()
    ],
    FieldAgentWeb(),
    MallsWeb(),
    ExpenseWeb(),
    TripWeb(),
    AttendanceWeb(),
    CmsWeb(),
  ];

  void toggleMasterList() {
    showMasterList = !showMasterList;
    notifyListeners();
  }

  void setIndex(int val) {
    selectedIndex = val;
    notifyListeners();
  }

  void setMasterIndex(int val) {
    masterIndex = val;
    notifyListeners();
  }
}
