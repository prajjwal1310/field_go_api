import 'package:flutter/material.dart';
import 'package:field_go_api/ui/utils/app_constants.dart';
import 'package:field_go_api/ui/utils/widgets/common_text.dart';

class RowTile extends StatelessWidget {
  final String firstCol;
  final String secondCol;
  final bool showThirdCol;

  const RowTile({
    super.key,
    required this.firstCol,
    required this.secondCol,
    required this.showThirdCol
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 25,
      children: [
        SizedBox(width: 100, child: CommonText(text: AppConstants.strStatus)),
        SizedBox(width: 230, child: CommonText(text: firstCol)),
        Visibility(
          visible: showThirdCol,
          child: SizedBox(width: 230, child: CommonText(text: secondCol)),
        ),
        Spacer(),
        CommonText(text: AppConstants.strEdit),
      ],
    );
  }
}