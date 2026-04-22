import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:field_go_api/ui/auth/mobile/auth_mobile.dart';
import 'package:field_go_api/ui/auth/web/auth_web.dart';

class AuthScreen extends StatelessWidget {
  const AuthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return kIsWeb? AuthWeb() : AuthMobile();
  }
}
