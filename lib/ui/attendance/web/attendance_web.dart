import 'package:flutter/material.dart';
import 'package:field_go_api/ui/base/base_web/base_web.dart';

class AttendanceWeb extends StatefulWidget {
  const AttendanceWeb({super.key});

  @override
  State<AttendanceWeb> createState() => _AttendanceWebState();
}

class _AttendanceWebState extends State<AttendanceWeb> {
  @override
  Widget build(BuildContext context) {
    return BaseWeb(body: Center(child: Text("Attendance")));
  }
}
