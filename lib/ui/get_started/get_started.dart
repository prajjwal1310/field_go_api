import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:field_go_api/ui/get_started/mobile/get_started_mobile.dart';
import 'package:field_go_api/ui/get_started//web/get_started_web.dart';

class GetStarted extends StatelessWidget {
  const GetStarted({super.key});

  @override
  Widget build(BuildContext context) {
    return kIsWeb? GetStartedWeb() : GetStartedMobile();
  }
}
