import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:field_go_api/framework/controller/base/base_controller.dart';
import 'package:field_go_api/ui/home/home_screen.dart';
import 'package:field_go_api/ui/utils/app_constants.dart';
import 'package:field_go_api/ui/utils/theme/app_color.dart';
import 'package:field_go_api/ui/utils/widgets/common_alert_box.dart';
import 'package:field_go_api/ui/utils/widgets/common_appbar.dart';
import 'package:shimmer/shimmer.dart';

class BaseMobile extends ConsumerWidget {
  final bool? showProfileIcon;
  final bool? showBackIcon;
  final bool? showTitle;
  final bool? showClearFilter;
  final bool? showEditButton;
  final bool? showNotificationIcon;
  final bool? showBackGroundColor;
  final bool? makeBackgroundTransparent;
  final bool canPop;
  final Widget body;
  final Widget? bottomWidget;
  final double? bottomHeight;
  final double? bottomWidth;
  final bool showBottom;
  final double? appbarHeight;
  final double? toolbarHeight;
  final bool showAppBar;
  final Widget customAppBar;

  const BaseMobile({
    super.key,
    this.showProfileIcon,
    this.showBackIcon,
    this.showTitle,
    this.showClearFilter,
    this.showEditButton,
    this.showNotificationIcon,
    this.showBackGroundColor,
    this.makeBackgroundTransparent,
    required this.body,
    this.canPop = false,
    this.bottomWidget,
    this.bottomHeight,
    this.bottomWidth,
    this.showBottom = false,
    this.appbarHeight,
    this.toolbarHeight,
    this.showAppBar = true,
    this.customAppBar = const SizedBox(height: 1),
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final baseController = ref.watch(baseControllerProvider);

    return PopScope(
      canPop: canPop,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;
        if (baseController.selectedIndex == 0) {
          showDialog(
            context: context,
            builder: (context) {
              return CommonAlertBox(
                title: AppConstants.strExitApp,
                subtitle: AppConstants.strAreYouSureExit,
                btn1: AppConstants.strExit,
                btn2: AppConstants.strCancel,
                function: () {
                  SystemNavigator.pop();
                },
              );
            },
          );
        }

        if (baseController.selectedIndex > 0) {
          baseController.changePage(0);

          Navigator.pushAndRemoveUntil(
            context,
            PageRouteBuilder(
              pageBuilder: (context, animation, secondaryAnimation) => HomeScreen(),
              transitionDuration: Duration.zero,
              reverseTransitionDuration: Duration.zero,
            ),
            (route) => false,
          );
        }
      },
      child: Scaffold(
        appBar: PreferredSize(
          preferredSize: Size(double.infinity, appbarHeight ?? 90),
          child: showAppBar
              ? CommonAppbar(
                  showBackIcon: showBackIcon,
                  showClearFilter: showClearFilter,
                  showEditButton: showEditButton,
                  makeBackgroundTransparent: makeBackgroundTransparent,
                  showNotificationIcon: showNotificationIcon,
                  showProfileIcon: showProfileIcon,
                  showBackGroundColor: showBackGroundColor,
                  showTitle: showTitle,
                  bottomWidth: bottomWidth,
                  bottomHeight: bottomHeight,
                  showBottom: showBottom,
                  bottomWidget: bottomWidget,
                  toolbarHeight: toolbarHeight,
                )
              : customAppBar,
        ),
        body: baseController.shimmerEnable
            ? Shimmer.fromColors(
                baseColor: Colors.grey.shade100,
                highlightColor: Colors.grey.shade300,
                enabled: true,
                child: body,
              )
            : body,

        backgroundColor: AppColor.clrF8F8F8,
        bottomNavigationBar: ClipRRect(
          borderRadius: BorderRadiusGeometry.only(
            topLeft: Radius.elliptical(20, 20),
            topRight: Radius.elliptical(20, 20),
          ),
          child: BottomNavigationBar(
            onTap: (index) {
              baseController.changePage(index);
              Navigator.pushReplacement(
                context,
                PageRouteBuilder(
                  pageBuilder: (context, animation, secondaryAnimation) =>
                      baseController.list[baseController.selectedIndex],
                  transitionDuration: Duration.zero,
                  reverseTransitionDuration: Duration.zero,
                ),
              );
            },
            currentIndex: baseController.selectedIndex,
            backgroundColor: AppColor.clrWhite,
            type: BottomNavigationBarType.fixed,
            selectedFontSize: 12,
            unselectedFontSize: 12,
            unselectedItemColor: AppColor.clrBBBBBB,
            selectedItemColor: AppColor.clr8097F0,
            showUnselectedLabels: true,
            items: [
              BottomNavigationBarItem(
                icon: SvgPicture.asset(AppConstants.strHomeIcon),
                activeIcon: SvgPicture.asset(
                  AppConstants.strHomeIcon,
                  colorFilter: ColorFilter.mode(AppColor.clr8097F0, BlendMode.srcIn),
                ),
                label: AppConstants.strHome,
              ),
              BottomNavigationBarItem(icon: Icon(Icons.explore), label: AppConstants.strExpense),
              BottomNavigationBarItem(icon: Icon(Icons.shopping_bag), label: AppConstants.strTrip),
              BottomNavigationBarItem(
                icon: SvgPicture.asset(AppConstants.strAttendanceIcon),
                activeIcon: SvgPicture.asset(
                  AppConstants.strAttendanceIcon,
                  colorFilter: ColorFilter.mode(AppColor.clr8097F0, BlendMode.srcIn),
                ),
                label: AppConstants.strAttendance,
              ),
              BottomNavigationBarItem(
                icon: SvgPicture.asset(AppConstants.strProfileIconBottom),
                activeIcon: SvgPicture.asset(
                  AppConstants.strProfileIconBottom,
                  colorFilter: ColorFilter.mode(AppColor.clr8097F0, BlendMode.srcIn),
                ),
                label: AppConstants.strProfile,
              ),
            ],
          ),
        ),
      ),
    );
  }
}