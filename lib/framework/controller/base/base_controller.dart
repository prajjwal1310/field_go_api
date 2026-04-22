import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:field_go_api/ui/attendance/attendance_screen.dart';
import 'package:field_go_api/ui/expense/expense_screen.dart';
import 'package:field_go_api/ui/home/home_screen.dart';
import 'package:field_go_api/ui/profile/profile_screen.dart';
import 'package:field_go_api/ui/trip/trip_screen.dart';

final baseControllerProvider = ChangeNotifierProvider<BaseController>((ref) => BaseController());

class BaseController extends ChangeNotifier {
  int selectedIndex = 0;
  bool shimmerEnable = false;

  final list = [HomeScreen(), ExpenseScreen(), TripScreen(), AttendanceScreen(), ProfileScreen()];

  void changePage(int index){
    showShimmerEffect();
    selectedIndex = index;
    notifyListeners();
  }

  Future<void> showShimmerEffect() async{
    shimmerEnable = true;
    notifyListeners();
    await Future.delayed(Duration(seconds: 2), (){
      shimmerEnable = false;
      notifyListeners();
    });
  }


}