import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:field_go_api/framework/controller/master/master_controller.dart';
import 'package:field_go_api/ui/utils/theme/app_color.dart';
import 'package:field_go_api/ui/utils/widgets/common_text.dart';

class CommonExpenseItem extends ConsumerWidget {
  final List<Widget> children;
  final int index;
  const CommonExpenseItem({super.key, required this.index, required this.children});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      padding: const EdgeInsets.only(right: 10),
      margin: const EdgeInsets.only(top: 10),
      decoration: BoxDecoration(color: AppColor.clrBFC1C4, borderRadius: BorderRadius.circular(10)),
      child: Row(
        spacing: 25,
        children: children,
      ),
    );
  }
}
