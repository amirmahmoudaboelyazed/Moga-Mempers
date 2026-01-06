import 'dart:convert';
import 'package:mogapayment/Model/Body/CMBody/CMEnquiryBody.dart';
import 'package:mogapayment/Model/Body/FawryBody/FawryEnquiryBody.dart';

CMPaymentBody cMPaymentBodyFromJson(String str) => CMPaymentBody.fromJson(json.decode(str));

String cMPaymentBodyToJson(CMPaymentBody data) => json.encode(data.toJson());

class CMPaymentBody {
  dynamic inqueryAmount;
  dynamic serviceId;
  dynamic paymentBillInfo;
  dynamic amount;
  String machineSerial;
  int serviceVersion;
  List<Fields> fields;

  CMPaymentBody({
    this.inqueryAmount,
    required this.serviceId,
    required this.paymentBillInfo,
    required this.amount,
    required this.machineSerial,
    required this.serviceVersion,
    required this.fields,
  });

  factory CMPaymentBody.fromJson(Map<String, dynamic> json) => CMPaymentBody(

    inqueryAmount: json["InqueryAmount"],
    serviceId: json["ServiceId"],
    paymentBillInfo: json["PaymentBillInfo"],
    amount: json["Amount"],
    machineSerial: json["machineSerial"],
    serviceVersion: json["ServiceVersion"],
    fields: List<Fields>.from(json["Fields"].map((x) => Fields.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "InqueryAmount": inqueryAmount,
    "ServiceId": serviceId,
    "PaymentBillInfo": paymentBillInfo,
    "Amount": amount,
    "machineSerial": machineSerial,
    "ServiceVersion": serviceVersion,
    "Fields": List<dynamic>.from(fields.map((x) => x.toJson())),
  };
}


