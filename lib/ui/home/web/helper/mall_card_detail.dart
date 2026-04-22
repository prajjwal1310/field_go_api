import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:field_go_api/framework/controller/base_web/base_web_controller.dart';
import 'package:field_go_api/framework/controller/mall/mall_controller.dart';
import 'package:field_go_api/ui/malls/web/malls_web.dart';
import 'package:field_go_api/ui/utils/app_constants.dart';
import 'package:field_go_api/ui/utils/theme/app_color.dart';
import 'package:field_go_api/ui/utils/widgets/common_dashboard_card.dart';
import 'package:shimmer/shimmer.dart';

class MallCardDetail extends ConsumerStatefulWidget {
  const MallCardDetail({super.key});

  @override
  ConsumerState<MallCardDetail> createState() => _MallCardDetailState();
}

class _MallCardDetailState extends ConsumerState<MallCardDetail> {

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
    final mallController = ref.watch(mallProviderController);
    final baseController = ref.watch(baseWebProviderController);

    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: () {
        baseController.setIndex(3);
        Navigator.pushReplacement(
          context,
          PageRouteBuilder(
            pageBuilder: (context, animation, secondaryAnimation) => MallsWeb(),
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
                decoration: BoxDecoration(borderRadius: BorderRadius.circular(23), color: AppColor.clrWhite),
              ),
            )
          : CommonDashboardCard(
              active: AppConstants.strActiveMall,
              activeNumber: "${mallController.activeMall}",
              cardHeading: AppConstants.strMall,
              deactive: AppConstants.strDeactiveMall,
              deactiveNumber: "${mallController.deactiveMall}",
              subtitle: AppConstants.strTotalMall,
              totalHeadingCount: "${mallController.mall.length}",
            ),
    );
  }
}