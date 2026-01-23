import 'dart:convert';
/// Data : {"Id":71,"TransactionId":90,"Amount":3600.0,"ServiceCost":0.0,"Commission":0.0,"RefNumber":"","PrintServiceDetailes":[{"Key":"المبلغ","Value":"3600","IsSeperator":false},{"Key":"رقم الموبايل","Value":"01271870153","IsSeperator":false},{"Key":"****","Value":"****","IsSeperator":true}],"TransactionStatus":"قيدالفحص","UserCode":2,"FullName":"walid atia","PhoneNumber":"","ServiceName":"لحوم صدقات","DescriptionAr":"الاورمان","PoweredByAr":"CP","Date":"2022-12-14","Time":"15:37:11"}
/// Code : 200
/// Message : "عمليه ناجحه"

PrintResponse printResponseFromJson(String str) => PrintResponse.fromJson(json.decode(str));
String printResponseToJson(PrintResponse data) => json.encode(data.toJson());
class PrintResponse {
  PrintResponse({
      PrintResponseData? data,
      int? code, 
      String? message,}){
    _data = data;
    _code = code;
    _message = message;
}

  PrintResponse.fromJson(dynamic json) {
    _data = json['Data'] != null ? PrintResponseData.fromJson(json['Data']) : null;
    _code = json['Code'];
    _message = json['Message'];
  }
  PrintResponseData? _data;
  int? _code;
  String? _message;
PrintResponse copyWith({  PrintResponseData? data,
  int? code,
  String? message,
}) => PrintResponse(  data: data ?? _data,
  code: code ?? _code,
  message: message ?? _message,
);
  PrintResponseData? get data => _data;
  int? get code => _code;
  String? get message => _message;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (_data != null) {
      map['Data'] = _data?.toJson();
    }
    map['Code'] = _code;
    map['Message'] = _message;
    return map;
  }

}

/// Id : 71
/// TransactionId : 90
/// Amount : 3600.0
/// ServiceCost : 0.0
/// Commission : 0.0
/// RefNumber : ""
/// PrintServiceDetailes : [{"Key":"المبلغ","Value":"3600","IsSeperator":false},{"Key":"رقم الموبايل","Value":"01271870153","IsSeperator":false},{"Key":"****","Value":"****","IsSeperator":true}]
/// TransactionStatus : "قيدالفحص"
/// UserCode : 2
/// FullName : "walid atia"
/// PhoneNumber : ""
/// ServiceName : "لحوم صدقات"
/// DescriptionAr : "الاورمان"
/// PoweredByAr : "CP"
/// Date : "2022-12-14"
/// Time : "15:37:11"

PrintResponseData dataFromJson(String str) => PrintResponseData.fromJson(json.decode(str));
String dataToJson(PrintResponseData data) => json.encode(data.toJson());
class PrintResponseData {
  final int? id;
  final int? transactionId;
  final int? serviceId;
  final double? amount;
  final double? serviceCost;
  final double? commission;
  final String? refNumber;
  final List<PrintServiceDetails>? printServiceDetailes;
  final String? transactionStatus;
  final int? userCode;
  final String? fullName;
  final String? phoneNumber;
  final String? qrCodeValue;
  final String? serviceName;
  final String? descriptionAr;
  final String? poweredByAr;
  final String? date;
  final String? time;
  final bool? isReprintDisabled; // ✅ الجديد

  PrintResponseData({
    this.id,
    this.transactionId,
    this.serviceId,
    this.amount,
    this.serviceCost,
    this.commission,
    this.refNumber,
    this.printServiceDetailes,
    this.transactionStatus,
    this.userCode,
    this.fullName,
    this.phoneNumber,
    this.qrCodeValue,
    this.serviceName,
    this.descriptionAr,
    this.poweredByAr,
    this.date,
    this.time,
    this.isReprintDisabled, // ✅
  });

  factory PrintResponseData.fromJson(Map<String, dynamic> json) {
    return PrintResponseData(
      id: json['Id'],
      serviceId: json['serviceId'],
      transactionId: json['TransactionId'],
      amount: (json['Amount'] as num?)?.toDouble(),
      serviceCost: (json['ServiceCost'] as num?)?.toDouble(),
      commission: (json['Commission'] as num?)?.toDouble(),
      refNumber: json['RefNumber'],
      printServiceDetailes: json['PrintServiceDetailes'] != null
          ? (json['PrintServiceDetailes'] as List)
          .map((e) => PrintServiceDetails.fromJson(e))
          .toList()
          : null,
      transactionStatus: json['TransactionStatus'],
      userCode: json['UserCode'],
      fullName: json['FullName'],
      phoneNumber: json['PhoneNumber'],
      qrCodeValue: json['QRCodeValue'],
      serviceName: json['ServiceName'],
      descriptionAr: json['DescriptionAr'],
      poweredByAr: json['PoweredByAr'],
      date: json['Date'],
      time: json['Time'],
      isReprintDisabled: json['IsReprintDisabled'], // ✅
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'Id': id,
      'serviceId': serviceId,
      'TransactionId': transactionId,
      'Amount': amount,
      'ServiceCost': serviceCost,
      'Commission': commission,
      'RefNumber': refNumber,
      'PrintServiceDetailes':
      printServiceDetailes?.map((e) => e.toJson()).toList(),
      'TransactionStatus': transactionStatus,
      'UserCode': userCode,
      'FullName': fullName,
      'PhoneNumber': phoneNumber,
      'QRCodeValue': qrCodeValue,
      'ServiceName': serviceName,
      'DescriptionAr': descriptionAr,
      'PoweredByAr': poweredByAr,
      'Date': date,
      'Time': time,
      'IsReprintDisabled': isReprintDisabled, // ✅
    };
  }
}


/// Key : "المبلغ"
/// Value : "3600"
/// IsSeperator : false

PrintServiceDetails printServiceDetailesFromJson(String str) => PrintServiceDetails.fromJson(json.decode(str));
String printServiceDetailesToJson(PrintServiceDetails data) => json.encode(data.toJson());
class PrintServiceDetails {
  final String? key;
  final String? value;
  final bool? isSeperator;

  PrintServiceDetails({
    this.key,
    this.value,
    this.isSeperator,
  });

  factory PrintServiceDetails.fromJson(Map<String, dynamic> json) {
    return PrintServiceDetails(
      key: json['Key'],
      value: json['Value'],
      isSeperator: json['IsSeperator'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'Key': key,
      'Value': value,
      'IsSeperator': isSeperator,
    };
  }
}