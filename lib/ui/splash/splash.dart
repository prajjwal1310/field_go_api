import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:field_go_api/ui/splash/mobile/splash_mobile.dart';
import 'package:field_go_api/ui/splash/web/splash_web.dart';

class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {
  @override
  Widget build(BuildContext context) {
    return kIsWeb ? SplashWeb() : SplashMobile();
  }
}