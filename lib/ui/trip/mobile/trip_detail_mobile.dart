import 'package:flutter/material.dart';
import 'package:field_go_api/framework/controller/trip/trip_controller.dart';
import 'package:field_go_api/ui/trip/mobile/helper/common_date_container.dart';
import 'package:field_go_api/ui/trip/mobile/helper/common_trip_container.dart';
import 'package:field_go_api/ui/utils/app_constants.dart';
import 'package:field_go_api/ui/utils/theme/app_color.dart';
import 'package:field_go_api/ui/utils/widgets/common_custom_appbar.dart';
import 'package:field_go_api/ui/utils/widgets/common_text.dart';

import '../../utils/widgets/common_button.dart';

class TripDetail extends StatefulWidget {
  final TripController tripController;
  final int index;
  const TripDetail({super.key, required this.tripController, required this.index});

  @override
  State<TripDetail> createState() => _TripDetailState();
}

class _TripDetailState extends State<TripDetail> {
  @override
  Widget build(BuildContext context) {
    final String  status = widget.tripController.trips.trip?[widget.index].tripStatus ?? '';
    return Scaffold(
      backgroundColor: AppColor.clrWhite,
      appBar: PreferredSize(
          preferredSize: Size(double.infinity, 85),
          child: CommonCustomAppbar(showUserDetails: false, showBackIcon: true, backgroundColor: AppColor.clrF8F8F8, arrowBgColor: AppColor.clrWhite, title: 'Trip Details',)),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            crossAxisAlignment: .start,
            children: [
              CommonText(text: 'Schedule', fontSize: 18,),
              SizedBox(height: 20,),
              Row(
                crossAxisAlignment: .end,
                mainAxisAlignment: .start,
                children: [
                  CommonDateContainer(date: widget.tripController.dateFormatter(widget.tripController.trips.trip?[widget.index].fromDate ?? '')),
                  SizedBox(width: 10,),
                  CommonText(text: 'To', color: AppColor.clrBFC1C4,),
                  SizedBox(width: 10,),
                  CommonDateContainer(date: widget.tripController.dateFormatter(widget.tripController.trips.trip?[widget.index].toDate ?? ''))
                ],
              ),
              SizedBox(height: 25,),
              Row(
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
                  CommonText(text: status),
                ],
              ),
              SizedBox(height: 15,),
              CommonTripContainer(),
              SizedBox(height: 15,),
              CommonTripContainer(),
              SizedBox(height: 15,),
              CommonText(text: 'Mall Location', fontSize: 18,),
              SizedBox(height: 200,),
              CommonText(text: 'Mall Address: maps.google.com', fontSize: 14,),
              SizedBox(height: 5,),
              CommonText(text: 'Ladakh, India', fontSize: 14, fontWeight: FontWeight.w100,),
              SizedBox(height: 15,),
              CommonText(text: 'Field Agent', fontSize: 18,),
              SizedBox(height: 8,),
              Row(
                mainAxisAlignment: .start,
                children: [
                  Image.asset(AppConstants.strProfileIcon, width: 40, height: 40,),
                  SizedBox(width: 10,),
                  CommonText(text: 'Pratik Derle')
                ],
              )
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomAppBar(
        notchMargin: 0,
        height: 75,
        color: AppColor.clrWhite,
        child: Column(
          children: [
            CommonButton(text: 'Start trip', function: (){} , buttonColor: AppColor.clr8097F0, borderRadius: 14,),
          ],
        ),
      ),
    );
  }
}
