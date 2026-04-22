import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:field_go_api/framework/controller/auth/auth_controller.dart';
import 'package:field_go_api/framework/controller/dashboard/dashboard_controller.dart';
import 'package:field_go_api/framework/controller/field_agent/field_agent_controller.dart';
import 'package:field_go_api/framework/controller/mall/mall_controller.dart';
import 'package:field_go_api/framework/controller/master/master_controller.dart';
import 'package:field_go_api/ui/auth/auth_screen.dart';
import 'package:field_go_api/ui/get_started/get_started.dart';
import 'package:field_go_api/ui/home/home_screen.dart';
import 'package:field_go_api/ui/utils/app_constants.dart';
import 'package:field_go_api/ui/utils/widgets/common_svg.dart';

class SplashWeb extends ConsumerStatefulWidget {
  const SplashWeb({super.key});

  @override
  ConsumerState<SplashWeb> createState() => _SplashWebState();
}

class _SplashWebState extends ConsumerState<SplashWeb> {
  
  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((timeStamp) {
      ref.read(dashboardProviderController).loadHomeJsonData();
      ref.read(fieldAgentProviderController).loadAgentJsonData();
      ref.read(mallProviderController).loadMallJsonData();
      ref.read(masterProviderController).loadMasterJsonData();
    },);

    if(ref.read(authController).isUserLoggedIn){
      Future.delayed(Duration(seconds: 2), (){
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => HomeScreen()));

      });
    }else{
      Future.delayed(Duration(seconds: 3), (){
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => AuthScreen()));
      });}


  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CommonSvg(AppConstants.strSplashIcon)
          ],
        ),
      ),
    );
  }
}