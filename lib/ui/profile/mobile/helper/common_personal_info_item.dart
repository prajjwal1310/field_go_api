import 'package:flutter/material.dart';
import 'package:field_go_api/ui/utils/widgets/common_text.dart';

class CommonPersonalInfoItem extends StatelessWidget {
  final String label;
  final String value;
  const CommonPersonalInfoItem({super.key, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 10,),
        CommonText(text: label, fontWeight: FontWeight.w600, fontSize: 16,),
        TextFormField(maxLines: 2,
          initialValue: value,
          style: TextStyle(color: Colors.grey),
          decoration: InputDecoration(
            border: InputBorder.none
          ),
        ),
        Divider()
      ],
    );
  }
}
