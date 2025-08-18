// To parse this JSON data, do
//
//     final paymentBody = paymentBodyFromJson(jsonString);

import 'dart:convert';

import 'package:mogapayment/Model/Body/KhalesBody/KhalesEnquiryBody.dart';


KhalesPaymentBody paymentBodyFromJson(String str) => KhalesPaymentBody.fromJson(json.decode(str));

String paymentBodyToJson(KhalesPaymentBody data) => json.encode(data.toJson());

class KhalesPaymentBody {
  dynamic currentServiceProviderId;
  dynamic inqueryAmount;
  dynamic serviceId;
  String machineSerial;
  KhalesCard khalesCard;
  dynamic paymentBillInfo;
  dynamic amount;
  dynamic CardCount;
  int serviceVersion;

  KhalesPaymentBody({
    required this.currentServiceProviderId,
     this.inqueryAmount,
    required this.serviceId,
    required this.khalesCard,
    required this.machineSerial,
    required this.paymentBillInfo,
    required this.amount,
    required this.CardCount,
    required this.serviceVersion,
  });

  factory KhalesPaymentBody.fromJson(Map<String, dynamic> json) => KhalesPaymentBody(
    currentServiceProviderId: json["CurrentServiceProviderId"],
    inqueryAmount: json["InqueryAmount"],
    serviceId: json["ServiceId"],
    machineSerial: json["machineSerial"],
    khalesCard: KhalesCard.fromJson(json["KhalesElectricityCard"]),
    paymentBillInfo: json["PaymentBillInfo"],
    amount: json["Amount"],
    CardCount: json["CardCount"],
    serviceVersion: json["ServiceVersion"],
  );

  Map<String, dynamic> toJson() => {
    "CurrentServiceProviderId": currentServiceProviderId,
    "InqueryAmount": inqueryAmount,
    "ServiceId": serviceId,
    "KhalesElectricityCard": khalesCard.toJson(),
    "PaymentBillInfo": paymentBillInfo,
    "Amount": amount,
    "machineSerial": machineSerial,
    "CardCount": CardCount,
    "ServiceVersion": serviceVersion,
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


