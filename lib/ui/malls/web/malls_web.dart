import 'package:flutter/material.dart';
import 'package:field_go_api/ui/base/base_web/base_web.dart';
import 'package:field_go_api/ui/malls/web/helper/grid_style.dart';
import 'package:field_go_api/ui/utils/app_constants.dart';
import 'package:field_go_api/ui/utils/widgets/common_title_row.dart';

class MallsWeb extends StatelessWidget {
  const MallsWeb({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseWeb(
      horizontalPadding: 15,
      verticalPadding: 10,
      body: Column(
        spacing: 20,
        children: [
          CommonTitleRow(title: AppConstants.strMall),
          GridStyle(),
        ],
      ),
    );
  }
}