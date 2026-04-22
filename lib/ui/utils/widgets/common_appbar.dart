import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:field_go_api/framework/controller/trip/trip_controller.dart';
import 'package:field_go_api/ui/utils/app_constants.dart';
import 'package:field_go_api/ui/utils/theme/app_color.dart';
import 'package:field_go_api/ui/utils/widgets/common_text.dart';

class CommonAppbar extends StatelessWidget {
  final bool? showProfileIcon;
  final bool? showBackIcon;
  final bool? showTitle;
  final bool? showClearFilter;
  final bool? showEditButton;
  final bool? showNotificationIcon;
  final bool? showBackGroundColor;
  final bool? makeBackgroundTransparent;
  final Widget? bottomWidget;
  final double? bottomHeight;
  final double? bottomWidth;
  final bool showBottom;
  final double? toolbarHeight;


  const CommonAppbar({
    super.key,
    this.showProfileIcon = false,
    this.showBackIcon = false,
    this.showTitle = false,
    this.showClearFilter = false,
    this.showEditButton = false,
    this.showNotificationIcon = false,
    this.showBackGroundColor,
    this.makeBackgroundTransparent,
    this.bottomWidget,
    this.bottomHeight,
    this.bottomWidth, this.showBottom = false, this.toolbarHeight,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(

      backgroundColor: showBackGroundColor ?? false
          ? AppColor.clrEEF1FF
          : makeBackgroundTransparent ?? false
          ? Colors.transparent
          : AppColor.clrWhite,
      foregroundColor: AppColor.clrWhite,
      surfaceTintColor: AppColor.clrWhite,
      toolbarHeight: toolbarHeight ?? 80,
      leadingWidth: 80,
      leading: showProfileIcon ?? false
          ? Padding(
              padding: const EdgeInsets.only(left: 8.0, top: 16),
              child: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                    color: AppColor.clrBlack,
                    shape: BoxShape.circle),
                clipBehavior: Clip.antiAlias,
                child: Image.asset(AppConstants.strProfileIcon, fit: BoxFit.cover,),
              ),
            )
          : Visibility(
              visible: showBackIcon ?? false,
              child: Padding(
                padding: const EdgeInsets.only(left: 8, top: 16),
                child: InkWell(
                  borderRadius: BorderRadius.circular(50),
                  onTap: () {
                    Navigator.of(context).pop();
                  },
                  child: Ink(
                    child: SvgPicture.asset(
                      AppConstants.strBackArrow,
                      height: 10,
                      width: 10,
                      fit: BoxFit.scaleDown,
                    ),
                  ),
                ),
              ),
            ),

      title: Visibility(
        visible: showTitle ?? false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 20),
            CommonText(
              text: 'Hello ${AppConstants.strProfileTitle}',
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
            Consumer(
              builder: (BuildContext context, WidgetRef ref, Widget? child) {
                return CommonText(
                  text: ref.read(tripControllerProvider).dateFormat(DateTime.now()),
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                );
              },
            ),
          ],
        ),
      ),

      actions: [
        Visibility(
          visible: showNotificationIcon ?? false,
          child: Padding(
            padding: const EdgeInsets.only(top: 16.0),
            child: SvgPicture.asset(AppConstants.strNotificationIcon),
          ),
        ),

        Visibility(
          visible: showClearFilter ?? false,
          child: Padding(
            padding: const EdgeInsets.only(top: 16.0),
            child: CommonText(
              text: AppConstants.strFilters,
              fontWeight: FontWeight.w600,
              fontSize: 16,
            ),
          ),
        ),

        Visibility(
          visible: showEditButton ?? false,
          child: Padding(
            padding: const EdgeInsets.only(top: 16.0),
            child: SvgPicture.asset(AppConstants.strEditIcon),
          ),
        ),

        SizedBox(width: 20),
      ],

      bottom: PreferredSize(
        preferredSize: Size.fromHeight(kToolbarHeight),
        child: bottomWidget ?? SizedBox(),
      ),

    );
  }
}
