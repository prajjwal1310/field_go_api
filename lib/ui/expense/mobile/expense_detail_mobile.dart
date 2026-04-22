import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:field_go_api/framework/controller/expense/expense_controller.dart';
import 'package:field_go_api/ui/expense/mobile/helper/common_edit_expense.dart';
import 'package:field_go_api/ui/utils/app_constants.dart';
import 'package:field_go_api/ui/utils/theme/app_color.dart';
import 'package:field_go_api/ui/utils/widgets/common_appbar.dart';
import 'package:field_go_api/ui/utils/widgets/common_button.dart';
import 'package:field_go_api/ui/utils/widgets/common_text.dart';
import 'package:field_go_api/ui/utils/widgets/common_text_field.dart';

import 'helper/common_expense_container.dart';

class ExpenseDetailMobile extends ConsumerStatefulWidget {
  final int index;
  const ExpenseDetailMobile({super.key, required this.index});

  @override
  ConsumerState<ExpenseDetailMobile> createState() =>
      _ExpenseDetailMobileState();
}

class _ExpenseDetailMobileState extends ConsumerState<ExpenseDetailMobile> {
  @override
  Widget build(BuildContext context) {
    final expenseController = ref.watch(expenseControllerProvider);
    bool status = expenseController.expense.expense?[widget.index].status != 'Pending';
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size(double.infinity, 80),
        child: CommonAppbar(
          toolbarHeight: 60,
          showBackIcon: true,
          showBottom: false,
          bottomHeight: 20,
        ),
      ),
      backgroundColor: AppColor.clrWhite,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 10,),
            Container(
              padding: EdgeInsets.only(left: 15, bottom: 5),
              decoration: BoxDecoration(color: AppColor.clrWhite),
              child: Row(
                children: [
                  CommonText(
                    text: AppConstants.strTrip,
                    fontWeight: FontWeight.w600,
                    fontSize: 20,
                  ),
                  SizedBox(width: 10),
                  Icon(Icons.arrow_forward_ios, size: 20),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: CommonExpenseContainer(
                index: widget.index,
                color: Colors.grey.shade200,
                showTrip: true,
                showExpenseStatus: true,
                showExpenseDate: true,
                onTap: () {

                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 15.0, bottom: 14),
              child: CommonText(text: 'Edit Expense', fontSize: 20),
            ),


            Visibility(
              visible: !status,
              child: ListView.builder(
                physics: NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                  itemCount: expenseController.expenseCount[widget.index],
                  itemBuilder: (context,index) => CommonEditExpense(index: widget.index,)
              ),
            ),



            SizedBox(height: 40,),
          ],
        ),
      ),
      bottomNavigationBar: BottomAppBar(
        notchMargin: 0,
        height: !status ? 190 : 90,
        color: AppColor.clrWhite,
        child: Column(
          children: [
            Visibility(
              visible: !status,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  InkWell(
                    splashColor: AppColor.clrPrimary,
                    borderRadius: BorderRadius.circular(50),
                    onTap: (){
                      expenseController.addExpense(widget.index);
                    },
                    child: Ink(
                      child: Container(
                        width: 60,
                        height: 60,
                        decoration: BoxDecoration(
                            color: Colors.grey.shade200,
                            shape: BoxShape.circle
                        ),
                        child: Icon(Icons.add, size: 30,),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            CommonExpenseContainer(index: widget.index, showTotalAmount: true, fontSize: 16, textColor: AppColor.clrBlack,),
            Visibility(
                visible: !status,
                child: CommonButton(text: 'Submit', function: (){} , buttonColor: AppColor.clr8097F0, borderRadius: 14,)),
          ],
        ),
      ),
    );
  }
}
