import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:field_go_api/framework/controller/base_web/base_web_controller.dart';
import 'package:field_go_api/ui/auth/web/auth_web.dart';
import 'package:field_go_api/ui/utils/app_constants.dart';
import 'package:field_go_api/ui/utils/theme/app_color.dart';
import 'package:field_go_api/ui/utils/widgets/common_alert_box.dart';
import 'package:field_go_api/ui/utils/widgets/common_inkwell.dart';
import 'package:field_go_api/ui/utils/widgets/common_text.dart';

class DrawerWeb extends ConsumerWidget {
  const DrawerWeb({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final baseController = ref.watch(baseWebProviderController);

    return Container(
      width: MediaQuery.widthOf(context) * 0.2,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: AppColor.clrWhite, borderRadius: BorderRadius.circular(20)),
      child: Column(
        children: [
          SvgPicture.asset(AppConstants.strSplashIcon, width: 150),
          Divider(),
          Expanded(
            child: ScrollConfiguration(
              behavior: ScrollConfiguration.of(context).copyWith(scrollbars: false),
              child: ListView.builder(
                itemCount: baseController.drawerList.length,
                itemBuilder: (context, index) {
                  return Column(
                    children: [
                      CommonInkWell(
                        onTap: () {
                          if (index == 1) {
                            baseController.toggleMasterList();
                          } else {
                            if (index != baseController.selectedIndex) {
                              baseController.setIndex(index);
                              baseController.showMasterList ? baseController.toggleMasterList() : null;
                              baseController.setMasterIndex(-1);
                              Navigator.pushReplacement(
                                context,
                                PageRouteBuilder(
                                  pageBuilder: (context, animation, secondaryAnimation) =>
                                      baseController.screens[index],
                                  transitionDuration: Duration.zero,
                                  reverseTransitionDuration: Duration.zero,
                                ),
                              );
                            }
                          }
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          margin: const EdgeInsets.only(top: 5),
                          height: 50,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            color: index == baseController.selectedIndex ? AppColor.clrBlack : AppColor.clrWhite,
                          ),
                          child: Row(
                            spacing: 10,
                            children: [
                              SvgPicture.asset(
                                baseController.svgList[index],
                                colorFilter: ColorFilter.mode(
                                  index == baseController.selectedIndex ? AppColor.clrWhite : AppColor.clrBlack,
                                  BlendMode.srcIn,
                                ),
                              ),
                              CommonText(
                                text: baseController.drawerList[index],
                                color: index == baseController.selectedIndex ? AppColor.clrWhite : AppColor.clrBlack,
                              ),
                              Spacer(),
                              ?index == 1
                                  ? baseController.showMasterList
                                        ? Icon(
                                            Icons.keyboard_arrow_up,
                                            color: index == baseController.selectedIndex
                                                ? AppColor.clrWhite
                                                : AppColor.clrBlack,
                                          )
                                        : Icon(
                                            Icons.keyboard_arrow_down_outlined,
                                            color: index == baseController.selectedIndex
                                                ? AppColor.clrWhite
                                                : AppColor.clrBlack,
                                          )
                                  : null,
                            ],
                          ),
                        ),
                      ),
                      ?index == 1
                          ? Visibility(
                              visible: baseController.showMasterList,
                              child: Padding(
                                padding: const EdgeInsets.only(left: 50),
                                child: ListView.builder(
                                  shrinkWrap: true,
                                  itemCount: baseController.masterList.length,
                                  itemBuilder: (context, idx) {
                                    return CommonInkWell(
                                      onTap: () {
                                        baseController.setIndex(index);
                                        Navigator.pushReplacement(
                                          context,
                                          PageRouteBuilder(
                                            pageBuilder: (context, animation, secondaryAnimation) =>
                                                baseController.screens[1][idx],
                                            transitionDuration: Duration.zero,
                                            reverseTransitionDuration: Duration.zero,
                                          ),
                                        );
                                        baseController.setMasterIndex(idx);
                                      },
                                      child: SizedBox(
                                        height: 40,
                                        child: Row(
                                          spacing: 10,
                                          children: [
                                            Container(
                                              width: 10,
                                              height: 10,
                                              decoration: BoxDecoration(
                                                borderRadius: BorderRadius.circular(5),
                                                color: baseController.masterIndex == idx
                                                    ? AppColor.clr8097F0
                                                    : Colors.grey.shade400,
                                              ),
                                            ),
                                            CommonText(
                                              text: baseController.masterList[idx],
                                              color: baseController.masterIndex == idx
                                                  ? AppColor.clr8097F0
                                                  : AppColor.clrBlack,
                                            ),
                                          ],
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ),
                            )
                          : null,
                    ],
                  );
                },
              ),
            ),
          ),
          Divider(),
          InkWell(
            onTap: () {
              showDialog(
                context: context,
                builder: (context) {
                  return CommonAlertBox(
                    title: AppConstants.strAreYouSure,
                    subtitle: AppConstants.strAreYouSureLogOut,
                    btn1: AppConstants.strYes,
                    btn2: AppConstants.strNo,
                    function: () {
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(builder: (context) => AuthWeb()),
                        (route) => false,
                      );
                    },
                  );
                },
              );
            },
            child: Row(
              spacing: 5,
              children: [
                Icon(Icons.power_settings_new),
                CommonText(text: AppConstants.strLogout),
              ],
            ),
          ),
        ],
      ),
    );
  }
}