import 'package:field_go_api/ui/home/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:field_go_api/ui/utils/app_constants.dart';
import 'package:field_go_api/ui/utils/theme/app_color.dart';
import 'package:field_go_api/ui/utils/widgets/common_svg.dart';
import 'package:field_go_api/framework/controller/auth/auth_controller.dart';
import 'package:field_go_api/ui/utils/widgets/common_button.dart';
import 'package:field_go_api/ui/utils/widgets/common_text.dart';
import 'package:field_go_api/ui/utils/widgets/common_text_field.dart';

class AuthWeb extends ConsumerStatefulWidget {
  const AuthWeb({super.key});

  @override
  ConsumerState<AuthWeb> createState() => _AuthWebState();
}

class _AuthWebState extends ConsumerState<AuthWeb> {
  @override
  Widget build(BuildContext context) {
    final controller = ref.watch(authController);
    final screenSize = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: AppColor.clrf5f5f5,
      body: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(
                  child: Row(
                    children: [
                      SizedBox(width: 20),
                      CommonSvg(
                        AppConstants.strSplashIcon,
                        width: 147,
                        height: 58,
                      ),
                      SizedBox(width: screenSize.width * 0.1),
                      CommonSvg(
                        AppConstants.strHangingBulb,
                        width: 171,
                        height: 250,
                      ),
                    ],
                  ),
                ),
                Flexible(
                  child: CommonSvg(
                    AppConstants.svgComputerWeb,
                    width: 800,
                    height: 350,
                  ),
                ),
              ],
            ),
          ),

          Flexible(
            child: Padding(
              padding: const EdgeInsets.only(top: 30.0, bottom: 30, right: 20),
              child: Container(
                width: 500,
                height: 689,
                decoration: BoxDecoration(
                  color: AppColor.clrWhite,
                  borderRadius: BorderRadius.circular(20),
                ),

                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 50.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Flexible(child: SizedBox(height: 40)),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CommonText(
                            text: AppConstants.strLogin,
                            fontWeight: FontWeight.bold,
                            fontSize: 28,
                          ),
                          CommonText(
                            text: AppConstants.strLoginSubTitle,
                            fontSize: 15,
                            fontWeight: FontWeight.w400,
                          ),
                        ],
                      ),
                      Flexible(child: SizedBox(height: 20)),
                      CommonTextField(
                        controller: ref.watch(authController).controllerEmail,
                      ),
                      CommonTextField(
                        isEmail: false,
                        controller: ref
                            .watch(authController)
                            .controllerPassword,
                      ),
                      Expanded(child: SizedBox(height: 200)),
                      CommonButton(
                        borderRadius: 14,
                        buttonColor: AppColor.clr8097F0,
                        text: AppConstants.strLogin,
                        function: () async {
                          if (await controller.loginApi()) {

                            Navigator.pushAndRemoveUntil(
                              context,
                              MaterialPageRoute(
                                builder: (context) => HomeScreen(),
                              ),
                              (route) => false,
                            );
                          } else {
                            showDialog(
                              context: context,
                              builder: (context) => AlertDialog(
                                title: CommonText(
                                  text: AppConstants.strInvalidCred,
                                ),
                              ),
                            );
                          }
                        },
                      ),
                      SizedBox(height: 10),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
