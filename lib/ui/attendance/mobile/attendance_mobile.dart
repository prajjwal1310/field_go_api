import 'package:flutter/material.dart';
import 'package:field_go_api/ui/utils/theme/app_color.dart';
import 'package:field_go_api/ui/utils/widgets/common_text.dart';

import '../../base/base_mobile/base_mobile.dart';

class AttendanceMobile extends StatefulWidget {
  const AttendanceMobile({super.key});

  @override
  State<AttendanceMobile> createState() => _AttendanceMobileState();
}

class _AttendanceMobileState extends State<AttendanceMobile> {
  @override
  Widget build(BuildContext context) {
    return BaseMobile(
      showTitle: true,
      showProfileIcon: true,
      body: Container(
        decoration: BoxDecoration(
          color: AppColor.clrWhite
        ),
        child: Center(
          child: CommonText(text: 'Coming soon'),
        ),
      ),
    );
  }
}
