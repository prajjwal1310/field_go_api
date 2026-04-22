import 'package:flutter/material.dart';
import 'package:field_go_api/ui/utils/theme/app_color.dart';

///-> Common for Text

class CommonText extends StatelessWidget {
  final String text;

  final String fontFamily;

  final double fontSize;

  final FontWeight fontWeight;

  final Color color;

  final int maxLines;

  final Color underlineColor;

  final bool showUnderline;

  final bool softWrap;

  final bool isCenter;

  const CommonText({
    super.key,

    required this.text,

    this.fontSize = 15,

    this.fontWeight = FontWeight.w500,

    this.color = AppColor.clrBlack,

    this.maxLines = 2,

    this.underlineColor = AppColor.clrBlack,

    this.showUnderline = false,

    this.softWrap = true,

    this.fontFamily = 'Outfit',

    this.isCenter = false,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,

      style: TextStyle(

        fontSize: fontSize,

        fontWeight: fontWeight,

        color: color,

        fontFamily: fontFamily,

        decoration: showUnderline ? TextDecoration.underline : null,

        decorationColor: showUnderline ? underlineColor : null,
      ),

      textAlign: isCenter ? TextAlign.center : TextAlign.start,

      maxLines: maxLines,

      overflow: TextOverflow.ellipsis,

      softWrap: softWrap,
    );
  }
}
