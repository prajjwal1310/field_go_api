import 'package:flutter/material.dart';
import 'package:field_go_api/ui/auth/auth_screen.dart';
import 'package:field_go_api/ui/home/home_screen.dart';
import 'package:field_go_api/ui/utils/app_constants.dart';
import 'package:field_go_api/ui/utils/theme/app_color.dart';
import 'package:field_go_api/ui/utils/widgets/common_button.dart';
import 'package:field_go_api/ui/utils/widgets/common_svg.dart';
import 'package:field_go_api/ui/utils/widgets/common_text.dart';

class GetStartedMobile extends StatefulWidget {
  const GetStartedMobile({super.key});

  @override
  State<GetStartedMobile> createState() => _GetStartedMobileState();
}

class _GetStartedMobileState extends State<GetStartedMobile> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Flexible(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 70.0),
                    child: CommonSvg(
                      AppConstants.strSplashIcon,
                      width: 106,
                      height: 41,
                    ),
                  ),
                  Flexible(
                    child: CommonSvg(
                      AppConstants.strHangingBulb,
                      width: 123.66,
                      height: 256,
                    ),
                  ),
                ],
              ),
            ),
          ),

          Flexible(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [Flexible(child: CommonSvg(AppConstants.strComputer))],
            ),
          ),

          Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10.0),
                child: CommonText(
                  text: AppConstants.strTagLine,
                  fontSize: 34,
                  fontWeight: FontWeight.w600,
                ),
              ),

              Padding(
                padding: EdgeInsetsGeometry.symmetric(horizontal: 10),
                child: Row(
                  children: [
                    CommonText(
                      text: AppConstants.strCraftByLove,
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                    ),
                    Icon(Icons.favorite_outlined, color: AppColor.clrFD658A),
                    CommonText(
                      text: 'in ${AppConstants.strOrganization}',
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                    ),
                  ],
                ),
              ),
            ],
          ),

          SizedBox(height: 5,),
          Padding(
            padding: EdgeInsetsGeometry.only(left: 10, right: 10, bottom: 20),
            child: CommonButton(
              buttonColor: AppColor.clr8097F0,
              text: AppConstants.strGetStarted,
              function: () {
                Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => AuthScreen()));
              },
              borderRadius: 14,
            ),
          ),
        ],
      ),
    );
  }
}
