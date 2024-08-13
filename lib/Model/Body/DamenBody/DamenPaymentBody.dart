// To parse this JSON data, do
//
//     final paymentBody = paymentBodyFromJson(jsonString);

import 'dart:convert';

import 'package:mogapayment/Model/Body/DamenBody/DamenEnquiryBody.dart';


DamenPaymentBody damenPaymentBodyFromJson(String str) => DamenPaymentBody.fromJson(json.decode(str));

String damenPaymentBodyToJson(DamenPaymentBody data) => json.encode(data.toJson());

class DamenPaymentBody {
  dynamic currentServiceProviderId;
  dynamic inqueryAmount;
  dynamic serviceId;
  DamenCard damenCard;
  dynamic paymentBillInfo;
  dynamic amount;
  dynamic CardCount;
  int serviceVersion;

  DamenPaymentBody({
    required this.currentServiceProviderId,
     this.inqueryAmount,
    required this.serviceId,
    required this.damenCard,
    required this.paymentBillInfo,
    required this.amount,
    required this.CardCount,
    required this.serviceVersion,
  });

  factory DamenPaymentBody.fromJson(Map<String, dynamic> json) => DamenPaymentBody(
    currentServiceProviderId: json["CurrentServiceProviderId"],
    inqueryAmount: json["InqueryAmount"],
    serviceId: json["ServiceId"],
    damenCard: DamenCard.fromJson(json["DamenElectricityCard"]),
    paymentBillInfo: json["PaymentBillInfo"],
    amount: json["Amount"],
    CardCount: json["CardCount"],
    serviceVersion: json["ServiceVersion"],
  );

  Map<String, dynamic> toJson() => {
    "CurrentServiceProviderId": currentServiceProviderId,
    "InqueryAmount": inqueryAmount,
    "ServiceId": serviceId,
    "DamenElectricityCard": damenCard.toJson(),
    "PaymentBillInfo": paymentBillInfo,
    "Amount": amount,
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


