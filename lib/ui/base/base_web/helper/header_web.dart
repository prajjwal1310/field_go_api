import 'package:flutter/material.dart';
import 'package:field_go_api/ui/utils/theme/app_color.dart';
import 'package:field_go_api/ui/utils/widgets/common_text.dart';
import 'package:intl/intl.dart';

class HeaderWeb extends StatelessWidget {
  const HeaderWeb({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 70,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Row(
        spacing: 10,
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(40),
              border: Border.all(width: 1, color: AppColor.clr8097F0),
            ),
            child: Center(
              child: CommonText(text: DateTime.now().day.toString(), fontSize: 18, fontWeight: FontWeight.w700),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CommonText(text: DateFormat('EEEE').format(DateTime.now()).toString(), fontWeight: FontWeight.bold),
              CommonText(
                text: DateFormat('MMMM').format(DateTime.now()).toString(),
                color: AppColor.clr464850,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ],
          ),
          Spacer(),
          CircleAvatar(
            radius: 30,
            backgroundColor: AppColor.clr8097F0,
            child: CommonText(text: "K", color: AppColor.clrWhite, fontSize: 30),
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CommonText(text: "kody", fontSize: 16, fontWeight: FontWeight.w600),
              CommonText(text: "SUPER_ADMIN", color: AppColor.clr464850, fontSize: 12, fontWeight: FontWeight.w600),
            ],
          ),
        ],
      ),
    );
  }
}