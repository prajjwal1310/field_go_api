import 'package:flutter/material.dart';
import 'package:field_go_api/ui/utils/theme/app_color.dart';
import 'package:field_go_api/ui/utils/widgets/common_text.dart';

class CommonProfileItem extends StatelessWidget {
  final GestureTapCallback? onTap;
  final Color? color;
  final String text;
  final bool showDivider;
  const CommonProfileItem({super.key, this.onTap, this.color, required this.text, this.showDivider = true});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Ink(
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [

                Padding(
                  padding: const EdgeInsets.only(bottom: 2.0),
                  child: CommonText(text: text, color: onTap != null? color ?? AppColor.clrBlack : AppColor.clrBFC1C4, fontWeight: FontWeight.bold, fontSize: 18,),
                ),
                Visibility(
                    visible: onTap != null,
                    child: Icon(Icons.arrow_forward_ios, size: 15,)
                )
              ],
            ),
            Visibility(
                visible: showDivider,
                child: Divider())
          ],
        ),
      ),
    );
  }
}
