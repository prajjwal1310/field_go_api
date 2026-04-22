import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:field_go_api/framework/controller/home/home_controller.dart';
import 'package:field_go_api/ui/utils/app_constants.dart';
import 'package:field_go_api/ui/utils/theme/app_color.dart';
import 'package:field_go_api/ui/utils/widgets/common_svg.dart';
import 'package:field_go_api/ui/utils/widgets/common_text.dart';

class CommonTimeTracker extends ConsumerWidget {
  final String strTimer;
  final GestureTapCallback? onPause;
  final VoidCallback? startTimer;
  final VoidCallback? stopTimer;
  final Stopwatch stopwatch;

  const CommonTimeTracker({super.key, required this.strTimer, this.onPause, this.startTimer, required this.stopwatch, this.stopTimer});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller = ref.watch(homeController);
    final screenSize = MediaQuery.of(context).size;
    return ClipRRect(
      borderRadius: BorderRadius.circular(14.47),
      child: Stack(
        fit: StackFit.passthrough,
        children: [
          Container(
            width: screenSize.width * 0.45,
            height: screenSize.width * 0.45,
            decoration: BoxDecoration(color: AppColor.clr313339),
          ),

          Positioned(
            width: 200,
            height: 200,
            top: -120.69,
            left: 30.73,
            child: CommonSvg(AppConstants.svgCircle),
          ),

          Positioned(
            width: 124,
            height: 124,
            top: 75.54,
            left: -90.64,
            child: CommonSvg(AppConstants.svgCircle),
          ),

          Positioned(
            width: 124,
            height: 124,
            top: 96,
            left: 96.9,
            child: CommonSvg(AppConstants.svgCircle),
          ),

          Positioned(
            top: 8,
            left: 10,
            child: Row(
              children: [
                CommonText(
                  text: AppConstants.strTimeTracker,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: AppColor.clrWhite,
                ),
                SizedBox(width: 30,),
                CommonSvg(AppConstants.svgDigonalArrow),
              ],
            ),
          ),
          Positioned(
            top: 50,
            left: 25,
            child: Row(
              children: [
                CommonText(
                  text: strTimer,
                  fontWeight: FontWeight.w500,
                  fontSize: 28,
                  color: AppColor.clrWhite,
                ),
              ],
            ),
          ),
          controller.isStop? Positioned(bottom: 20, left: 45, child: CommonText(text: AppConstants.strEndDay, color: AppColor.clrWhite, fontSize: 20,)) :Positioned(
            bottom: 14,
            left: 18,
            child:   controller.isStarted ? Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                // InkWell(
                //     onTap: controller.isPause? controller.startTimer : onPause,
                //     child: Ink(child: CommonSvg(controller.isPause ? AppConstants.svgPlay : AppConstants.svgPause))),

                InkWell(
                  onTap: controller.isPause
                      ? controller.startTimer
                      : controller.pauseTimer,
                  child: Ink(
                    child: CommonSvg(
                        controller.isPause
                            ? AppConstants.svgPlayButton
                            : AppConstants.svgPause
                    ),
                  ),
                ),

                SizedBox(width: 5),
                FilledButton(
                  onPressed: stopTimer,
                  style: FilledButton.styleFrom(
                    alignment: Alignment.center,
                    backgroundColor: AppColor.clrF27373,
                    padding: EdgeInsets.zero,
                    fixedSize: Size(90, 40),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CommonSvg(AppConstants.svgPlay),
                      SizedBox(width: 5),
                      CommonText(text: AppConstants.strEndDay, color: AppColor.clrWhite,),
                    ],
                  ),
                ),
              ],
            ) : FilledButton(
              onPressed: startTimer,

              style: FilledButton.styleFrom(
                alignment: Alignment.center,
                backgroundColor: Colors.green,
                padding: EdgeInsets.zero,
                fixedSize: Size(130, 40),
              ),

              child: Text("Start Timer"),
          )
          ),
        ],
      ),
    );
  }
}
