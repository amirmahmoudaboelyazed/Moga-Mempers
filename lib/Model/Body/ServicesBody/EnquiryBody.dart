// To parse this JSON data, do
//
//     final enquiryBody = enquiryBodyFromJson(jsonString);

import 'dart:convert';

EnquiryBody enquiryBodyFromJson(String str) => EnquiryBody.fromJson(json.decode(str));

String enquiryBodyToJson(EnquiryBody data) => json.encode(data.toJson());

class EnquiryBody {
  List<Fields> fields;
  int currentServiceProviderId;
  String inqueryAmount;
  String MachineSerial;
  dynamic serviceId;
  KhalesElectricityCard khalesElectricityCard;

  EnquiryBody({
    required this.fields,
    required this.currentServiceProviderId,
    required this.inqueryAmount,
    required this.MachineSerial,
    required this.serviceId,
    required this.khalesElectricityCard,
  });

  factory EnquiryBody.fromJson(Map<String, dynamic> json) => EnquiryBody(
    fields: List<Fields>.from(json["Fields"].map((x) => Fields.fromJson(x))),
    currentServiceProviderId: json["CurrentServiceProviderId"],
    inqueryAmount: json["InqueryAmount"],
    MachineSerial: json["MachineSerial"],
    serviceId: json["ServiceId"],
    khalesElectricityCard: KhalesElectricityCard.fromJson(json["KhalesElectricityCard"]),
  );

  Map<String, dynamic> toJson() => {
    "Fields": List<dynamic>.from(fields.map((x) => x.toJson())),
    "CurrentServiceProviderId": currentServiceProviderId,
    "InqueryAmount": inqueryAmount,
    "MachineSerial": MachineSerial,
    "ServiceId": serviceId,
    "KhalesElectricityCard": khalesElectricityCard.toJson(),
  };
}

class Fields {
  int id;
  String value;

  Fields({
    required this.id,
    required this.value,
  });

  factory Fields.fromJson(Map<String, dynamic> json) => Fields(
    id: json["Id"],
    value: json["Value"],
  );

  Map<String, dynamic> toJson() => {
    "Id": id,
    "Value": value,
  };
}

class KhalesElectricityCard {
  String billingAcct;
  String cardData;

  KhalesElectricityCard({
    required this.billingAcct,
    required this.cardData,
  });

  factory KhalesElectricityCard.fromJson(Map<String, dynamic> json) => KhalesElectricityCard(
    billingAcct: json["BillingAcct"],
    cardData: json["CARD_DATA"],
  );

  Map<String, dynamic> toJson() => {
    "BillingAcct": billingAcct,
    "CARD_DATA": cardData,
  };
}
