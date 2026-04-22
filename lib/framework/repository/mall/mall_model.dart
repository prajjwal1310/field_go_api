import 'dart:convert';

Mall mallFromJson(String str) => Mall.fromJson(json.decode(str));

String mallToJson(Mall data) => json.encode(data.toJson());

class Mall {
  List<MallElement>? malls;

  Mall({this.malls});

  factory Mall.fromJson(Map<String, dynamic> json) => Mall(
    malls: json["malls"] == null ? [] : List<MallElement>.from(json["malls"]!.map((x) => MallElement.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {"malls": malls == null ? [] : List<dynamic>.from(malls!.map((x) => x.toJson()))};
}

class MallElement {
  String? name;
  String? address;
  bool? status;
  String? mallAddress;

  MallElement({this.name, this.address, this.status, this.mallAddress});

  factory MallElement.fromJson(Map<String, dynamic> json) =>
      MallElement(name: json["name"], address: json["address"], status: json["status"], mallAddress: json["address "]);

  Map<String, dynamic> toJson() => {"name": name, "address": address, "status": status, "address ": mallAddress};
}