// To parse this JSON data, do
//
//     final expenseModel = expenseModelFromJson(jsonString);

import 'dart:convert';

ExpenseModel expenseModelFromJson(String str) => ExpenseModel.fromJson(json.decode(str));

String expenseModelToJson(ExpenseModel data) => json.encode(data.toJson());

class ExpenseModel {
  List<Expense>? expense;

  ExpenseModel({
    this.expense,
  });

  factory ExpenseModel.fromJson(Map<String, dynamic> json) => ExpenseModel(
    expense: json["expense"] == null ? [] : List<Expense>.from(json["expense"]!.map((x) => Expense.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "expense": expense == null ? [] : List<dynamic>.from(expense!.map((x) => x.toJson())),
  };
}

class Expense {
  String? tripName;
  String? expenseDate;
  String? status;

  Expense({
    this.tripName,
    this.expenseDate,
    this.status,
  });

  factory Expense.fromJson(Map<String, dynamic> json) => Expense(
    tripName: json["trip_name"],
    expenseDate: json["expense_date"],
    status: json["status"],
  );

  Map<String, dynamic> toJson() => {
    "trip_name": tripName,
    "expense_date": expenseDate,
    "status": status,
  };
}
