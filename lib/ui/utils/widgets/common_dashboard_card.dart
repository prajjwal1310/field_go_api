import 'package:flutter/material.dart';
import 'package:field_go_api/ui/utils/theme/app_color.dart';
import 'package:field_go_api/ui/utils/widgets/common_text.dart';

class CommonDashboardCard extends StatelessWidget {
  final String cardHeading;
  final String active;
  final String deactive;
  final String activeNumber;
  final String deactiveNumber;
  final String totalHeadingCount;
  final String subtitle;

  const CommonDashboardCard({
    super.key,
    required this.cardHeading,
    required this.active,
    required this.deactive,
    required this.activeNumber,
    required this.deactiveNumber,
    required this.totalHeadingCount,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(23), color: AppColor.clrWhite),
      child: Column(
        spacing: 10,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [CommonText(text: cardHeading, fontSize: 18, fontWeight: FontWeight.w600)],
          ),
          RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: totalHeadingCount,
                  style: TextStyle(fontWeight: FontWeight.w500, fontSize: 24),
                ),
                TextSpan(
                  text: "  $subtitle",
                  style: TextStyle(fontSize: 12, color: Colors.grey.shade500),
                ),
              ],
            ),
          ),
          Row(
            spacing: 30,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    spacing: 10,
                    children: [
                      Container(
                        width: 10,
                        height: 10,
                        decoration: BoxDecoration(borderRadius: BorderRadius.circular(5), color: AppColor.clr56E96E),
                      ),
                      CommonText(text: active, fontSize: 12, color: Colors.grey.shade500),
                    ],
                  ),
                  CommonText(text: activeNumber, fontWeight: FontWeight.bold, fontSize: 18),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    spacing: 10,
                    children: [
                      Container(
                        width: 10,
                        height: 10,
                        decoration: BoxDecoration(borderRadius: BorderRadius.circular(5), color: AppColor.clrF27373),
                      ),
                      CommonText(text: deactive, fontSize: 12, color: Colors.grey.shade500),
                    ],
                  ),
                  CommonText(text: deactiveNumber, fontWeight: FontWeight.bold, fontSize: 18),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}