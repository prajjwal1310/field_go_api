import 'package:flutter/material.dart';
import 'package:field_go_api/framework/controller/trip/trip_controller.dart';
import 'package:field_go_api/ui/utils/theme/app_color.dart';
import 'package:field_go_api/ui/utils/widgets/common_text.dart';

class CommonDateContainer extends StatelessWidget {
  final String date;
  const CommonDateContainer({super.key, required this.date});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .start,
      children: [
        CommonText(text: 'Start Date', color: Colors.black54, fontSize: 14,),
        SizedBox(height: 3,),
        Row(
          children: [
            Icon(Icons.calendar_month),
            CommonText(text: date, fontSize: 13),
          ],
        ),
      ],
    );
  }
}
