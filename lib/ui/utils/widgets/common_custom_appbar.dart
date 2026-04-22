import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../app_constants.dart';
import '../theme/app_color.dart';
import 'common_text.dart';

class CommonCustomAppbar extends StatelessWidget {
  final bool showBackIcon;
  final String? title;
  final Color? backgroundColor;
  final Color? arrowBgColor;
  final bool showUserDetails;
  final bool showTitle;

  const CommonCustomAppbar({
    super.key,
    this.showBackIcon = false,
    this.title,
    this.backgroundColor,
    this.arrowBgColor,
    this.showUserDetails = false,
    this.showTitle = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(color: backgroundColor),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Visibility(
                visible: showBackIcon,
                child: Padding(
                  padding: const EdgeInsets.only(left: 8, top: 50),
                  child: InkWell(
                    onTap: () {
                      Navigator.of(context).pop();
                    },
                    child: Ink(
                      child: Container(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                          color: arrowBgColor,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(Icons.arrow_back),
                      ),
                    ),
                  ),
                ),
              ),

              SizedBox(width: 20),
              Padding(
                padding: const EdgeInsets.only(top: 50),
                child: CommonText(text: title ?? '', fontSize: 20),
              ),
            ],
          ),
          SizedBox(height: 10),
          Visibility(
            visible: showUserDetails,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                SizedBox(width: 15),
                Image.asset(
                  AppConstants.strProfileIcon,
                  width: 75,
                  fit: BoxFit.cover,
                ),
                SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    SizedBox(height: 20),
                    CommonText(
                      text: 'Hello ${AppConstants.strProfileTitle}',
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                    CommonText(
                      text: 'pratikderle@gmail.com',
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: AppColor.clrBFC1C4,
                    ),
                    SizedBox(height: 5),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(height: 5),
        ],
      ),
    );
  }
}
