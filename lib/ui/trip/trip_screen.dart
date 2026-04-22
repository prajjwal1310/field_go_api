import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:field_go_api/ui/trip/mobile/trip_mobile.dart';
import 'package:field_go_api/ui/trip/web/trip_web.dart';

class TripScreen extends StatelessWidget {
  const TripScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return kIsWeb? TripWeb() : TripMobile();
  }
}
