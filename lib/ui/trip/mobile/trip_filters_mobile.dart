import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:field_go_api/framework/controller/trip/trip_controller.dart';
import 'package:field_go_api/ui/trip/mobile/trip_mobile.dart';
import 'package:field_go_api/ui/utils/theme/app_color.dart';
import 'package:field_go_api/ui/utils/widgets/common_appbar.dart';
import 'package:field_go_api/ui/utils/widgets/common_text.dart';

import '../../utils/widgets/common_button.dart';
import '../../utils/widgets/common_dropdown.dart';

class TripFilters extends ConsumerStatefulWidget {
  const TripFilters({super.key});

  @override
  ConsumerState<TripFilters> createState() => _TripFiltersState();
}

class _TripFiltersState extends ConsumerState<TripFilters> {


  @override
  Widget build(BuildContext context) {
    final controller = ref.watch(tripControllerProvider);
    return Scaffold(
      backgroundColor: AppColor.clrWhite,
      appBar: PreferredSize(
          preferredSize: Size(double.infinity, 80), child: CommonAppbar(
        toolbarHeight: 70,
        showBackIcon: true,
        showClearFilter: true,
      )),
      body: Padding(
        padding: const EdgeInsets.only(left: 15, right: 15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 10,),

            CommonText(text: 'Filters', fontSize: 16,),

            SizedBox(height: 10,),

            CommonText(text: 'Date Period', fontSize: 16,),

            SizedBox(height: 10,),

            TextFormField(
              onTap: () {
                controller.selectDate(context);
              },
              canRequestFocus: false,
              decoration: InputDecoration(
                  hintText: '${controller.startDate} to ${controller.endDate}',
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide(width: 0.7)
                  ),

                  suffixIcon: Icon(Icons.calendar_month)
              ),
            ),
            SizedBox(height: 20,),
            CommonDropdown(initialSelection: controller.tripDropDownVal.first, dropdownList: controller.tripDropDownVal, onSelected: controller.selectValue,),
          ],
        ),
      ),
      bottomNavigationBar: BottomAppBar(
        notchMargin: 0,
        height: 75,
        color: AppColor.clrWhite,
        child: Column(
          children: [
            CommonButton(text: 'Submit', function: (){
              Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => TripMobile()));
            } , buttonColor: AppColor.clr8097F0, borderRadius: 14,),
          ],
        ),
      ),
    );
  }
}
