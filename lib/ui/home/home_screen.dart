import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:field_go_api/ui/home/mobile/home_mobile.dart';
import 'package:field_go_api/ui/home/web/home_web.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return kIsWeb? HomeWeb() : HomeMobile();
  }
}
