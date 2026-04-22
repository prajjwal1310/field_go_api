import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:field_go_api/framework/controller/auth/auth_controller.dart';
import 'package:field_go_api/framework/controller/expense/expense_controller.dart';
import 'package:field_go_api/framework/controller/trip/trip_controller.dart';
import 'package:field_go_api/ui/get_started/get_started.dart';
import 'package:field_go_api/ui/base/base_mobile/base_mobile.dart';
import 'package:field_go_api/ui/home/home_screen.dart';
import 'package:field_go_api/ui/utils/app_constants.dart';
import 'package:field_go_api/ui/utils/widgets/common_svg.dart';

class SplashMobile extends ConsumerStatefulWidget {
  const SplashMobile({super.key});

  @override
  ConsumerState<SplashMobile> createState() => _SplashMobileState();
}

class _SplashMobileState extends ConsumerState<SplashMobile> {

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    SchedulerBinding.instance.addPostFrameCallback((timeStamp) {
      ref.read(tripControllerProvider).loadJson();
      ref.read(expenseControllerProvider).loadData();

      if(ref.read(authController).isUserLoggedIn){
        Future.delayed(Duration(seconds: 2), (){
          Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => HomeScreen()));

        });
      }else{
        Future.delayed(Duration(seconds: 3), (){
          Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => GetStarted()));
        });}
    },);




  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Flexible(child: SizedBox(height: 150,)),
          CommonSvg(AppConstants.strSplashIcon),
          Padding(
            padding: const EdgeInsets.only(left: 40.0),
            child: CommonSvg(AppConstants.strSplashBottom),
          )
        ],
      ),
    );
  }
}