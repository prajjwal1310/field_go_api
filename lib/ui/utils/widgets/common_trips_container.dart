import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:field_go_api/framework/controller/trip/trip_controller.dart';
import 'package:field_go_api/framework/repository/model/trip/trip.dart';
import 'package:field_go_api/ui/utils/app_constants.dart';
import 'package:field_go_api/ui/utils/theme/app_color.dart';
import 'package:field_go_api/ui/utils/widgets/common_svg.dart';
import 'package:field_go_api/ui/utils/widgets/common_text.dart';

class CommonTripsContainer extends ConsumerWidget {
  final TripController tripController;
  final int index;
  final double? height;
  final bool showArrow;
  const CommonTripsContainer({super.key, required this.tripController, required this.index, this.height, this.showArrow = true});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    String status = tripController.trips.trip?[index].tripStatus ?? '';
    return Container(
      height: height ?? null,
      padding: EdgeInsets.all(10),
      width: MediaQuery.of(context).size.width * 0.9,
      decoration: BoxDecoration(
        color: AppColor.clrWhite,
        borderRadius: BorderRadius.circular(20),
      ),

      child: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CommonText(text: 'Trip Name ${tripController.trips.trip?[index].tripName}' , fontSize: 18,),
                Visibility(
                  visible: showArrow,
                  child: Container(
                    clipBehavior: Clip.antiAlias,
                      width: 35,
                      height: 35,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColor.clrF8F8F8
                      ),
                      child: CommonSvg(AppConstants.svgArrow, fit: BoxFit.scaleDown),
                  ),
                )],
            ),
            Flexible(child: SizedBox(height: 2,)),
            Flexible(child: CommonText(text: 'Mall Name: ${tripController.trips.trip?[index].mallName}', fontSize: 16,)),
            // Flexible(child: SizedBox(height: 3,)),
            Flexible(
              child: Row(
                children: [
                  SvgPicture.asset(AppConstants.strAttendanceIcon, colorFilter: ColorFilter.mode(AppColor.clrBlack, BlendMode.srcIn),),
                  SizedBox(width: 2,),
                  CommonText(text: ' ${tripController.dateFormatter(tripController.trips.trip?[index].fromDate ?? '')} - ${tripController.dateFormatter(tripController.trips.trip?[index].toDate ?? '')}', fontWeight: FontWeight.w400,)
                ],
              ),
            ),

            // SizedBox(height: 2,),
            Flexible(
              child: Row(
                children: [
                  Container(
                    width: 15,
                    height: 15,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: status == 'Scheduled' ? AppColor.clr56E96E : AppColor.clrF27373
                    ),
                  ),
                  SizedBox(width: 5,),
                  CommonText(text: ' $status')
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
