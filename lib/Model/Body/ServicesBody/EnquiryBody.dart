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
  String CardCount;
  String VersionID;

  dynamic serviceId;
  // KhalesElectricityCard khalesElectricityCard;
  int serviceVersion;

  EnquiryBody({
    required this.fields,
    required this.currentServiceProviderId,
    required this.inqueryAmount,
    required this.MachineSerial,
    required this.CardCount,
    required this.VersionID,

    required this.serviceId,
    // required this.khalesElectricityCard,
    required this.serviceVersion,
  });

  factory EnquiryBody.fromJson(Map<String, dynamic> json) => EnquiryBody(
    fields: List<Fields>.from(json["Fields"].map((x) => Fields.fromJson(x))),
    currentServiceProviderId: json["CurrentServiceProviderId"],
    inqueryAmount: json["InqueryAmount"],
    MachineSerial: json["MachineSerial"],
    CardCount: json["CardCount"],
    VersionID: json["VersionID"],

    serviceId: json["ServiceId"],
    // khalesElectricityCard: KhalesElectricityCard.fromJson(json["KhalesElectricityCard"]),
    serviceVersion: json["ServiceVersion"],
  );

  Map<String, dynamic> toJson() => {
    "Fields": List<dynamic>.from(fields.map((x) => x.toJson())),
    "CurrentServiceProviderId": currentServiceProviderId,
    "InqueryAmount": inqueryAmount,
    "MachineSerial": MachineSerial,
    "CardCount": CardCount,
    "VersionID": VersionID,

    "ServiceId": serviceId,
    // "KhalesElectricityCard": khalesElectricityCard.toJson(),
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

/*class KhalesElectricityCard {
  String billingAcct;
  String cardData;
  String COMPANY_IDENTIFIER;

  KhalesElectricityCard({
    required this.billingAcct,
    required this.cardData,
    required this.COMPANY_IDENTIFIER,
  });

  factory KhalesElectricityCard.fromJson(Map<String, dynamic> json) => KhalesElectricityCard(
    billingAcct: json["BillingAcct"],
    cardData: json["CARD_DATA"],
    COMPANY_IDENTIFIER: json["COMPANY_IDENTIFIER"],
  );

  Map<String, dynamic> toJson() => {
    "BillingAcct": billingAcct,
    "CARD_DATA": cardData,
    "COMPANY_IDENTIFIER": COMPANY_IDENTIFIER,
  };
}*/


