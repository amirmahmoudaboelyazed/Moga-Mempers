// To parse this JSON data, do
//
//     final paymentBody = paymentBodyFromJson(jsonString);

import 'dart:convert';

import 'package:mogapayment/Model/Body/ServicesBody/EnquiryBody.dart';

PaymentBody paymentBodyFromJson(String str) => PaymentBody.fromJson(json.decode(str));

String paymentBodyToJson(PaymentBody data) => json.encode(data.toJson());

class PaymentBody {
  List<Fields> fields;
  dynamic currentServiceProviderId;
  dynamic inqueryAmount;
  dynamic serviceId;
  // KhalesElectricityCard khalesElectricityCard;
  dynamic paymentBillInfo;
  dynamic amount;
  dynamic CardCount;
  int serviceVersion;
  List<String> billRefNumber;
  // String ReferenceNo;

  PaymentBody({
    required this.fields,
    required this.currentServiceProviderId,
     this.inqueryAmount,
    required this.serviceId,
    // required this.khalesElectricityCard,
    required this.paymentBillInfo,
    required this.amount,
    required this.CardCount,
    required this.serviceVersion,
    required this.billRefNumber,
    // required this.ReferenceNo,

  });

  factory PaymentBody.fromJson(Map<String, dynamic> json) => PaymentBody(
    fields: List<Fields>.from(json["Fields"].map((x) => Fields.fromJson(x))),
    currentServiceProviderId: json["CurrentServiceProviderId"],
    inqueryAmount: json["InqueryAmount"],
    serviceId: json["ServiceId"],
    // khalesElectricityCard: KhalesElectricityCard.fromJson(json["KhalesElectricityCard"]),
    paymentBillInfo: json["PaymentBillInfo"],
    amount: json["Amount"],
    CardCount: json["CardCount"],
    serviceVersion: json["ServiceVersion"],
    billRefNumber: List<String>.from(json['BillRefNumber'] ?? []),
    // ReferenceNo: json["ReferenceNo"],
  );

  Map<String, dynamic> toJson() => {
    "Fields": List<dynamic>.from(fields.map((x) => x.toJson())),
    "CurrentServiceProviderId": currentServiceProviderId,
    "InqueryAmount": inqueryAmount,
    "ServiceId": serviceId,
    // "KhalesElectricityCard": khalesElectricityCard.toJson(),
    "PaymentBillInfo": paymentBillInfo,
    "Amount": amount,
    "CardCount": CardCount,
    "ServiceVersion": serviceVersion,
    'BillRefNumber': billRefNumber,
    // "ReferenceNo": ReferenceNo,
  };
}

class Fields {
  // int id;
  String key;
  String value;

  Fields({
    // required this.id,
    required this.key,
    required this.value,
  });

  factory Fields.fromJson(Map<String, dynamic> json) => Fields(
    // id: json["Id"],
    key: json["Key"],
    value: json["Value"],
  );

  Map<String, dynamic> toJson() => {
    // "Id": id,
    "Key": key,
    "Value": value,
  };
}


