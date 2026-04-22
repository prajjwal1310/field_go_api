import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:field_go_api/framework/controller/trip/trip_controller.dart';
import 'package:field_go_api/ui/trip/mobile/trip_detail_mobile.dart';
import 'package:field_go_api/ui/trip/mobile/trip_filters_mobile.dart';
import 'package:field_go_api/ui/utils/app_constants.dart';
import 'package:field_go_api/ui/utils/theme/app_color.dart';
import 'package:field_go_api/ui/utils/widgets/common_svg.dart';
import 'package:field_go_api/ui/utils/widgets/common_text.dart';
import 'package:field_go_api/ui/utils/widgets/common_text_field.dart';

import '../../base/base_mobile/base_mobile.dart';
import '../../utils/widgets/common_trips_container.dart';

class TripMobile extends ConsumerStatefulWidget {
  const TripMobile({super.key});

  @override
  ConsumerState<TripMobile> createState() => _TripMobileState();
}

class _TripMobileState extends ConsumerState<TripMobile> {
  @override
  Widget build(BuildContext context) {
    final tripController = ref.watch(tripControllerProvider);
    return BaseMobile(
      showBackGroundColor: true,
      showProfileIcon: true,
      showTitle: true,
      showNotificationIcon: true,
      body: Container(
        decoration: BoxDecoration(color: AppColor.clrF8F8F8),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 15.0, left: 15, bottom: 15),
              child: CommonText(text: AppConstants.strTrip),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 15.0, left: 15, right: 15),
              child: Container(
                decoration: BoxDecoration(
                  color: AppColor.clrWhite,
                  borderRadius: BorderRadius.circular(50),
                ),
                child: TextFormField(
                  cursorColor: AppColor.clrBlack,
                  decoration: InputDecoration(
                    isDense: true,
                    contentPadding: EdgeInsets.only(right: 10),
                    prefixIcon: Padding(
                      padding: const EdgeInsets.only(left: 8.0),
                      child: Icon(Icons.search, color: AppColor.clrBFC1C4),
                    ),
                    // suffix: ,
                    suffixIconConstraints: BoxConstraints(
                      minHeight: 50,
                      maxHeight: 50,
                      maxWidth: 50,
                      minWidth: 50,
                    ),
                    suffixIcon: Padding(
                      padding: const EdgeInsets.only(right: 8.0),
                      child: InkWell(
                        onTap: (){
                          Navigator.push(context, MaterialPageRoute(builder: (context) => TripFilters()));
                        },
                        child: Ink(
                          child: SvgPicture.asset(AppConstants.svgFilter),
                        ),
                      ),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(50),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: 5,
                shrinkWrap: true,
                itemBuilder: (context, index) => Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: InkWell(
                    onTap: (){
                      Navigator.push(context, MaterialPageRoute(builder: (context) => TripDetail(tripController: tripController, index: index,)));
                    },
                    child: Ink(
                      child: CommonTripsContainer(
                        index: index,
                        tripController: tripController,
                        height: 150,
                        showArrow: false,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
