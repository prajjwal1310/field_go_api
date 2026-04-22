import 'dart:convert';

FieldAgent fieldAgentFromJson(String str) => FieldAgent.fromJson(json.decode(str));

String fieldAgentToJson(FieldAgent data) => json.encode(data.toJson());

class FieldAgent {
  List<Agent>? agent;

  FieldAgent({this.agent});

  factory FieldAgent.fromJson(Map<String, dynamic> json) =>
      FieldAgent(agent: json["agent"] == null ? [] : List<Agent>.from(json["agent"]!.map((x) => Agent.fromJson(x))));

  Map<String, dynamic> toJson() => {"agent": agent == null ? [] : List<dynamic>.from(agent!.map((x) => x.toJson()))};
}

class Agent {
  String? name;
  String? number;
  String? email;
  String? employeeType;
  String? status;
  String? speciality;

  Agent({this.name, this.number, this.email, this.employeeType, this.status, this.speciality});

  factory Agent.fromJson(Map<String, dynamic> json) => Agent(
    name: json["name"],
    number: json["number"],
    email: json["email"],
    employeeType: json["employee-type"],
    status: json["status"],
    speciality: json["speciality"],
  );

  Map<String, dynamic> toJson() => {
    "name": name,
    "number": number,
    "email": email,
    "employee-type": employeeType,
    "status": status,
    "speciality": speciality,
  };
}