import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:field_go_api/framework/controller/auth/auth_controller.dart';
import 'package:field_go_api/ui/utils/theme/app_color.dart';

class CommonButton extends ConsumerWidget {
  final String text;
  final Color textColor;
  final double? width;
  final VoidCallback function;
  final double? borderRadius;
  final double? fontSize;
  final FontWeight? fontWeight;
  final Color? buttonColor;
  final bool containsValidation;
  final double? height;
  final double? borderWidth;

  const CommonButton({
    super.key,
    required this.text,
    this.textColor = AppColor.clrWhite,
    required this.function,
    this.width,
    this.borderRadius,
    this.fontSize,
    this.fontWeight,
    this.buttonColor,
    this.containsValidation = false, this.height, this.borderWidth,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller = ref.watch(authController);
    return GestureDetector(

      onTap: containsValidation ? controller.isEmailPassValidated? function : null : function,
      child: Container(
        width: width ?? double.infinity,
        height: height ?? 50,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(borderRadius ?? 20),
            border:borderWidth == null ? null : Border.all(color: AppColor.clrBlack, width: borderWidth ?? 0),
            color: buttonColor
        ),
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              fontSize: fontSize ?? 14,
              fontWeight: fontWeight ?? FontWeight.w500,
              color: textColor,
            ),
          ),
        ),
      ),
    );
  }
}