import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:field_go_api/framework/controller/base_web/base_web_controller.dart';
import 'package:field_go_api/framework/controller/dashboard/dashboard_controller.dart';
import 'package:field_go_api/ui/trip/trip_screen.dart';
import 'package:field_go_api/ui/utils/app_constants.dart';
import 'package:field_go_api/ui/utils/theme/app_color.dart';
import 'package:field_go_api/ui/utils/widgets/common_svg.dart';
import 'package:field_go_api/ui/utils/widgets/common_text.dart';
import 'package:shimmer/shimmer.dart';

class UpcomingTripWeb extends ConsumerStatefulWidget {
  const UpcomingTripWeb({super.key});

  @override
  ConsumerState<UpcomingTripWeb> createState() => _UpcomingTripWebState();
}

class _UpcomingTripWebState extends ConsumerState<UpcomingTripWeb> {
  bool enabled = true;

  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(milliseconds: 1500), () {
      setState(() {
        enabled = false;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final dashboardController = ref.watch(dashboardProviderController);
    final baseWebController = ref.watch(baseWebProviderController);

    return Expanded(
      child: (enabled)
          ? Shimmer.fromColors(
              enabled: enabled,
              baseColor: AppColor.clrGreyB5B5B5.withValues(alpha: 0.6),
              highlightColor: AppColor.clrEEF1FF,
              child: Container(
                width: double.infinity,
                height: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                decoration: BoxDecoration(color: AppColor.clrWhite, borderRadius: BorderRadius.circular(20)),
              ),
            )
          : Container(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
              decoration: BoxDecoration(color: AppColor.clrWhite, borderRadius: BorderRadius.circular(20)),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CommonText(text: AppConstants.strUpcomingTrip),
                      InkWell(
                        onTap: () {
                          baseWebController.setIndex(5);
                          Navigator.pushReplacement(
                            context,
                            PageRouteBuilder(
                              pageBuilder: (context, animation, secondaryAnimation) => TripScreen(),
                              transitionDuration: Duration.zero,
                              reverseTransitionDuration: Duration.zero,
                            ),
                          );
                        },
                        child: CircleAvatar(
                          backgroundColor: AppColor.clrBFC1C4,
                          child: CommonSvg(AppConstants.svgArrowUpRight),
                        ),
                      ),
                    ],
                  ),
                  Expanded(
                    child: ScrollConfiguration(
                      behavior: ScrollConfiguration.of(context).copyWith(scrollbars: false),
                      child: ListView.builder(
                        physics: BouncingScrollPhysics(),
                        itemCount: dashboardController.web.length,
                        itemBuilder: (context, index) {
                          return Container(
                            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                            margin: const EdgeInsets.only(top: 10),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              color: AppColor.clrF4F4F4,
                            ),
                            width: double.infinity,
                            child: Row(
                              spacing: 20,
                              children: [
                                CircleAvatar(
                                  backgroundColor: AppColor.clr313339,
                                  radius: 25,
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      CommonText(
                                        text: dashboardController.web[index].date ?? "",
                                        fontSize: 10,
                                        color: AppColor.clrWhite,
                                      ),
                                      CommonText(
                                        text: dashboardController.web[index].day ?? "",
                                        fontSize: 10,
                                        color: AppColor.clrWhite,
                                      ),
                                    ],
                                  ),
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    CommonText(
                                      text: "Trip Name: ${dashboardController.web[index].tripname}",
                                      fontSize: 14,
                                    ),
                                    CommonText(
                                      text: "Mall Name: ${dashboardController.web[index].mallname}",
                                      fontSize: 12,
                                    ),
                                    CommonText(text: "Adjust Your Time Before The Startup", fontSize: 10, color: AppColor.clrGreyAFAFB0),
                                  ],
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}