import 'package:flutter/material.dart';
import 'package:field_go_api/ui/profile/mobile/helper/common_personal_info_item.dart';
import 'package:field_go_api/ui/utils/theme/app_color.dart';
import 'package:field_go_api/ui/utils/widgets/common_custom_appbar.dart';
import 'package:field_go_api/ui/utils/widgets/common_text.dart';

class ProfileDetailMobile extends StatefulWidget {
  const ProfileDetailMobile({super.key});

  @override
  State<ProfileDetailMobile> createState() => _ProfileDetailMobileState();
}

class _ProfileDetailMobileState extends State<ProfileDetailMobile> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.clrWhite,
      appBar: PreferredSize(
          preferredSize: Size(double.infinity, 160,),
          child: CommonCustomAppbar(showBackIcon: true, showUserDetails: true, title: 'View Profile', arrowBgColor: AppColor.clrWhite, backgroundColor: AppColor.clrF8F8F8,)),
      body: Padding(
        padding: const EdgeInsets.only(top: 20, left: 15, right: 15),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CommonText(text: 'Personal Information', fontSize: 18, fontWeight: FontWeight.bold,),
              CommonPersonalInfoItem(label: 'Name', value: 'Pratik Derle'),
              CommonPersonalInfoItem(label: 'Email', value: 'pratikderle15@gmail.com'),
              CommonPersonalInfoItem(label: 'Mobile', value: '9988776655'),
              CommonPersonalInfoItem(label: 'Add', value: ' 2nd Floor, Block-J, Safal Mondeal Retail Park, Near Iscon Mall and Rajpath Club, S.G. Highway, Bodakdev, Ahmedabad, Gujarat, 380054')
            ],
          ),
        ),
      ),
    );
  }
}
