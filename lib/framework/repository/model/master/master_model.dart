import 'dart:convert';

Master masterFromJson(String str) => Master.fromJson(json.decode(str));

String masterToJson(Master data) => json.encode(data.toJson());

class Master {
  List<Country>? country;
  List<States>? state;
  List<City>? city;
  List<ExpenseCategory>? expenseCategory;
  List<Speciality>? speciality;
  List<EmployeeType>? employeeType;

  Master({this.country, this.state, this.city, this.expenseCategory, this.speciality, this.employeeType});

  factory Master.fromJson(Map<String, dynamic> json) => Master(
    country: json["country"] == null ? [] : List<Country>.from(json["country"]!.map((x) => Country.fromJson(x))),
    state: json["state"] == null ? [] : List<States>.from(json["state"]!.map((x) => States.fromJson(x))),
    city: json["city"] == null ? [] : List<City>.from(json["city"]!.map((x) => City.fromJson(x))),
    expenseCategory: json["expense_category"] == null
        ? []
        : List<ExpenseCategory>.from(json["expense_category"]!.map((x) => ExpenseCategory.fromJson(x))),
    speciality: json["speciality"] == null
        ? []
        : List<Speciality>.from(json["speciality"]!.map((x) => Speciality.fromJson(x))),
    employeeType: json["employee_type"] == null
        ? []
        : List<EmployeeType>.from(json["employee_type"]!.map((x) => EmployeeType.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "country": country == null ? [] : List<dynamic>.from(country!.map((x) => x.toJson())),
    "state": state == null ? [] : List<dynamic>.from(state!.map((x) => x.toJson())),
    "city": city == null ? [] : List<dynamic>.from(city!.map((x) => x.toJson())),
    "expense_category": expenseCategory == null ? [] : List<dynamic>.from(expenseCategory!.map((x) => x.toJson())),
    "speciality": speciality == null ? [] : List<dynamic>.from(speciality!.map((x) => x.toJson())),
    "employee_type": employeeType == null ? [] : List<dynamic>.from(employeeType!.map((x) => x.toJson())),
  };
}

class City {
  int? cityId;
  String? cityName;
  bool? status;
  int? stateIndex;
  int? countryIndex;

  City({this.cityId, this.cityName, this.status, this.stateIndex, this.countryIndex});

  factory City.fromJson(Map<String, dynamic> json) => City(
    cityId: json["city_id"],
    cityName: json["city_name"],
    status: json["status"],
    stateIndex: json["state_index"],
    countryIndex: json["country_index"],
  );

  Map<String, dynamic> toJson() => {
    "city_id": cityId,
    "city_name": cityName,
    "status": status,
    "state_index": stateIndex,
    "country_index": countryIndex,
  };
}

class Country {
  int? countryId;
  String? countryName;
  bool? status;

  Country({this.countryId, this.countryName, this.status});

  factory Country.fromJson(Map<String, dynamic> json) =>
      Country(countryId: json["country_id"], countryName: json["country_name"], status: json["status"]);

  Map<String, dynamic> toJson() => {"country_id": countryId, "country_name": countryName, "status": status};
}

class EmployeeType {
  int? employeeTypeId;
  String? employeeType;
  bool? canBeInTrip;
  bool? status;

  EmployeeType({this.employeeTypeId, this.employeeType, this.canBeInTrip, this.status});

  factory EmployeeType.fromJson(Map<String, dynamic> json) => EmployeeType(
    employeeTypeId: json["employee_type_id"],
    employeeType: json["employee_type"],
    canBeInTrip: json["can_be_in_trip"],
    status: json["status"],
  );

  Map<String, dynamic> toJson() => {
    "employee_type_id": employeeTypeId,
    "employee_type": employeeType,
    "can_be_in_trip": canBeInTrip,
    "status": status,
  };
}

class ExpenseCategory {
  int? expenseCategoryId;
  String? expenseCategory;
  bool? photoRequired;
  bool? status;

  ExpenseCategory({this.expenseCategoryId, this.expenseCategory, this.photoRequired, this.status});

  factory ExpenseCategory.fromJson(Map<String, dynamic> json) => ExpenseCategory(
    expenseCategoryId: json["expense_category_id"],
    expenseCategory: json["expense_category"],
    photoRequired: json["photo_required"],
    status: json["status"],
  );

  Map<String, dynamic> toJson() => {
    "expense_category_id": expenseCategoryId,
    "expense_category": expenseCategory,
    "photo_required": photoRequired,
    "status": status,
  };
}

class Speciality {
  int? specialityId;
  String? specialityName;
  bool? status;

  Speciality({this.specialityId, this.specialityName, this.status});

  factory Speciality.fromJson(Map<String, dynamic> json) =>
      Speciality(specialityId: json["speciality_id"], specialityName: json["speciality_name"], status: json["status"]);

  Map<String, dynamic> toJson() => {"speciality_id": specialityId, "speciality_name": specialityName, "status": status};
}

class States {
  int? stateId;
  String? stateName;
  bool? status;
  int? countryId;

  States({this.stateId, this.stateName, this.status, this.countryId});

  factory States.fromJson(Map<String, dynamic> json) => States(
    stateId: json["state_id"],
    stateName: json["state_name"],
    status: json["status"],
    countryId: json["country_id"],
  );

  Map<String, dynamic> toJson() => {
    "state_id": stateId,
    "state_name": stateName,
    "status": status,
    "country_id": countryId,
  };
}