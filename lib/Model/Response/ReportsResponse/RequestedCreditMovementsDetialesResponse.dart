// To parse this JSON data, do
//
//     final requestedCreditMovementsDetialesResponse = requestedCreditMovementsDetialesResponseFromJson(jsonString);

import 'dart:convert';

RequestedCreditMovementsDetialesResponse requestedCreditMovementsDetialesResponseFromJson(String str) => RequestedCreditMovementsDetialesResponse.fromJson(json.decode(str));

String requestedCreditMovementsDetialesResponseToJson(RequestedCreditMovementsDetialesResponse data) => json.encode(data.toJson());

class RequestedCreditMovementsDetialesResponse {
  List<Datum> data;
  int code;
  String message;

  RequestedCreditMovementsDetialesResponse({
    required this.data,
    required this.code,
    required this.message,
  });

  factory RequestedCreditMovementsDetialesResponse.fromJson(Map<String, dynamic> json) => RequestedCreditMovementsDetialesResponse(
    data: List<Datum>.from(json["Data"].map((x) => Datum.fromJson(x))),
    code: json["Code"],
    message: json["Message"],
  );

  Map<String, dynamic> toJson() => {
    "Data": List<dynamic>.from(data.map((x) => x.toJson())),
    "Code": code,
    "Message": message,
  };
}

class Datum {
  int id;
  int userCode;
  String fullName;
  dynamic credit;
  dynamic requestedCredit;
  DateTime date;
  String time;
  String paymentNotes;
  String requestedCreditStatus;
  dynamic amount;

  Datum({
    required this.id,
    required this.userCode,
    required this.fullName,
    required this.credit,
    required this.requestedCredit,
    required this.date,
    required this.time,
    required this.paymentNotes,
    required this.requestedCreditStatus,
    required this.amount,
  });

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
    id: json["Id"],
    userCode: json["UserCode"],
    fullName: json["FullName"],
    credit: json["Credit"],
    requestedCredit: json["RequestedCredit"],
    date: DateTime.parse(json["Date"]),
    time: json["Time"],
    paymentNotes: json["PaymentNotes"],
    requestedCreditStatus: json["RequestedCreditStatus"],
    amount: json["Amount"],
  );

  Map<String, dynamic> toJson() => {
    "Id": id,
    "UserCode": userCode,
    "FullName": fullName,
    "Credit": credit,
    "RequestedCredit": requestedCredit,
    "Date": "${date.year.toString().padLeft(4, '0')}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}",
    "Time": time,
    "PaymentNotes": paymentNotes,
    "RequestedCreditStatus": requestedCreditStatus,
    "Amount": amount,
  };
}
