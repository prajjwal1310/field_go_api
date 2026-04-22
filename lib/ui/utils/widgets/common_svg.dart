import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CommonSvg extends StatelessWidget {
  final double? width;
  final double? height;
  final String urlImage;
  final BoxFit? fit;
  final Color? color;

  const CommonSvg(this.urlImage, {super.key, this.width, this.height, this.fit, this.color});

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(urlImage, width: width, height: height, fit: fit ?? BoxFit.cover,);
  }
}
