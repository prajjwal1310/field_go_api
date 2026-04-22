import 'package:flutter/material.dart';
import 'package:field_go_api/ui/base/base_web/base_web.dart';

class TripWeb extends StatefulWidget {
  const TripWeb({super.key});

  @override
  State<TripWeb> createState() => _TripWebState();
}

class _TripWebState extends State<TripWeb> {
  @override
  Widget build(BuildContext context) {
    return BaseWeb(body: Center(child: Text("Trip")));
  }
}
