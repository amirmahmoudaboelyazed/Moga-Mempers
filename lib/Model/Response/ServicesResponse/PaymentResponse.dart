import 'package:skycash/Model/Response/ServicesResponse/EnquiryResponse.dart';

class PaymentResponse {
  Data? data;
  dynamic code;
  String? message;

  PaymentResponse({this.data, this.code, this.message});

  PaymentResponse.fromJson(Map<String, dynamic> json) {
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
  String? date;
  String? time;
  String? transactionNumber;
  String? refTransactionNumber;
  String? approvalNumber;
  CardVM? cardVM;
  List<String>? khalesCardData;
  PrintBill? printBill;
  dynamic amount;
  dynamic serviceCost;
  dynamic commission;
  String? paymentBillInfo;
  bool? balancePayable;
  List<BillDetailes>? billDetailes;

  Data(
      {this.date,
        this.time,
        this.transactionNumber,
        this.refTransactionNumber,
        this.approvalNumber,
        this.cardVM,
        this.khalesCardData,
        this.printBill,
        this.amount,
        this.serviceCost,
        this.commission,
        this.paymentBillInfo,
        this.balancePayable,
        this.billDetailes});

  Data.fromJson(Map<String, dynamic> json) {
    date = json['Date'];
    time = json['Time'];
    transactionNumber = json['TransactionNumber'];
    refTransactionNumber = json['RefTransactionNumber'];
    approvalNumber = json['ApprovalNumber'];
    cardVM =
    json['CardVM'] != null ? new CardVM.fromJson(json['CardVM']) : null;
    khalesCardData = json['KhalesCardData'].cast<String>();
    printBill = json['PrintBill'] != null
        ? new PrintBill.fromJson(json['PrintBill'])
        : null;
    amount = json['Amount'];
    serviceCost = json['ServiceCost'];
    commission = json['Commission'];
    paymentBillInfo = json['PaymentBillInfo'];
    balancePayable = json['BalancePayable'];
    if (json['BillDetailes'] != null) {
      billDetailes = <BillDetailes>[];
      json['BillDetailes'].forEach((v) {
        billDetailes!.add(new BillDetailes.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Date'] = this.date;
    data['Time'] = this.time;
    data['TransactionNumber'] = this.transactionNumber;
    data['RefTransactionNumber'] = this.refTransactionNumber;
    data['ApprovalNumber'] = this.approvalNumber;
    if (this.cardVM != null) {
      data['CardVM'] = this.cardVM!.toJson();
    }
    data['KhalesCardData'] = this.khalesCardData;
    if (this.printBill != null) {
      data['PrintBill'] = this.printBill!.toJson();
    }
    data['Amount'] = this.amount;
    data['ServiceCost'] = this.serviceCost;
    data['Commission'] = this.commission;
    data['PaymentBillInfo'] = this.paymentBillInfo;
    data['BalancePayable'] = this.balancePayable;
    if (this.billDetailes != null) {
      data['BillDetailes'] = this.billDetailes!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class CardVM {
  String? code;
  String? serial;

  CardVM({this.code, this.serial});

  CardVM.fromJson(Map<String, dynamic> json) {
    code = json['Code'];
    serial = json['Serial'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Code'] = this.code;
    data['Serial'] = this.serial;
    return data;
  }
}

class PrintBill {
  dynamic id;
  dynamic transactionId;
  dynamic amount;
  dynamic serviceCost;
  dynamic commission;
  String? refNumber;
  List<PrintServiceDetailes>? printServiceDetailes;
  String? transactionStatus;
  dynamic userCode;
  String? fullName;
  String? phoneNumber;
  String? serviceName;
  String? descriptionAr;
  String? poweredByAr;
  String? date;
  String? time;
  String? categoryName;
  String? providerName;
  dynamic serviceId;

  PrintBill(
      {this.id,
        this.transactionId,
        this.amount,
        this.serviceCost,
        this.commission,
        this.refNumber,
        this.printServiceDetailes,
        this.transactionStatus,
        this.userCode,
        this.fullName,
        this.phoneNumber,
        this.serviceName,
        this.descriptionAr,
        this.poweredByAr,
        this.date,
        this.time,
        this.categoryName,
        this.providerName,
        this.serviceId});

  PrintBill.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    transactionId = json['TransactionId'];
    amount = json['Amount'];
    serviceCost = json['ServiceCost'];
    commission = json['Commission'];
    refNumber = json['RefNumber'];
    if (json['PrintServiceDetailes'] != null) {
      printServiceDetailes = <PrintServiceDetailes>[];
      json['PrintServiceDetailes'].forEach((v) {
        printServiceDetailes!.add(new PrintServiceDetailes.fromJson(v));
      });
    }
    transactionStatus = json['TransactionStatus'];
    userCode = json['UserCode'];
    fullName = json['FullName'];
    phoneNumber = json['PhoneNumber'];
    serviceName = json['ServiceName'];
    descriptionAr = json['DescriptionAr'];
    poweredByAr = json['PoweredByAr'];
    date = json['Date'];
    time = json['Time'];
    categoryName = json['CategoryName'];
    providerName = json['ProviderName'];
    serviceId = json['serviceId'];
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
    data['TransactionStatus'] = this.transactionStatus;
    data['UserCode'] = this.userCode;
    data['FullName'] = this.fullName;
    data['PhoneNumber'] = this.phoneNumber;
    data['ServiceName'] = this.serviceName;
    data['DescriptionAr'] = this.descriptionAr;
    data['PoweredByAr'] = this.poweredByAr;
    data['Date'] = this.date;
    data['Time'] = this.time;
    data['CategoryName'] = this.categoryName;
    data['ProviderName'] = this.providerName;
    data['serviceId'] = this.serviceId;
    return data;
  }
}

class PrintServiceDetailes {
  String? key;
  String? value;
  bool? isSeperator;

  PrintServiceDetailes({this.key, this.value, this.isSeperator});

  PrintServiceDetailes.fromJson(Map<String, dynamic> json) {
    key = json['Key'];
    value = json['Value'];
    isSeperator = json['IsSeperator'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Key'] = this.key;
    data['Value'] = this.value;
    data['IsSeperator'] = this.isSeperator;
    return data;
  }
}
