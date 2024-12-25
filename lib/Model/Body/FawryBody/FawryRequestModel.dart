import 'dart:convert';

FawryRequestModel fawryRequestModelFromJson(String str) =>
    FawryRequestModel.fromJson(json.decode(str));

String damenEnquiryBodyToJson(FawryRequestModel data) =>
    json.encode(data.toJson());

class FawryRequestModel {
  String? inqueryAmount;
  String? serviceId;
  String? paymentBillInfo;
  String? amount;
  CardData? cardData;
  int? serviceVersion;

  FawryRequestModel({
    required this.inqueryAmount,
    required this.serviceId,
    required this.paymentBillInfo,
    required this.amount,
    required this.cardData,
    required this.serviceVersion,
  });

  FawryRequestModel.fromJson(Map<String, dynamic> json) {
    inqueryAmount = json['InqueryAmount'];
    serviceId = json['ServiceId'];
    paymentBillInfo = json['PaymentBillInfo'];
    amount = json['Amount'];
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
    if (this.cardData != null) {
      data['CardData'] = this.cardData!.toJson();
    }
    data['ServiceVersion'] = this.serviceVersion;
    return data;
  }
}

class CardData {
  String? clientIdentifier;
  String? electrictyCompany;
  List<ESCFBTList>? eSCFBTList;
  String? cardMetadata;
  String? billingAcct;
  FawryExtraBillingAcctKey? fawryExtraBillingAcctKey;

  CardData(
      {required this.clientIdentifier,
      required this.electrictyCompany,
      required this.eSCFBTList,
      required this.cardMetadata,
      required this.billingAcct,
      required this.fawryExtraBillingAcctKey});

  CardData.fromJson(Map<String, dynamic> json) {
    clientIdentifier = json['ClientIdentifier'];
    electrictyCompany = json['ElectrictyCompany'];
    if (json['ESCFBTList'] != null) {
      eSCFBTList = <ESCFBTList>[];
      json['ESCFBTList'].forEach((v) {
        eSCFBTList!.add(new ESCFBTList.fromJson(v));
      });
    }
    cardMetadata = json['CardMetadata'];
    billingAcct = json['BillingAcct'];
    fawryExtraBillingAcctKey = json['fawryExtraBillingAcctKey'] != null
        ? new FawryExtraBillingAcctKey.fromJson(
            json['fawryExtraBillingAcctKey'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['ClientIdentifier'] = this.clientIdentifier;
    data['ElectrictyCompany'] = this.electrictyCompany;
    if (this.eSCFBTList != null) {
      data['ESCFBTList'] = this.eSCFBTList!.map((v) => v.toJson()).toList();
    }
    data['CardMetadata'] = this.cardMetadata;
    data['BillingAcct'] = this.billingAcct;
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
