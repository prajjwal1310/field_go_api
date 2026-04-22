import 'package:flutter/material.dart';
import 'package:field_go_api/ui/utils/app_constants.dart';
import 'package:field_go_api/ui/utils/theme/app_color.dart';
import 'package:field_go_api/ui/utils/widgets/common_svg.dart';
import 'package:field_go_api/ui/utils/widgets/common_text.dart';

class CommonCoreTeam extends StatelessWidget {
  const CommonCoreTeam({super.key});

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    return Container(
      width: screenSize.width * 0.45,
      height: screenSize.width * 0.45,
      decoration: BoxDecoration(
        color: AppColor.clrWhite,
        borderRadius: BorderRadius.circular(20)
      ),
      
      child: Padding(
        padding: const EdgeInsets.only(left: 15.0, top: 15, bottom: 15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            CommonText(text: AppConstants.strCoreTeam, fontSize: 18, fontWeight: FontWeight.w500,),
            Row(
              children: [
                CommonText(text: '32', fontSize: 24, fontWeight: FontWeight.w500,),
                SizedBox(width: 8,),
                CommonText(text: 'members', fontSize: 15, fontWeight: FontWeight.w500, color: Colors.grey,),
              ],
            ),

            Image.asset(AppConstants.icMultipleProfile)
          ],
        ),
      ),
    );
  }
}
