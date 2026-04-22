import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:field_go_api/framework/repository/master/master_model.dart';
import 'package:field_go_api/ui/utils/app_constants.dart';

final masterProviderController = ChangeNotifierProvider<MasterController>((ref){
  return MasterController();
});

class MasterController extends ChangeNotifier{

  List<Country> country = [];
  List<States> state = [];
  List<City> city = [];
  List<ExpenseCategory> expense = [];
  List<Speciality> speciality = [];
  List<EmployeeType> employeeType = [];

  void toggleCountrySwitch(int index, bool val){
    country[index].status = val;
    for(int i=0;i<state.length;i++){
      if(country[state[i].countryId ?? 0].status == false){
        state[i].status = false;
      }
    }
    notifyListeners();
  }

  void toggleStateSwitch(int index, bool val){
    state[index].status = val;
    for(int i=0;i<city.length;i++){
      if(state[city[i].stateIndex ?? 0].status == false){
        city[i].status = false;
      }
    }
    notifyListeners();
  }

  void toggleCitySwitch(int index, bool val){
    city[index].status = val;
    notifyListeners();
  }

  void toggleSwitchExpense(int index, bool val){
    expense[index].status = val;
    notifyListeners();
  }

  void toggleSwitchSpeciality(int index, bool val){
    expense[index].status = val;
    notifyListeners();
  }

  void toggleSwitchEmployeeType(int index, bool val){
    expense[index].status = val;
    notifyListeners();
  }

  Future<void> loadMasterJsonData() async {
    if (country.isNotEmpty) return;

    String homeStringData = await rootBundle.loadString(AppConstants.strMasterJson);
    dynamic mappedData = masterFromJson(homeStringData);
    Master data = mappedData;
    country = data.country ?? [];
    city = data.city ?? [];
    state = data.state ?? [];
    employeeType = data.employeeType ?? [];
    expense = data.expenseCategory ?? [];
    speciality = data.speciality ?? [];
    notifyListeners();
  }
}