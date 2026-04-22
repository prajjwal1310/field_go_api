import 'package:field_go_api/framework/controller/auth/auth_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:field_go_api/framework/controller/base_web/base_web_controller.dart';
import 'package:field_go_api/ui/field_agent/web/field_agent_web.dart';
import 'package:field_go_api/ui/utils/app_constants.dart';
import 'package:field_go_api/ui/utils/theme/app_color.dart';
import 'package:field_go_api/ui/utils/widgets/common_dashboard_card.dart';
import 'package:shimmer/shimmer.dart';

class AgentCardDetail extends ConsumerStatefulWidget {
  const AgentCardDetail({super.key});

  @override
  ConsumerState<AgentCardDetail> createState() => _AgentCardDetailState();
}

class _AgentCardDetailState extends ConsumerState<AgentCardDetail> {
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
    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: () {
        ref.read(baseWebProviderController).setIndex(2);
        Navigator.pushReplacement(
          context,
          PageRouteBuilder(
            pageBuilder: (context, animation, secondaryAnimation) =>
                FieldAgentWeb(),
            transitionDuration: Duration.zero,
            reverseTransitionDuration: Duration.zero,
          ),
        );
      },
      child: (enabled)
          ? Shimmer.fromColors(
              enabled: enabled,
              baseColor: AppColor.clrGreyB5B5B5.withValues(alpha: 0.6),
              highlightColor: AppColor.clrEEF1FF,
              child: Container(
                width: double.infinity,
                height: 155,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(23),
                  color: AppColor.clrWhite,
                ),
              ),
            )
          : CommonDashboardCard(
              active: AppConstants.strActiveUser,
              activeNumber:
                  "${ref.watch(authController).dashboardResp?.data?.activeAgentProfileCount}",
              cardHeading: AppConstants.strFieldAgent,
              deactive: AppConstants.strDeactiveUser,
              deactiveNumber:
                  "${ref.watch(authController).dashboardResp?.data?.deactiveAgentProfileCount}",
              subtitle: AppConstants.strTotalUser,
              totalHeadingCount:
                  "${ref.watch(authController).dashboardResp?.data?.totalAgentProfileCount}",
            ),
    );
  }
}
