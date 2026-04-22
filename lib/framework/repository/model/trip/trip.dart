// To parse this JSON data, do
//
//     final welcome = welcomeFromJson(jsonString);

import 'dart:convert';

Welcome welcomeFromJson(String str) => Welcome.fromJson(json.decode(str));

String welcomeToJson(Welcome data) => json.encode(data.toJson());

class Welcome {
  List<Trip>? trip;

  Welcome({
    this.trip,
  });

  factory Welcome.fromJson(Map<String, dynamic> json) => Welcome(
    trip: json["trip"] == null ? [] : List<Trip>.from(json["trip"]!.map((x) => Trip.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "trip": trip == null ? [] : List<dynamic>.from(trip!.map((x) => x.toJson())),
  };
}

class Trip {
  String? tripName;
  String? mallName;
  String? tripType;
  String? tripStatus;
  String? mallLocationUrl;
  String? fieldAgentName;
  String? fromDate;
  String? toDate;

  Trip({
    this.tripName,
    this.mallName,
    this.tripType,
    this.tripStatus,
    this.mallLocationUrl,
    this.fieldAgentName,
    this.fromDate,
    this.toDate,
  });

  factory Trip.fromJson(Map<String, dynamic> json) => Trip(
    tripName: json["trip_name"],
    mallName: json["mall_name"],
    tripType: json["trip_type"],
    tripStatus: json["trip_status"],
    mallLocationUrl: json["mall_location_url"],
    fieldAgentName: json["field_agent_name"],
    fromDate: json["from_date"],
    toDate: json["to_date"],
  );

  Map<String, dynamic> toJson() => {
    "trip_name": tripName,
    "mall_name": mallName,
    "trip_type": tripType,
    "trip_status": tripStatus,
    "mall_location_url": mallLocationUrl,
    "field_agent_name": fieldAgentName,
    "from_date": fromDate,
    "to_date": toDate,
  };
}
