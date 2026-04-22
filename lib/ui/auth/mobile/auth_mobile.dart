import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:field_go_api/framework/controller/auth/auth_controller.dart';
import 'package:field_go_api/ui/home/home_screen.dart';
import 'package:field_go_api/ui/utils/app_constants.dart';
import 'package:field_go_api/ui/utils/theme/app_color.dart';
import 'package:field_go_api/ui/utils/widgets/common_button.dart';
import 'package:field_go_api/ui/utils/widgets/common_text.dart';
import 'package:field_go_api/ui/utils/widgets/common_text_field.dart';

class AuthMobile extends ConsumerStatefulWidget {
  const AuthMobile({super.key});

  @override
  ConsumerState<AuthMobile> createState() => _AuthMobileState();
}

class _AuthMobileState extends ConsumerState<AuthMobile> {


  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((timeStamp) {
    },);
  }

  @override
  void dispose() {
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    final controller = ref.watch(authController);
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Form(
          key: controller.formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(flex: 1, child: SizedBox(height: 100)),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CommonText(
                    text: AppConstants.strLogin,
                    fontWeight: FontWeight.bold,
                    fontSize: 26,
                  ),
                  CommonText(
                    text: AppConstants.strLoginSubTitle,
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                  ),
                ],
              ),
              // SizedBox(height: 10,),
              CommonTextField(
                controller: ref.watch(authController).controllerEmail,
              ),
              // Flexible(child: SizedBox(height: 15,)),
              CommonTextField(
                isEmail: false,
                isLastForm: true,
                controller: ref.watch(authController).controllerPassword,
                submitFunction: (val) {
                  if (controller.formKey.currentState!.validate()) {
                    controller.loginUser();
                    controller.clearFields();

                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => HomeScreen()),
                    );
                  }
                },
              ),
              Expanded(child: SizedBox(height: 150)),
              SizedBox(height: 20),
            ],
          ),
        ),
      ),

      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(15.0),
        child: CommonButton(
          textColor: controller.isEmailPassValidated
              ? AppColor.clrWhite
              : AppColor.clrBlack,
          buttonColor: controller.isEmailPassValidated
              ? AppColor.clr8097F0
              : Colors.grey.shade300,
          borderRadius: 14,
          text: AppConstants.strLogin,
          containsValidation: true,
          function: () {
            if (controller.formKey.currentState!.validate()) {
              controller.loginUser();
              controller.clearFields();
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => HomeScreen()),
              );
            }
          },
        ),
      ),
    );
  }
}
