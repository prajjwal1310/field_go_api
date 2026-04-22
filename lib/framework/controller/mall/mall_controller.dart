import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:field_go_api/framework/repository/mall/mall_model.dart';
import 'package:field_go_api/ui/utils/app_constants.dart';

final mallProviderController = ChangeNotifierProvider<MallController>((ref) {
  return MallController();
});

class MallController extends ChangeNotifier {
  List<MallElement> mall = [];
  List<bool> mallSwitch = [];
  int activeMall = 0;
  int deactiveMall = 0;

  void setSwitchValues() {
    mallSwitch = mall.map((val) {
      if (val.status ?? false) {
        return true;
      } else {
        return false;
      }
    }).toList();
    notifyListeners();
  }

  void toggleValues(bool val, index) {
    mallSwitch[index] = val;
    notifyListeners();
  }

  void setActiveCount() {
    var result = mall.where((x) => x.status == true);
    activeMall = result.length;
  }

  void setDeactiveCount() {
    var result = mall.where((x) => x.status == false);
    deactiveMall = result.length;
  }

  void decreaseActiveCount() {
    activeMall--;
    notifyListeners();
  }

  void decreaseDeactiveCount() {
    deactiveMall--;
    notifyListeners();
  }

  void increaseActiveCount() {
    activeMall++;
    notifyListeners();
  }

  void increaseDeactiveCount() {
    deactiveMall++;
    notifyListeners();
  }

  Future<void> loadMallJsonData() async {
    if (mall.isNotEmpty) return;

    String homeStringData = await rootBundle.loadString(AppConstants.strMallJson);
    dynamic mappedData = mallFromJson(homeStringData);
    Mall data = mappedData;
    mall = data.malls ?? [];
    setActiveCount();
    setDeactiveCount();
    setSwitchValues();
    notifyListeners();
  }
}