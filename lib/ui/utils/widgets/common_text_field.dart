import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:field_go_api/framework/controller/auth/auth_controller.dart';
import 'package:field_go_api/ui/utils/app_constants.dart';
import 'package:field_go_api/ui/utils/theme/app_color.dart';

class CommonTextField extends ConsumerWidget {
  final TextEditingController? controller;
  final double? width;
  final String? hintText;
  final bool isEmail;
  final bool isLastForm;
  final bool disableLabel;
  final bool filled;
  final bool validate;
  final void Function(String)? submitFunction;

  const CommonTextField({
    super.key,
    this.controller,
    this.width,
    this.hintText,
    this.submitFunction,
    this.isEmail = true,
    this.isLastForm = false, this.disableLabel = false, this.filled = false, this.validate = true
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final auController = ref.watch(authController);
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 10,
      children: [
        Visibility(
          visible: !disableLabel,
          child: Text(
            isEmail ? "Email Address" : "Password",
            style: TextStyle(color: AppColor.clrBFC1C4),
          ),
        ),
        SizedBox(
          width: width ?? double.infinity,
          child: TextFormField(

            onTapOutside: (event){
              FocusManager.instance.primaryFocus?.unfocus();
            },
            controller: controller,
            obscureText: !isEmail
                ? ref.watch(authController).hidePassword
                : false,
            obscuringCharacter: "*",
            textInputAction: isLastForm
                ? TextInputAction.done
                : TextInputAction.next,
            
            onChanged: isLastForm? (_){
              auController.validateForm();
            } : null,
            onFieldSubmitted: isLastForm ? submitFunction : null,
            keyboardType: isEmail ? TextInputType.emailAddress : null,
            validator: validate ? isEmail ? auController.validateEmail : auController.passwordValidator : null,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            decoration: InputDecoration(
             filled: filled ,
              fillColor: AppColor.clrWhite,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide(width: 1, color: AppColor.clrBFC1C4),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide(color: AppColor.clrBFC1C4),
              ),

              suffixIcon: Visibility(
                visible: !isEmail,
                child: IconButton(
                  onPressed: () {
                    ref.read(authController).showPassword();
                  },
                  icon: ref.watch(authController).hidePassword
                      ? Icon(Icons.remove_red_eye)
                      : Icon(Icons.panorama_fish_eye),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
