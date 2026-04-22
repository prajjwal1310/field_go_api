import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:field_go_api/framework/repository/model/trip/trip.dart';
import 'package:intl/intl.dart';

final tripControllerProvider = ChangeNotifierProvider((_)=>TripController());

class TripController extends ChangeNotifier {
  Welcome trips = Welcome();
  String selectedDropDownValue = '';
  late String startDate = dateFormat(DateTime.now());
  late String endDate = dateFormat(DateTime.now());
  List<String> tripDropDownVal = ['All', 'Option 2', 'Option 3'];

  void selectValue(String? value){
    selectedDropDownValue = value ?? '';
    notifyListeners();
  }

  Future<void> selectDate(BuildContext context) async {
  DateTimeRange? selectedDate = await showDateRangePicker(
        context: context,
        firstDate: DateTime(2025),
        lastDate: DateTime(2026)
    );

    if(selectedDate != null){
      startDate = dateFormat(selectedDate.start);
      endDate = dateFormat(selectedDate.end);
      notifyListeners();
    }

    notifyListeners();
  }

  String dateFormat(DateTime datTime){
    DateFormat dateFormat = DateFormat('dd MMM, yyyy');
    return dateFormat.format(datTime);
  }

  Future<void> loadJson() async{
    final String response = await rootBundle.loadString('assets/jsons/json_trip.json');
    final data = welcomeFromJson(response);
    trips = data;
    notifyListeners();
  }

  String dateFormatter(String timestamp){
    DateTime date = DateTime.fromMillisecondsSinceEpoch(int.parse(timestamp) * 1000);
    String formattedDate = DateFormat('d MMMM, yyyy').format(date);
    return formattedDate;
  }
}