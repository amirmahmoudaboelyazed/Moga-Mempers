import 'dart:convert';

FawryEnquiryBody fawryEnquiryBodyFromJson(String str) =>
    FawryEnquiryBody.fromJson(json.decode(str));

String fawryEnquiryBodyToJson(FawryEnquiryBody data) =>
    json.encode(data.toJson());

class FawryEnquiryBody {
  String? inqueryAmount;
  String? serviceId;
  String? paymentBillInfo;
  String? amount;
  String? machineSerial;
  String? VersionID;
  CardData? cardData;
  int? serviceVersion;

  FawryEnquiryBody({
    required this.inqueryAmount,
    required this.serviceId,
    required this.paymentBillInfo,
    required this.amount,
    required this.machineSerial,
    required this.VersionID,
    required this.cardData,
    required this.serviceVersion,
  });

  FawryEnquiryBody.fromJson(Map<String, dynamic> json) {
    inqueryAmount = json['InqueryAmount'];
    serviceId = json['ServiceId'];
    paymentBillInfo = json['PaymentBillInfo'];
    amount = json['Amount'];
    machineSerial = json['machineSerial'];
    VersionID = json['VersionID'];
    cardData = json['CardData'] != null
        ? new CardData.fromJson(json['CardData'])
        : null;
    serviceVersion = json["ServiceVersion"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['InqueryAmount'] = this.inqueryAmount;
    data['ServiceId'] = this.serviceId;
    data['PaymentBillInfo'] = this.paymentBillInfo;
    data['Amount'] = this.amount;
    data['machineSerial'] = this.machineSerial;
    data['VersionID'] = this.VersionID;
    if (this.cardData != null) {
      data['CardData'] = this.cardData!.toJson();
    }
    data['ServiceVersion'] = this.serviceVersion;
    return data;
  }
}

class CardData {
  String? clientIdentifier;
  String? electricityCompany;
  List<ESCFBTList>? eSCFBTList;
  String? cardMetadata;
  String? billingAcct;
  int? ServiceType;
  FawryExtraBillingAcctKey? fawryExtraBillingAcctKey;

  CardData(
      {required this.clientIdentifier,
      required this.electricityCompany,
      required this.eSCFBTList,
      required this.cardMetadata,
      required this.billingAcct,
      required this.ServiceType,
      required this.fawryExtraBillingAcctKey});

  CardData.fromJson(Map<String, dynamic> json) {
    clientIdentifier = json['ClientIdentifier'];
    electricityCompany = json['ElectrictyCompany'];
    if (json['ESCFBTList'] != null) {
      eSCFBTList = <ESCFBTList>[];
      json['ESCFBTList'].forEach((v) {
        eSCFBTList!.add(new ESCFBTList.fromJson(v));
      });
    }
    cardMetadata = json['CardMetadata'];
    billingAcct = json['BillingAcct'];
    ServiceType = json["ServiceType"];
    fawryExtraBillingAcctKey = json['fawryExtraBillingAcctKey'] != null
        ? new FawryExtraBillingAcctKey.fromJson(
            json['fawryExtraBillingAcctKey'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['ClientIdentifier'] = this.clientIdentifier;
    data['ElectrictyCompany'] = this.electricityCompany;
    if (this.eSCFBTList != null) {
      data['ESCFBTList'] = this.eSCFBTList!.map((v) => v.toJson()).toList();
    }
    data['CardMetadata'] = this.cardMetadata;
    data['BillingAcct'] = this.billingAcct;
    data['ServiceType'] = this.ServiceType;

    if (this.fawryExtraBillingAcctKey != null) {
      data['fawryExtraBillingAcctKey'] =
          this.fawryExtraBillingAcctKey!.toJson();
    }
    return data;
  }
}

class ESCFBTList {
  String? key;
  String? value;

  ESCFBTList({this.key, this.value});

  ESCFBTList.fromJson(Map<String, dynamic> json) {
    key = json['Key'];
    value = json['Value'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Key'] = this.key;
    data['Value'] = this.value;
    return data;
  }
}

class FawryExtraBillingAcctKey {
  String? key1;
  String? key2;
  String? key3;

  FawryExtraBillingAcctKey({this.key1, this.key2, this.key3});

  FawryExtraBillingAcctKey.fromJson(Map<String, dynamic> json) {
    key1 = json['Key1'];
    key2 = json['Key2'];
    key3 = json['Key3'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Key1'] = this.key1;
    data['Key2'] = this.key2;
    data['Key3'] = this.key3;
    return data;
  }
}
