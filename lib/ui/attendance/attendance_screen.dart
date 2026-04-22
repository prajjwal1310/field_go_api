import 'package:field_go_api/ui/attendance/web/attendance_web.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:field_go_api/ui/attendance/mobile/attendance_mobile.dart';
import 'package:field_go_api/ui/attendance/web/attendance_web.dart';

class AttendanceScreen extends StatefulWidget {
  const AttendanceScreen({super.key});

  @override
  State<AttendanceScreen> createState() => _AttendanceScreenState();
}

class _AttendanceScreenState extends State<AttendanceScreen> {
  @override
  Widget build(BuildContext context) {
    return kIsWeb ? AttendanceWeb() : AttendanceMobile();
  }
}
