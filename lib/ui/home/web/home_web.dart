import 'package:flutter/material.dart';
import 'package:field_go_api/ui/base/base_web/base_web.dart';
import 'package:field_go_api/ui/home/web/helper/agent_card_detail.dart';
import 'package:field_go_api/ui/home/web/helper/mall_card_detail.dart';
import 'package:field_go_api/ui/home/web/helper/upcoming_trip_web.dart';
import 'package:field_go_api/ui/utils/app_constants.dart';
import 'package:field_go_api/ui/utils/theme/app_color.dart';
import 'package:field_go_api/ui/utils/widgets/common_svg.dart';
import 'package:field_go_api/ui/utils/widgets/common_text.dart';
import 'package:shimmer/shimmer.dart';

class HomeWeb extends StatefulWidget {
  const HomeWeb({super.key});

  @override
  State<HomeWeb> createState() => _HomeWebState();
}

class _HomeWebState extends State<HomeWeb> {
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
    return BaseWeb(
      color: Colors.transparent,
      body: Row(
        spacing: 20,
        children: [
          Container(
            width: MediaQuery.widthOf(context) * 0.30,
            height: double.infinity,
            padding: const EdgeInsets.only(bottom: 10),
            child: Column(
              spacing: 15,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                MallCardDetail(),
                AgentCardDetail(),
                (enabled)
                    ? Shimmer.fromColors(
                        enabled: enabled,
                        baseColor: AppColor.clrGreyB5B5B5.withValues(alpha: 0.6),
                        highlightColor: AppColor.clrEEF1FF,
                        child: Container(
                          width: double.infinity,
                          height: 110,
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(borderRadius: BorderRadius.circular(23), color: AppColor.clrWhite),
                        ),
                      )
                    : Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(color: AppColor.clrWhite, borderRadius: BorderRadius.circular(20)),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              spacing: 15,
                              children: [
                                CommonText(text: AppConstants.strTodayTrip, fontWeight: FontWeight.bold, fontSize: 18),
                                RichText(
                                  text: TextSpan(
                                    children: [
                                      TextSpan(
                                        text: AppConstants.str01,
                                        style: TextStyle(fontWeight: FontWeight.w500, fontSize: 24),
                                      ),
                                      TextSpan(
                                        text: " ${AppConstants.strTotalTrip}",
                                        style: TextStyle(fontSize: 12, color: Colors.grey.shade500),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            Container(
                              width: 70,
                              height: 70,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(37),
                                color: AppColor.clrACC7FF,
                              ),
                              child: Center(
                                child: CircleAvatar(
                                  radius: 22,
                                  backgroundColor: AppColor.clr8097F0,
                                  child: CommonSvg(AppConstants.svgBriefcase),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
              ],
            ),
          ),
          UpcomingTripWeb(),
        ],
      ),
    );
  }
}