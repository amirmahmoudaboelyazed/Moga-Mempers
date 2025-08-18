// To parse this JSON data, do
//
//     final paymentBody = paymentBodyFromJson(jsonString);

import 'dart:convert';
import 'package:mogapayment/Model/Body/FawryBody/FawryEnquiryBody.dart';


FawryPaymentBody fawryPaymentBodyFromJson(String str) => FawryPaymentBody.fromJson(json.decode(str));

String fawryPaymentBodyToJson(FawryPaymentBody data) => json.encode(data.toJson());

class FawryPaymentBody {
  dynamic inqueryAmount;
  dynamic serviceId;
  CardData cardData;
  dynamic paymentBillInfo;
  dynamic amount;
  String machineSerial;
  int serviceVersion;

  FawryPaymentBody({
    this.inqueryAmount,
    required this.serviceId,
    required this.cardData,
    required this.paymentBillInfo,
    required this.amount,
    required this.machineSerial,
    required this.serviceVersion,
  });

  factory FawryPaymentBody.fromJson(Map<String, dynamic> json) => FawryPaymentBody(
    inqueryAmount: json["InqueryAmount"],
    serviceId: json["ServiceId"],
    cardData: CardData.fromJson(json["CardData"]),
    paymentBillInfo: json["PaymentBillInfo"],
    amount: json["Amount"],
    machineSerial: json["machineSerial"],
    serviceVersion: json["ServiceVersion"],
  );

  Map<String, dynamic> toJson() => {
    "InqueryAmount": inqueryAmount,
    "ServiceId": serviceId,
    "CardData": cardData.toJson(),
    "PaymentBillInfo": paymentBillInfo,
    "Amount": amount,
    "machineSerial": machineSerial,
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


