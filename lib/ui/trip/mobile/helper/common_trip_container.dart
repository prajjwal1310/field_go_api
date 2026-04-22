import 'package:flutter/material.dart';
import 'package:field_go_api/ui/utils/theme/app_color.dart';
import 'package:field_go_api/ui/utils/widgets/common_text.dart';

class CommonTripContainer extends StatefulWidget {
  const CommonTripContainer({super.key});

  @override
  State<CommonTripContainer> createState() => _CommonTripContainerState();
}

class _CommonTripContainerState extends State<CommonTripContainer> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: AppColor.clrF8F8F8,
        borderRadius: BorderRadius.circular(10)
      ),
      child: Row(
        mainAxisAlignment: .spaceBetween,
        children: [
          CommonText(text: 'Trip Name', fontSize: 13, color: AppColor.clrBFC1C4,),
          Container(
            padding: EdgeInsets.only(left: 8, top: 5, bottom: 5, right: 8),
            decoration: BoxDecoration(
              color: AppColor.clrWhite,
              borderRadius: BorderRadius.circular(20)
            ),
            child: CommonText(text: 'new trip demo', fontSize: 12,),
          )
        ],
      ),
    );
  }
}
