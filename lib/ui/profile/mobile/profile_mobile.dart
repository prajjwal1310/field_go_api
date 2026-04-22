import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:field_go_api/framework/controller/auth/auth_controller.dart';
import 'package:field_go_api/framework/controller/base/base_controller.dart';
import 'package:field_go_api/ui/auth/auth_screen.dart';
import 'package:field_go_api/ui/base/base_mobile/base_mobile.dart';
import 'package:field_go_api/ui/profile/mobile/helper/common_profile_item.dart';
import 'package:field_go_api/ui/profile/mobile/profile_detail_mobile.dart';
import 'package:field_go_api/ui/utils/app_constants.dart';
import 'package:field_go_api/ui/utils/theme/app_color.dart';
import 'package:field_go_api/ui/utils/widgets/common_button.dart';
import 'package:field_go_api/ui/utils/widgets/common_custom_appbar.dart';
import 'package:field_go_api/ui/utils/widgets/common_text.dart';

class ProfileMobile extends ConsumerStatefulWidget {
  const ProfileMobile({super.key});

  @override
  ConsumerState<ProfileMobile> createState() => _ProfileMobileState();
}

class _ProfileMobileState extends ConsumerState<ProfileMobile> {
  @override
  Widget build(BuildContext context) {
    final baseController = ref.watch(baseControllerProvider);
    return BaseMobile(
      appbarHeight: 140,
      showAppBar: false,
      customAppBar: Container(
        width: double.infinity,
        height: 200,
        alignment: Alignment.bottomLeft,
        decoration: BoxDecoration(color: AppColor.clrWhite),
        child: CommonCustomAppbar(showUserDetails: true),
      ),

      body: Container(
        padding: EdgeInsets.all(15),
        decoration: BoxDecoration(color: AppColor.clrF8F8F8),
        child: Column(
          children: [
            SizedBox(height: 15),
            CommonProfileItem(
              text: 'View Profile',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ProfileDetailMobile(),
                  ),
                );
              },
            ),
            CommonProfileItem(text: 'About', showDivider: false),
            SizedBox(height: 15),
            CommonProfileItem(text: 'FAQ', onTap: () {}),
            CommonProfileItem(text: 'Privacy Policy', onTap: () {}),
            CommonProfileItem(text: 'Terms & Conditions', onTap: () {}),
            CommonProfileItem(text: 'About Us', onTap: () {}),
            CommonProfileItem(text: 'Delete Account', onTap: () {}),
            CommonProfileItem(
              text: 'Sign Out',
              onTap: () {
                showModalBottomSheet(
                  backgroundColor: AppColor.clrWhite,
                  context: context,
                  builder: (context) {
                    return Container(
                      padding: EdgeInsets.all(20),
                      width: double.infinity,
                      height: 320,
                      decoration: BoxDecoration(
                        color: AppColor.clrWhite,
                        borderRadius: BorderRadius.only(
                          topRight: Radius.elliptical(20, 20),
                          topLeft: Radius.elliptical(20, 20)
                        )
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: .start,
                        children: [
                          InkWell(
                            borderRadius: BorderRadius.circular(50),
                            onTap: (){
                              Navigator.pop(context);
                            },
                            child: Ink(
                              
                              child: Container(
                                padding: EdgeInsets.all(5),
                                  width: 40,
                                  height: 40,
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                      color: AppColor.clrF8F8F8,
                                      shape: BoxShape.circle
                                  ),
                                  child: Icon(Icons.close, size: 20,)),
                            ),
                          ),
                          SizedBox(height: 7,),
                          CommonText(text: 'Sign Out', fontSize: 20,),
                          SizedBox(height: 1,),
                          CommonText(text: 'Carefully check if this is what you truly want to do before proceeding.', color: Colors.grey.shade500,),
                          SizedBox(height: 40,),
                          Row(
                            children: [
                              Expanded(
                                  flex: 1,
                                  child: CommonButton(text: 'Yes', function: (){
                                    baseController.selectedIndex = 0;
                                    ref.read(authController).logoutUser();
                                    Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => AuthScreen()), (routes) => false);
                                  }, width: 200, borderRadius: 10, borderWidth: 0, textColor: AppColor.clrBlack,)),
                              SizedBox(width: 20,),
                              Expanded(
                                  flex: 1,
                                  child: CommonButton(text: 'No', function: (){
                                    Navigator.pop(context);
                                  }, borderRadius: 10, buttonColor: AppColor.clr8097F0, width: 200,))
                            ],
                          )
                        ],
                      ),
                    );
                  },
                );
                // Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => AuthScreen()), (route) => false);
              },
              color: AppColor.clrF27373,
              showDivider: false,
            ),
            Expanded(child: SizedBox()),
            Padding(
              padding: EdgeInsetsGeometry.symmetric(horizontal: 10),
              child: Row(
                children: [
                  CommonText(
                    text: AppConstants.strCraftByLove,
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                  ),
                  Icon(Icons.favorite_outlined, color: AppColor.clrFD658A),
                  CommonText(
                    text: 'in ${AppConstants.strOrganization}',
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
