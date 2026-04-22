import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:field_go_api/framework/controller/expense/expense_controller.dart';
import 'package:field_go_api/ui/base/base_mobile/base_mobile.dart';
import 'package:field_go_api/ui/expense/mobile/expense_detail_mobile.dart';
import 'package:field_go_api/ui/expense/mobile/helper/common_expense_container.dart';

class ExpenseMobile extends ConsumerStatefulWidget {
  const ExpenseMobile({super.key});

  @override
  ConsumerState<ExpenseMobile> createState() => _ExpenseMobileState();
}

class _ExpenseMobileState extends ConsumerState<ExpenseMobile> {
  @override
  Widget build(BuildContext context) {
    final expenseController = ref.watch(expenseControllerProvider);
    return BaseMobile(
      showNotificationIcon: true,
      showProfileIcon: true,
      showTitle: true,
      body: SingleChildScrollView(
        child: Column(
          children: [
            ListView.builder(
              itemCount: expenseController.expense.expense?.length,
              shrinkWrap: true,
              itemBuilder: (context, index) => Padding(
                padding: const EdgeInsets.all(8.0),
                child: CommonExpenseContainer(
                  showExpenseDate: true,
                  showExpenseStatus: true,
                  showTotalAmount: true,
                  showTrip: true,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ExpenseDetailMobile(index: index,),
                      ),
                    );
                  }, index: index,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
