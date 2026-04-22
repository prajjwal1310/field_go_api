import 'package:flutter/material.dart';
import 'package:field_go_api/ui/base/base_web/base_web.dart';
import 'package:field_go_api/ui/field_agent/web/helper/agent_grid.dart';
import 'package:field_go_api/ui/utils/app_constants.dart';
import 'package:field_go_api/ui/utils/widgets/common_title_row.dart';

class FieldAgentWeb extends StatefulWidget {
  const FieldAgentWeb({super.key});

  @override
  State<FieldAgentWeb> createState() => _FieldAgentWebState();
}

class _FieldAgentWebState extends State<FieldAgentWeb> {
  @override
  Widget build(BuildContext context) {
    return BaseWeb(
      horizontalPadding: 15,
      verticalPadding: 10,
      body: Column(
        spacing: 10,
        children: [
          CommonTitleRow(title: AppConstants.strFieldAgent),
          AgentGrid(),
        ],
      ),
    );
  }
}