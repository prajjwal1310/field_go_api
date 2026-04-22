import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:field_go_api/framework/repository/field_agent/field_agent_model.dart';
import 'package:field_go_api/ui/utils/app_constants.dart';

final fieldAgentProviderController = ChangeNotifierProvider<FieldAgentController>((ref) => FieldAgentController());

class FieldAgentController extends ChangeNotifier {
  List<Agent> agent = [];
  List<bool> switchValues = [];
  int activeCount = 0;
  int deactiveCount = 0;

  void setSwitchValues() {
    switchValues = agent.map((val) {
      if (val.status == "active") {
        return true;
      } else {
        return false;
      }
    }).toList();
    notifyListeners();
  }

  void decreaseActiveCount() {
    activeCount--;
    notifyListeners();
  }

  void decreaseDeactiveCount() {
    deactiveCount--;
    notifyListeners();
  }

  void increaseActiveCount() {
    activeCount++;
    notifyListeners();
  }

  void increaseDeactiveCount() {
    deactiveCount++;
    notifyListeners();
  }

  void toggleValues(bool val, index) {
    switchValues[index] = val;
    notifyListeners();
  }

  void setActiveCount() {
    var result = agent.where((x) => x.status == "active");
    activeCount = result.length;
  }

  void setDeactiveCount() {
    var result = agent.where((x) => x.status != "active");
    deactiveCount = result.length;
  }

  Future<void> loadAgentJsonData() async {
    if (agent.isNotEmpty) return;
    String homeStringData = await rootBundle.loadString(AppConstants.strFieldAgentJson);
    dynamic mappedData = fieldAgentFromJson(homeStringData);
    FieldAgent data = mappedData;
    agent = data.agent ?? [];
    setActiveCount();
    setDeactiveCount();
    setSwitchValues();
    notifyListeners();
  }
}
