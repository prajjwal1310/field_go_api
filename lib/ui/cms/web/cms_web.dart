import 'package:flutter/material.dart';
import 'package:field_go_api/ui/base/base_web/base_web.dart';

class CmsWeb extends StatelessWidget {
  const CmsWeb({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseWeb(body: Center(child: Text("Cms")));
  }
}