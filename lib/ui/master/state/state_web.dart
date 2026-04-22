import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:field_go_api/framework/controller/master/master_controller.dart';
import 'package:field_go_api/ui/base/base_web/base_web.dart';
import 'package:field_go_api/ui/master/helper/row_tile.dart';
import 'package:field_go_api/ui/utils/app_constants.dart';
import 'package:field_go_api/ui/utils/theme/app_color.dart';
import 'package:field_go_api/ui/utils/widgets/common_text.dart';
import 'package:field_go_api/ui/utils/widgets/common_title_row.dart';

class StateWeb extends ConsumerWidget {
  const StateWeb({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final masterController = ref.watch(masterProviderController);

    return BaseWeb(
      horizontalPadding: 15,
      verticalPadding: 15,
      body: Column(
        children: [
          CommonTitleRow(title: AppConstants.strMasterState),
          SizedBox(height: 20),
          RowTile(firstCol: AppConstants.strCountry, secondCol: AppConstants.strCity, showThirdCol: true),
          SizedBox(height: 15),
          Expanded(
            child: ListView.builder(
              itemCount: masterController.state.length,
              itemBuilder: (context, index) {
                return Container(
                  padding: const EdgeInsets.only(right: 10),
                  margin: const EdgeInsets.only(top: 10),
                  decoration: BoxDecoration(color: AppColor.clrf5f5f5, borderRadius: BorderRadius.circular(10)),
                  child: Row(
                    spacing: 25,
                    children: [
                      Container(
                        width: 100,
                        height: 50,
                        margin: const EdgeInsets.only(top: 10),
                        child: Transform.scale(
                          scale: 0.7,
                          child: CupertinoSwitch(
                            activeTrackColor: AppColor.clrE4EAFE,
                            inactiveThumbColor: Colors.grey,
                            inactiveTrackColor: AppColor.clrD6D6D6,
                            thumbColor: AppColor.clr8097F0,
                            value: masterController.country[masterController.state[index].countryId ?? 0].status ?? false
                                ? masterController.state[index].status ?? false
                                : false,
                            onChanged: (val) {
                              if (masterController.country[masterController.state[index].countryId ?? 0].status ??
                                  false) {
                                masterController.toggleStateSwitch(index, val);
                              }
                            },
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 230,
                        child: CommonText(
                          text: masterController.country[masterController.state[index].countryId ?? 0].countryName ?? "",
                        ),
                      ),
                      SizedBox(
                        width: 230,
                        child: CommonText(text: masterController.state[index].stateName ?? ""),
                      ),
                      Spacer(),
                      Visibility(visible: masterController.state[index].status ?? false, child: Icon(Icons.edit, size: 20)),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
