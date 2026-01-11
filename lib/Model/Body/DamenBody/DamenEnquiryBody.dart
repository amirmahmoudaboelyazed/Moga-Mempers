// To parse this JSON data, do
//
//     final enquiryBody = enquiryBodyFromJson(jsonString);

import 'dart:convert';

DamenEnquiryBody damenEnquiryBodyFromJson(String str) => DamenEnquiryBody.fromJson(json.decode(str));

String damenEnquiryBodyToJson(DamenEnquiryBody data) => json.encode(data.toJson());

class DamenEnquiryBody {
  // int currentServiceProviderId;
  String inqueryAmount;
  String MachineSerial;
  String CardCount;
  dynamic serviceId;
  DamenCard damenCard;
  int serviceVersion;

  DamenEnquiryBody({
    // required this.currentServiceProviderId,
    required this.inqueryAmount,
    required this.MachineSerial,
    required this.CardCount,
    required this.serviceId,
    required this.damenCard,
    required this.serviceVersion,
  });

  factory DamenEnquiryBody.fromJson(Map<String, dynamic> json) => DamenEnquiryBody(
    // currentServiceProviderId: json["CurrentServiceProviderId"],
    inqueryAmount: json["InqueryAmount"],
    MachineSerial: json["MachineSerial"],
    CardCount: json["CardCount"],
    serviceId: json["ServiceId"],
    damenCard: DamenCard.fromJson(json["DAMENSMARTCARD"]),
    serviceVersion: json["ServiceVersion"],
  );

  Map<String, dynamic> toJson() => {
    // "CurrentServiceProviderId": currentServiceProviderId,
    "InqueryAmount": inqueryAmount,
    "MachineSerial": MachineSerial,
    "CardCount": CardCount,
    "ServiceId": serviceId,
    "DAMENSMARTCARD": damenCard.toJson(),
    "ServiceVersion": serviceVersion,
  };
}


class DamenCard {

  GasData gasData;

  DamenCard({
    required this.gasData,

  });

  factory DamenCard.fromJson(Map<String, dynamic> json) => DamenCard(
    gasData: json["GAS_DATA"],

  );

  Map<String, dynamic> toJson() => {
    "GAS_DATA": gasData,
  };
}

class GasData {
  String CARD_ID;
  String COMPANY_ID;
  String CARD_BUFFER;


  GasData({
    required this.CARD_ID,
    required this.COMPANY_ID,
    required this.CARD_BUFFER,
  });

  factory GasData.fromJson(Map<String, dynamic> json) => GasData(
    CARD_ID: json["CARD_ID"],
    COMPANY_ID: json["COMPANY_ID"],
    CARD_BUFFER: json["CARD_BUFFER"],
      );

  Map<String, dynamic> toJson() => {
        "CARD_ID": CARD_ID,
        "COMPANY_ID": COMPANY_ID,
        "CARD_BUFFER": CARD_BUFFER,
      };
}
