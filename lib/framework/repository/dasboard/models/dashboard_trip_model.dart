import 'dart:convert';

DashboardModel dashboardModelFromJson(String str) => DashboardModel.fromJson(json.decode(str));

String dashboardModelToJson(DashboardModel data) => json.encode(data.toJson());

class DashboardModel {
  final List<Web>? web;
  final String? message;
  final Data? data;
  final int? status;

  DashboardModel({
    this.web,
    this.message,
    this.data,
    this.status,
  });

  factory DashboardModel.fromJson(Map<String, dynamic> json) => DashboardModel(
    web: json["web"] == null ? [] : List<Web>.from(json["web"]!.map((x) => Web.fromJson(x))),
    message: json["message"],
    data: json["data"] == null ? null : Data.fromJson(json["data"]),
    status: json["status"],
  );

  Map<String, dynamic> toJson() => {
    "web": web == null ? [] : List<dynamic>.from(web!.map((x) => x.toJson())),
    "message": message,
    "data": data?.toJson(),
    "status": status,
  };
}

class Data {
  final int? totalAgentProfileCount;
  final int? activeAgentProfileCount;
  final int? deactiveAgentProfileCount;
  final int? totalClientCount;
  final int? activeClientCount;
  final int? deactiveClientCount;
  final int? totalMallCount;
  final int? activeMallCount;
  final int? deactiveMallCount;
  final int? todaysMeetingCount;

  Data({
    this.totalAgentProfileCount,
    this.activeAgentProfileCount,
    this.deactiveAgentProfileCount,
    this.totalClientCount,
    this.activeClientCount,
    this.deactiveClientCount,
    this.totalMallCount,
    this.activeMallCount,
    this.deactiveMallCount,
    this.todaysMeetingCount,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    totalAgentProfileCount: json["totalAgentProfileCount"],
    activeAgentProfileCount: json["activeAgentProfileCount"],
    deactiveAgentProfileCount: json["deactiveAgentProfileCount"],
    totalClientCount: json["totalClientCount"],
    activeClientCount: json["activeClientCount"],
    deactiveClientCount: json["deactiveClientCount"],
    totalMallCount: json["totalMallCount"],
    activeMallCount: json["activeMallCount"],
    deactiveMallCount: json["deactiveMallCount"],
    todaysMeetingCount: json["todaysMeetingCount"],
  );

  Map<String, dynamic> toJson() => {
    "totalAgentProfileCount": totalAgentProfileCount,
    "activeAgentProfileCount": activeAgentProfileCount,
    "deactiveAgentProfileCount": deactiveAgentProfileCount,
    "totalClientCount": totalClientCount,
    "activeClientCount": activeClientCount,
    "deactiveClientCount": deactiveClientCount,
    "totalMallCount": totalMallCount,
    "activeMallCount": activeMallCount,
    "deactiveMallCount": deactiveMallCount,
    "todaysMeetingCount": todaysMeetingCount,
  };
}

class Web {
  final String? tripname;
  final String? mallname;
  final String? date;
  final String? day;

  Web({
    this.tripname,
    this.mallname,
    this.date,
    this.day,
  });

  factory Web.fromJson(Map<String, dynamic> json) => Web(
    tripname: json["tripname"],
    mallname: json["mallname"],
    date: json["date"],
    day: json["day"],
  );

  Map<String, dynamic> toJson() => {
    "tripname": tripname,
    "mallname": mallname,
    "date": date,
    "day": day,
  };
}
