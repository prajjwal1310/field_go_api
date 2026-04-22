import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:field_go_api/framework/controller/expense/expense_controller.dart';
import 'package:field_go_api/framework/controller/trip/trip_controller.dart';

import '../theme/app_color.dart';

class CommonDropdown extends ConsumerStatefulWidget {

  final String initialSelection;
  final ValueChanged<String?>? onSelected;
  final List<String> dropdownList;
  const CommonDropdown({super.key, required this.initialSelection, this.onSelected, required this.dropdownList,});

  @override
  ConsumerState<CommonDropdown> createState() => _CommonDropdownState();
}

class _CommonDropdownState extends ConsumerState<CommonDropdown> {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          color: AppColor.clrWhite,
          borderRadius: BorderRadius.circular(15)
      ),
      child: DropdownMenu(
        inputDecorationTheme: InputDecorationTheme(
            border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15)
            )
        ),
        initialSelection: widget.initialSelection,
        menuStyle: MenuStyle(
          backgroundColor: WidgetStatePropertyAll(AppColor.clrWhite),
        ),
        width: MediaQuery.of(context).size.width * 0.93,
        selectedTrailingIcon: Icon(Icons.keyboard_arrow_down_outlined),
        trailingIcon: Icon(Icons.keyboard_arrow_down_outlined),
        onSelected: widget.onSelected,
        dropdownMenuEntries: widget.dropdownList.map((element) {
          return DropdownMenuEntry(
            value: element,
            label: element,
          );
        }).toList(),
      ),
    );
  }
}
