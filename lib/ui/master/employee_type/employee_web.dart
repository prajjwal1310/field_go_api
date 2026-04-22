import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:field_go_api/framework/controller/master/master_controller.dart';
import 'package:field_go_api/ui/base/base_web/base_web.dart';
import 'package:field_go_api/ui/master/helper/common_expense_item.dart';
import 'package:field_go_api/ui/utils/app_constants.dart';
import 'package:field_go_api/ui/utils/widgets/common_text.dart';
import 'package:field_go_api/ui/utils/widgets/common_title_row.dart'
    show CommonTitleRow;

class EmployeeWeb extends ConsumerStatefulWidget {
  const EmployeeWeb({super.key});

  @override
  ConsumerState<EmployeeWeb> createState() => _EmployeeWebState();
}

class _EmployeeWebState extends ConsumerState<EmployeeWeb> {
  @override
  void initState() {
    super.initState();
    ref.read(masterProviderController).loadMasterJsonData();
  }

  @override
  Widget build(BuildContext context) {
    final masterController = ref.watch(masterProviderController);
    return BaseWeb(
      horizontalPadding: 15,
      verticalPadding: 15,
      body: Column(
        children: [
          CommonTitleRow(title: AppConstants.strExpenseCategory),
          SizedBox(height: 20),
          Row(
            spacing: 25,
            children: [
              SizedBox(width: 100, child: CommonText(text: "Status")),
              SizedBox(width: 230, child: CommonText(text: 'Employee type')),
              SizedBox(width: 230, child: CommonText(text: 'Can be Trip')),

              Spacer(),
              CommonText(text: "Edit"),
            ],
          ),
          SizedBox(height: 15),
          Expanded(
            child: ListView.builder(
              itemCount: masterController.expense.length,
              itemBuilder: (context, index) {
                return CommonExpenseItem(
                  index: index,
                  children: [
                    Container(
                      width: 100,
                      height: 50,
                      margin: const EdgeInsets.only(top: 10),
                      child: Transform.scale(
                        scale: 0.7,
                        child: CupertinoSwitch(
                          value:
                              masterController.employeeType[index].status ??
                              false,
                          onChanged: (val) {
                            masterController.toggleSwitchEmployeeType(index, val);
                          },
                        ),
                      ),
                    ),

                    Container(
                      width: 230,
                      height: 50,
                      margin: const EdgeInsets.only(top: 10),
                      child: CommonText(
                        text:
                            masterController.employeeType[index].employeeType ??
                            "",
                      ),
                    ),

                    Container(
                      width: 230,
                      height: 50,
                      margin: const EdgeInsets.only(top: 10),
                      child: CommonText(
                        text:
                            masterController.employeeType[index].canBeInTrip ??
                                false
                            ? "Yes"
                            : "No",
                      ),
                    ),

                    Spacer(),
                    Visibility(
                      visible:
                          masterController.employeeType[index].status ?? false,
                      child: Icon(Icons.edit),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
