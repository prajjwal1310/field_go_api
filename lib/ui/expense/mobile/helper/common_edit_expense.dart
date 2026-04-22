import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:field_go_api/framework/controller/expense/expense_controller.dart';
import 'package:field_go_api/ui/utils/widgets/common_dropdown.dart';

import '../../../utils/theme/app_color.dart';
import '../../../utils/widgets/common_text_field.dart';

class CommonEditExpense extends ConsumerStatefulWidget {
  final int index;

  const CommonEditExpense({super.key, required this.index});

  @override
  ConsumerState<CommonEditExpense> createState() => _CommonEditExpenseState();
}

class _CommonEditExpenseState extends ConsumerState<CommonEditExpense> {
  @override
  Widget build(BuildContext context) {
    final expenseController = ref.watch(expenseControllerProvider);
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.grey.shade100,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: .end,
              children: [
                Visibility(
                  visible: expenseController.expenseCount[widget.index] > 1,
                  child: InkWell(
                    // borderRadius: BorderRadius.circular(50),
                    onTap: () {
                        expenseController.removeExpense(widget.index);
                      },
                    child: Ink(
                      child: Container(
                        padding: EdgeInsets.all(5),
                        width: 40,
                        height: 40,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: AppColor.clrF8F8F8,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(Icons.close, size: 20),
                      ),
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(height: 10),
            CommonDropdown(
              initialSelection: expenseController.expenseDropDownVal.first,
              dropdownList: expenseController.expenseDropDownVal,
              onSelected: expenseController.selectValue,
            ),
            CommonTextField(disableLabel: true, filled: true, validate: false),
            SizedBox(height: 11),
            Container(
              width: double.infinity,
              height: 120,
              decoration: BoxDecoration(
                color: AppColor.clrWhite,
                borderRadius: BorderRadius.circular(15),
                border: Border.all(width: 0.7),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
