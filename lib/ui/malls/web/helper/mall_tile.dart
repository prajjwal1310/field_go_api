import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:field_go_api/framework/controller/mall/mall_controller.dart';
import 'package:field_go_api/ui/utils/app_constants.dart';
import 'package:field_go_api/ui/utils/theme/app_color.dart';
import 'package:field_go_api/ui/utils/widgets/common_text.dart';

class MallTile extends ConsumerWidget {
  final int index;

  const MallTile({super.key, required this.index});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mallController = ref.watch(mallProviderController);

    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(20), color: Color(0xffF8F8F8)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 12, right: 12, top: 15),
            child: Row(
              children: [
                Image.asset(AppConstants.strProfileIcon),
                SizedBox(width: 5),
                CommonText(text: mallController.mall[index].name ?? ""),
                Spacer(),
                Visibility(visible: mallController.mallSwitch[index], child: Icon(Icons.edit, size: 20)),
                Transform.scale(
                  scale: 0.7,
                  child: CupertinoSwitch(
                    activeTrackColor: AppColor.clrE4EAFE,
                    inactiveThumbColor: Colors.grey,
                    inactiveTrackColor: AppColor.clrD6D6D6,
                    thumbColor: AppColor.clr8097F0,
                    value: mallController.mallSwitch[index],
                    onChanged: (val) {
                      mallController.toggleValues(val, index);
                      if (val) {
                        mallController.increaseActiveCount();
                        mallController.decreaseDeactiveCount();
                      } else {
                        mallController.decreaseActiveCount();
                        mallController.increaseDeactiveCount();
                      }
                    },
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 7),
          Padding(
            padding: const EdgeInsets.only(left: 12, right: 12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CommonText(
                  text: AppConstants.strAddress,
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                ),
                Expanded(
                  child: CommonText(
                    text: mallController.mall[index].address ?? "N/A",
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
          Spacer(),
          Container(
            padding: const EdgeInsets.only(left: 20),
            color: AppColor.clrBFC1C4,
            child: Row(
              spacing: 10,
              children: [
                Icon(Icons.location_on_outlined, size: 16),
                CommonText(text: AppConstants.strClickToOpenMap, fontSize: 14, fontWeight: FontWeight.w400),
              ],
            ),
          ),
        ],
      ),
    );
  }
}