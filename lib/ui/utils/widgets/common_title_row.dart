import 'package:flutter/material.dart';
import 'package:field_go_api/ui/utils/app_constants.dart';
import 'package:field_go_api/ui/utils/theme/app_color.dart';
import 'package:field_go_api/ui/utils/widgets/common_text.dart';

class CommonTitleRow extends StatelessWidget {
  final String title;

  const CommonTitleRow({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CommonText(text: title, fontSize: 18),
        Spacer(),
        Container(
          width: 300,
          height: 42,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            border: Border.all(width: 1, color: Colors.grey),
          ),
          child: TextField(
            decoration: InputDecoration(
              prefixIcon: Icon(Icons.search_rounded, size: 18, color: Colors.grey.shade600),
              hintText: AppConstants.strSearchHere,
              border: InputBorder.none,
            ),
          ),
        ),
        SizedBox(width: 10),
        Container(
          padding: const EdgeInsets.only(top: 3, bottom: 3, left: 3, right: 10),
          decoration: BoxDecoration(color: AppColor.clrACC7FF, borderRadius: BorderRadius.circular(30)),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              CircleAvatar(
                backgroundColor: AppColor.clr8097F0,
                child: Icon(Icons.add, color: AppColor.clrWhite, size: 18),
              ),
              SizedBox(width: 5),
              CommonText(text: AppConstants.strAdd, fontWeight: FontWeight.w600),
            ],
          ),
        ),
      ],
    );
  }
}