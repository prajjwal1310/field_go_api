import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:field_go_api/framework/repository/model/expense/expense.dart';

final expenseControllerProvider = ChangeNotifierProvider((_)=>ExpenseController());
class ExpenseController extends ChangeNotifier{
  ExpenseModel expense = ExpenseModel();
  String selectedDropDownValue = '';
  List<String> expenseDropDownVal = ['Option 1', 'Option 2', 'Option 3'];
  List expenseCount = [0,0,0,0,0,0];

  void selectValue(String? value){
    selectedDropDownValue = value ?? '';
    notifyListeners();
  }

  void addExpense(int index){
    expenseCount[index]++;
    notifyListeners();
  }

  void removeExpense(int index){
    expenseCount[index]--;
    notifyListeners();
  }

  Future<void> loadData() async{
    String response = await rootBundle.loadString('assets/jsons/json_expense.json');
    final data  = expenseModelFromJson(response);
    expense = data;
    notifyListeners();
  }
}