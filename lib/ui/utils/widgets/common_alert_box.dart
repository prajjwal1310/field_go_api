import 'package:flutter/material.dart';
import 'package:field_go_api/ui/utils/theme/app_color.dart';
import 'package:field_go_api/ui/utils/widgets/common_button.dart';
import 'package:field_go_api/ui/utils/widgets/common_text.dart';

class CommonAlertBox extends StatelessWidget {
  final String title;
  final String subtitle;
  final String btn1;
  final String btn2;
  final VoidCallback function;

  const CommonAlertBox({
    super.key,
    required this.title,
    required this.subtitle,
    required this.btn1,
    required this.btn2,
    required this.function
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: AppColor.clrWhite,
      actionsPadding: EdgeInsets.only(left: 45, right: 45, bottom: 20),
      insetPadding: EdgeInsets.symmetric(horizontal: 5),

      alignment: Alignment.center,
      icon: Container(
        width: 50,
        height: 50,
        alignment: Alignment.center,
        decoration: BoxDecoration(color: AppColor.clrF8F8F8, shape: BoxShape.circle),
        child: Icon(Icons.warning_amber),
      ),
      title: CommonText(text: title, isCenter: true, fontSize: 20),
      content: SizedBox(
        width: 300,
        child: CommonText(
          text: subtitle,
          fontSize: 14,
          color: AppColor.clr464850,
          isCenter: true,
        ),
      ),
      actions: [
        CommonButton(
          text: btn1,
          width: 100,
          function: function,
          buttonColor: AppColor.clrBlack,
          borderRadius: 40,
          height: 40,
        ),
        CommonButton(
          text: btn2,
          width: 100,
          function: () {
            Navigator.pop(context);
          },
          textColor: AppColor.clrBlack,
          buttonColor: AppColor.clrF8F8F8,
          borderRadius: 40,
          height: 40,
        ),
      ],
      actionsAlignment: .center,
    );
  }
}