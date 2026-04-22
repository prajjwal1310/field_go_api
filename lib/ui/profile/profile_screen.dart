import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:field_go_api/ui/profile/mobile/profile_mobile.dart';
import 'package:field_go_api/ui/profile/web/profile_web.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return kIsWeb? ProfileWeb() : ProfileMobile();
  }
}
