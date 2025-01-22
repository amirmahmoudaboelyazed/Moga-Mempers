
import 'dart:convert';
BillsReportsNewResponse billsReportsResponseFromJson(String str) => BillsReportsNewResponse.fromJson(json.decode(str));
String billsReportsResponseToJson(BillsReportsNewResponse data) => json.encode(data.toJson());
class BillsReportsNewResponse {
  Data? data;
  int? code;
  String? message;

  BillsReportsNewResponse({this.data, this.code, this.message});

  BillsReportsNewResponse.fromJson(Map<String, dynamic> json) {
    data = json['Data'] != null ? new Data.fromJson(json['Data']) : null;
    code = json['Code'];
    message = json['Message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.data != null) {
      data['Data'] = this.data!.toJson();
    }
    data['Code'] = this.code;
    data['Message'] = this.message;
    return data;
  }
}

class Data {
  List<BillData>? data;
  int? recordsFiltered;
  int? recordsTotal;

  Data({this.data, this.recordsFiltered, this.recordsTotal});

  Data.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <BillData>[];
      json['data'].forEach((v) {
        data!.add(new BillData.fromJson(v));
      });
    }
    recordsFiltered = json['recordsFiltered'];
    recordsTotal = json['recordsTotal'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['recordsFiltered'] = this.recordsFiltered;
    data['recordsTotal'] = this.recordsTotal;
    return data;
  }
}

class BillData {
  int? id;
  int? transactionId;
  double? amount;
  int? serviceCost;
  double? commission;
  String? refNumber;
  List<PrintServiceDetails>? printServiceDetailes;
  Null? printServiceDetailesjson;
  Null? parentId;
  bool? isReversed;
  String? transactionStatus;
  int? userCode;
  String? shopName;
  String? fullName;
  String? phoneNumber;
  String? serviceName;
  String? date;
  String? time;
  String? printWebTransactionId;
  Null? providerName;
  String? categoryName;
  String? serviceProviderName;
  String? paymentNotes;
  bool? allowReversalCredit;
  String? paymentServiceProviderTransactionId;
  String? reversalName;
  String? mandoubName;
  String? mandoubCode;
  double? billTotal;
  bool? isCurrentUserReserved;
  bool? allowEditRefNumber;
  String? acceptedName;
  int? totalRows;
  double? totalAmounts;

  BillData(
      {this.id,
        this.transactionId,
        this.amount,
        this.serviceCost,
        this.commission,
        this.refNumber,
        this.printServiceDetailes,
        this.printServiceDetailesjson,
        this.parentId,
        this.isReversed,
        this.transactionStatus,
        this.userCode,
        this.shopName,
        this.fullName,
        this.phoneNumber,
        this.serviceName,
        this.date,
        this.time,
        this.printWebTransactionId,
        this.providerName,
        this.categoryName,
        this.serviceProviderName,
        this.paymentNotes,
        this.allowReversalCredit,
        this.paymentServiceProviderTransactionId,
        this.reversalName,
        this.mandoubName,
        this.mandoubCode,
        this.billTotal,
        this.isCurrentUserReserved,
        this.allowEditRefNumber,
        this.acceptedName,
        this.totalRows,
        this.totalAmounts});

  BillData.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    transactionId = json['TransactionId'];
    amount = json['Amount'];
    serviceCost = json['ServiceCost'];
    commission = json['Commission'];
    refNumber = json['RefNumber'];
    if (json['PrintServiceDetailes'] != null) {
      printServiceDetailes = <PrintServiceDetails>[];
      json['PrintServiceDetailes'].forEach((v) {
        printServiceDetailes!.add(PrintServiceDetails.fromJson(v));
      });
    }
    printServiceDetailesjson = json['PrintServiceDetailesjson'];
    parentId = json['ParentId'];
    isReversed = json['IsReversed'];
    transactionStatus = json['TransactionStatus'];
    userCode = json['UserCode'];
    shopName = json['ShopName'];
    fullName = json['FullName'];
    phoneNumber = json['PhoneNumber'];
    serviceName = json['ServiceName'];
    date = json['Date'];
    time = json['Time'];
    printWebTransactionId = json['PrintWebTransactionId'];
    providerName = json['ProviderName'];
    categoryName = json['CategoryName'];
    serviceProviderName = json['ServiceProviderName'];
    paymentNotes = json['PaymentNotes'];
    allowReversalCredit = json['AllowReversalCredit'];
    paymentServiceProviderTransactionId =
    json['PaymentServiceProviderTransactionId'];
    reversalName = json['ReversalName'];
    mandoubName = json['MandoubName'];
    mandoubCode = json['MandoubCode'];
    billTotal = json['BillTotal'];
    isCurrentUserReserved = json['IsCurrentUserReserved'];
    allowEditRefNumber = json['AllowEditRefNumber'];
    acceptedName = json['AcceptedName'];
    totalRows = json['TotalRows'];
    totalAmounts = json['TotalAmounts'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Id'] = this.id;
    data['TransactionId'] = this.transactionId;
    data['Amount'] = this.amount;
    data['ServiceCost'] = this.serviceCost;
    data['Commission'] = this.commission;
    data['RefNumber'] = this.refNumber;
    if (this.printServiceDetailes != null) {
      data['PrintServiceDetailes'] =
          this.printServiceDetailes!.map((v) => v.toJson()).toList();
    }
    data['PrintServiceDetailesjson'] = this.printServiceDetailesjson;
    data['ParentId'] = this.parentId;
    data['IsReversed'] = this.isReversed;
    data['TransactionStatus'] = this.transactionStatus;
    data['UserCode'] = this.userCode;
    data['ShopName'] = this.shopName;
    data['FullName'] = this.fullName;
    data['PhoneNumber'] = this.phoneNumber;
    data['ServiceName'] = this.serviceName;
    data['Date'] = this.date;
    data['Time'] = this.time;
    data['PrintWebTransactionId'] = this.printWebTransactionId;
    data['ProviderName'] = this.providerName;
    data['CategoryName'] = this.categoryName;
    data['ServiceProviderName'] = this.serviceProviderName;
    data['PaymentNotes'] = this.paymentNotes;
    data['AllowReversalCredit'] = this.allowReversalCredit;
    data['PaymentServiceProviderTransactionId'] =
        this.paymentServiceProviderTransactionId;
    data['ReversalName'] = this.reversalName;
    data['MandoubName'] = this.mandoubName;
    data['MandoubCode'] = this.mandoubCode;
    data['BillTotal'] = this.billTotal;
    data['IsCurrentUserReserved'] = this.isCurrentUserReserved;
    data['AllowEditRefNumber'] = this.allowEditRefNumber;
    data['AcceptedName'] = this.acceptedName;
    data['TotalRows'] = this.totalRows;
    data['TotalAmounts'] = this.totalAmounts;
    return data;
  }
}

/// Key : "رقم الكارت"
/// Value : "2.500"
/// IsSeperator : false

PrintServiceDetails printServiceDetailsFromJson(String str) => PrintServiceDetails.fromJson(json.decode(str));
String printServiceDetailsToJson(PrintServiceDetails data) => json.encode(data.toJson());
class PrintServiceDetails {
  PrintServiceDetails({
    String? key,
    String? value,
    bool? isSeparator,}){
    _key = key;
    _value = value;
    _isSeparator = isSeparator;
  }

  PrintServiceDetails.fromJson(dynamic json) {
    _key = json['Key'];
    _value = json['Value'];
    _isSeparator = json['IsSeperator'];
  }
  String? _key;
  String? _value;
  bool? _isSeparator;
  PrintServiceDetails copyWith({  String? key,
    String? value,
    bool? isSeparator,
  }) => PrintServiceDetails(  key: key ?? _key,
    value: value ?? _value,
    isSeparator: isSeparator ?? _isSeparator,
  );
  String? get key => _key;
  String? get value => _value;
  bool? get isSeparator => _isSeparator;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['Key'] = _key;
    map['Value'] = _value;
    map['IsSeperator'] = _isSeparator;
    return map;
  }

}



