// To parse this JSON data, do
//
//     final getMandoubRequestedCreditResponse = getMandoubRequestedCreditResponseFromJson(jsonString);

import 'dart:convert';

GetMandoubRequestedCreditResponse getMandoubRequestedCreditResponseFromJson(String str) => GetMandoubRequestedCreditResponse.fromJson(json.decode(str));

String getMandoubRequestedCreditResponseToJson(GetMandoubRequestedCreditResponse data) => json.encode(data.toJson());

class GetMandoubRequestedCreditResponse {
  List<Datum> data;
  int code;
  String message;

  GetMandoubRequestedCreditResponse({
    required this.data,
    required this.code,
    required this.message,
  });

  factory GetMandoubRequestedCreditResponse.fromJson(Map<String, dynamic> json) => GetMandoubRequestedCreditResponse(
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
  dynamic credit;
  dynamic requestedCredit;
  dynamic colectCreditFromReseller;
  dynamic colectCredit;
  dynamic addedCreditToMandoub;
  dynamic transferCreditToReseller;

  Datum({
    required this.userCode,
    required this.fullName,
    required this.credit,
    required this.requestedCredit,
    required this.colectCreditFromReseller,
    required this.colectCredit,
    required this.addedCreditToMandoub,
    required this.transferCreditToReseller,
  });

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
    userCode: json["UserCode"],
    fullName: json["FullName"],
    credit: json["Credit"],
    requestedCredit: json["RequestedCredit"],
    colectCreditFromReseller: json["ColectCreditFromReseller"],
    colectCredit: json["ColectCredit"],
    addedCreditToMandoub: json["AddedCreditToMandoub"],
    transferCreditToReseller: json["TransferCreditToReseller"],
  );

  Map<String, dynamic> toJson() => {
    "UserCode": userCode,
    "FullName": fullName,
    "Credit": credit,
    "RequestedCredit": requestedCredit,
    "ColectCreditFromReseller": colectCreditFromReseller,
    "ColectCredit": colectCredit,
    "AddedCreditToMandoub": addedCreditToMandoub,
    "TransferCreditToReseller": transferCreditToReseller,
  };
}
