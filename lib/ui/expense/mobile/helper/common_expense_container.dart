import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:field_go_api/framework/controller/expense/expense_controller.dart';
import 'package:field_go_api/framework/controller/trip/trip_controller.dart';
import 'package:field_go_api/ui/utils/theme/app_color.dart';
import 'package:field_go_api/ui/utils/widgets/common_text.dart';

class CommonExpenseContainer extends ConsumerStatefulWidget {
  final bool showExpenseDate;
  final bool showTrip;
  final bool showExpenseStatus;
  final bool showTotalAmount;
  final GestureTapCallback? onTap;
  final Color? color;
  final Color? textColor;
  final double? fontSize;
  final int index;
  const CommonExpenseContainer({super.key, this.onTap, this.showExpenseDate = false, this.showTrip = false, this.showExpenseStatus = false, this.showTotalAmount = false, this.color, this.textColor, this.fontSize, required this.index});

  @override
  ConsumerState<CommonExpenseContainer> createState() => _CommonExpenseContainerState();
}

class _CommonExpenseContainerState extends ConsumerState<CommonExpenseContainer> {
  @override
  Widget build(BuildContext context) {
    final expenseController = ref.watch(expenseControllerProvider);
    final tripsController = ref.watch(tripControllerProvider);
    return InkWell(
      onTap: widget.onTap,
      borderRadius: BorderRadius.circular(20),
      child: Ink(
        child: Container(
          padding: EdgeInsets.all(15),
          decoration: BoxDecoration(
            color: widget.color ?? AppColor.clrWhite,
            borderRadius: BorderRadius.circular(20),
          ),

          child: Column(
            children: [
              Visibility(
                visible: widget.showExpenseDate,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CommonText(
                      text: 'Expense Date',
                      fontSize: widget.fontSize ?? 14,
                      fontWeight: FontWeight.w500,
                      color: widget.textColor ?? AppColor.clrBFC1C4,
                    ),
                    CommonText(
                      text: tripsController.dateFormatter(expenseController.expense.expense?[widget.index].expenseDate ?? ''),
                      fontSize: widget.fontSize ?? 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ],
                ),
              ),

              Visibility(
                visible: widget.showTrip,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CommonText(
                      text: 'Trip:',
                      fontSize: widget.fontSize ?? 14,
                      fontWeight: FontWeight.w500,
                      color: widget.textColor ?? AppColor.clrBFC1C4,
                    ),
                    CommonText(
                      text: expenseController.expense.expense?[widget.index].tripName ?? '',
                      fontSize: widget.fontSize ?? 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ],
                ),
              ),

              Visibility(
                visible: widget.showTotalAmount,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CommonText(
                      text: 'Total Amount:',
                      fontSize: widget.fontSize ?? 14,
                      fontWeight: FontWeight.w500,
                      color: widget.textColor ?? AppColor.clrBFC1C4,
                    ),
                    CommonText(
                      text: '200.0',
                      fontSize: widget.fontSize ?? 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ],
                ),
              ),
              Visibility(
                visible: widget.showExpenseStatus,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CommonText(
                      text: 'Status:',
                      fontSize: widget.fontSize ?? 14,
                      fontWeight: FontWeight.w500,
                      color: widget.textColor ?? AppColor.clrBFC1C4,
                    ),
                    CommonText(
                      text: expenseController.expense.expense?[widget.index].status ?? '',
                      fontSize: widget.fontSize ?? 14,
                      fontWeight: FontWeight.bold,
                      color: expenseController.expense.expense?[widget.index].status != 'Pending'? AppColor.clr56E96E : AppColor.clrF6D06D,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
