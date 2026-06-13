import 'dart:convert';

CMEnquiryBody cMEnquiryBodyFromJson(String str) => CMEnquiryBody.fromJson(json.decode(str));

String cMEnquiryBodyToJson(CMEnquiryBody data) => json.encode(data.toJson());

class CMEnquiryBody {
  List<Fields> fields;
  // int currentServiceProviderId;
  String inqueryAmount;
  String MachineSerial;
  String CardCount;
  String VersionID;
  dynamic serviceId;
  int serviceVersion;

  CMEnquiryBody({
    required this.fields,
    // required this.currentServiceProviderId,
    required this.inqueryAmount,
    required this.MachineSerial,
    required this.CardCount,
    required this.VersionID,
    required this.serviceId,
    required this.serviceVersion,
  });

  factory CMEnquiryBody.fromJson(Map<String, dynamic> json) => CMEnquiryBody(
    fields: List<Fields>.from(json["Fields"].map((x) => Fields.fromJson(x))),
    // currentServiceProviderId: json["CurrentServiceProviderId"],
    inqueryAmount: json["InqueryAmount"],
    MachineSerial: json["MachineSerial"],
    CardCount: json["CardCount"],
    VersionID: json["VersionID"],
    serviceId: json["ServiceId"],
    serviceVersion: json["ServiceVersion"],
  );

  Map<String, dynamic> toJson() => {
    "Fields": List<dynamic>.from(fields.map((x) => x.toJson())),
    // "CurrentServiceProviderId": currentServiceProviderId,
    "InqueryAmount": inqueryAmount,
    "MachineSerial": MachineSerial,
    "CardCount": CardCount,
    "VersionID": VersionID,
    "ServiceId": serviceId,
    "ServiceVersion": serviceVersion,
  };
}

class Fields {
  String key;
  String value;

  Fields({
    required this.key,
    required this.value,
  });

  factory Fields.fromJson(Map<String, dynamic> json) => Fields(
    key: json["Key"],
    value: json["Value"],
  );

  Map<String, dynamic> toJson() => {
    "Key": key,
    "Value": value,
  };
}


