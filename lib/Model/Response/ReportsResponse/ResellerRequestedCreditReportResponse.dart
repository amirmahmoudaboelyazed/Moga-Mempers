// To parse this JSON data, do
//
//     final resellerRequestedCreditReportResponse = resellerRequestedCreditReportResponseFromJson(jsonString);

import 'dart:convert';

ResellerRequestedCreditReportResponse resellerRequestedCreditReportResponseFromJson(String str) => ResellerRequestedCreditReportResponse.fromJson(json.decode(str));

String resellerRequestedCreditReportResponseToJson(ResellerRequestedCreditReportResponse data) => json.encode(data.toJson());

class ResellerRequestedCreditReportResponse {
  List<Datum> data;
  int code;
  String message;

  ResellerRequestedCreditReportResponse({
    required this.data,
    required this.code,
    required this.message,
  });

  factory ResellerRequestedCreditReportResponse.fromJson(Map<String, dynamic> json) => ResellerRequestedCreditReportResponse(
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
  int userCode;
  String fullName;
  dynamic requestedCredit;
  dynamic transferCreditToReseller;
  dynamic colectCreditFromReseller;

  Datum({
    required this.userCode,
    required this.fullName,
    required this.requestedCredit,
    required this.transferCreditToReseller,
    required this.colectCreditFromReseller,
  });

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
    userCode: json["UserCode"],
    fullName: json["FullName"],
    requestedCredit: json["RequestedCredit"],
    transferCreditToReseller: json["TransferCreditToReseller"],
    colectCreditFromReseller: json["ColectCreditFromReseller"],
  );

  Map<String, dynamic> toJson() => {
    "UserCode": userCode,
    "FullName": fullName,
    "RequestedCredit": requestedCredit,
    "TransferCreditToReseller": transferCreditToReseller,
    "ColectCreditFromReseller": colectCreditFromReseller,
  };
}
