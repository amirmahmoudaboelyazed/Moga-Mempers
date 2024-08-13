// To parse this JSON data, do
//
//     final enquiryBody = enquiryBodyFromJson(jsonString);

import 'dart:convert';

KhalesEnquiryBody khalesEnquiryBodyFromJson(String str) => KhalesEnquiryBody.fromJson(json.decode(str));

String khalesEnquiryBodyToJson(KhalesEnquiryBody data) => json.encode(data.toJson());

class KhalesEnquiryBody {
  int currentServiceProviderId;
  String inqueryAmount;
  String MachineSerial;
  String CardCount;
  dynamic serviceId;
  KhalesCard khalesCard;
  int serviceVersion;

  KhalesEnquiryBody({
    required this.currentServiceProviderId,
    required this.inqueryAmount,
    required this.MachineSerial,
    required this.CardCount,
    required this.serviceId,
    required this.khalesCard,
    required this.serviceVersion,
  });

  factory KhalesEnquiryBody.fromJson(Map<String, dynamic> json) => KhalesEnquiryBody(
    currentServiceProviderId: json["CurrentServiceProviderId"],
    inqueryAmount: json["InqueryAmount"],
    MachineSerial: json["MachineSerial"],
    CardCount: json["CardCount"],
    serviceId: json["ServiceId"],
    khalesCard: KhalesCard.fromJson(json["KhalesElectricityCard"]),
    serviceVersion: json["ServiceVersion"],
  );

  Map<String, dynamic> toJson() => {
    "CurrentServiceProviderId": currentServiceProviderId,
    "InqueryAmount": inqueryAmount,
    "MachineSerial": MachineSerial,
    "CardCount": CardCount,
    "ServiceId": serviceId,
    "KhalesElectricityCard": khalesCard.toJson(),
    "ServiceVersion": serviceVersion,
  };
}

class KhalesCard {
  String billingAcct;
  String cardData;
  String COMPANY_IDENTIFIER;

  KhalesCard({
    required this.billingAcct,
    required this.cardData,
    required this.COMPANY_IDENTIFIER,
  });

  factory KhalesCard.fromJson(Map<String, dynamic> json) => KhalesCard(
    billingAcct: json["BillingAcct"],
    cardData: json["CARD_DATA"],
    COMPANY_IDENTIFIER: json["COMPANY_IDENTIFIER"],
  );

  Map<String, dynamic> toJson() => {
    "BillingAcct": billingAcct,
    "CARD_DATA": cardData,
    "COMPANY_IDENTIFIER": COMPANY_IDENTIFIER,
  };
}
