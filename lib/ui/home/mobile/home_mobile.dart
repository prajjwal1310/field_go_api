import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:field_go_api/framework/controller/base/base_controller.dart';
import 'package:field_go_api/framework/controller/base_web/base_web_controller.dart';
import 'package:field_go_api/framework/controller/home/home_controller.dart';
import 'package:field_go_api/framework/controller/trip/trip_controller.dart';
import 'package:field_go_api/ui/base/base_mobile/base_mobile.dart';
import 'package:field_go_api/ui/home/mobile/helper/common_core_team.dart';
import 'package:field_go_api/ui/home/mobile/helper/common_time_tracker.dart';
import 'package:field_go_api/ui/utils/app_constants.dart';
import 'package:field_go_api/ui/utils/theme/app_color.dart';
import 'package:field_go_api/ui/utils/widgets/common_text.dart';
import 'package:field_go_api/ui/utils/widgets/common_trips_container.dart';
import 'package:shimmer/shimmer.dart';

class HomeMobile extends ConsumerStatefulWidget {
  const HomeMobile({super.key});

  @override
  ConsumerState<HomeMobile> createState() => _HomeMobileState();
}

class _HomeMobileState extends ConsumerState<HomeMobile> {


  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((timeStamp) {
      ref.read(baseControllerProvider).showShimmerEffect();

    },);
  }
  @override
  Widget build(BuildContext context) {
    final tripController = ref.watch(tripControllerProvider);


    return Center(
      child: BaseMobile(
        showBackGroundColor: true,
        showProfileIcon: true,
        showTitle: true,
        showNotificationIcon: true,
        body: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(15.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Consumer(
                      builder: (BuildContext context, WidgetRef ref, Widget? child) {
                        final controller = ref.watch(homeController);
                        return CommonTimeTracker(
                        strTimer: controller.seconds,
                        stopTimer: controller.resetTimer,
                        startTimer: controller.startTimer,
                        onPause: controller.pauseTimer,
                        stopwatch: controller.stopwatch,
                      ); },
                    ),
                    CommonCoreTeam(),
                  ],
                ),
              ),

              Padding(
                padding: const EdgeInsets.all(15.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CommonText(
                      text: '${AppConstants.strTrip}s',
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                    ),
                  ],
                ),
              ),

              SizedBox(
                height: 180,
                child: ListView.builder(
                  itemCount: 5,
                  shrinkWrap: true,
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) => Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Visibility(
                        visible: tripController.trips.trip?[index].tripStatus == 'Scheduled',
                        child: CommonTripsContainer(index: index, tripController: tripController,)),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
