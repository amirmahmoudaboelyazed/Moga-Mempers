class GoldenPointsCreditMovementsReportResponse {
  List<Data>? data;
  int? code;
  String? message;

  GoldenPointsCreditMovementsReportResponse(
      {this.data, this.code, this.message});

  GoldenPointsCreditMovementsReportResponse.fromJson(
      Map<String, dynamic> json) {
    if (json['Data'] != null) {
      data = <Data>[];
      json['Data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
    code = json['Code'];
    message = json['Message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.data != null) {
      data['Data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['Code'] = this.code;
    data['Message'] = this.message;
    return data;
  }
}

class Data {
  int? userCode;
  String? fullName;
  String? phoneNumber;
  int? id;
  String? date;
  String? time;
  String? creditProcessType;
  int? amount;
  String? shopName;
  int? transactionId;
  String? transactionStatus;
  String? mandoubCode;
  String? mandoubName;
  String? serviceName;
  int? pointsBefore;
  int? numberOfPoints;
  int? pointsAfter;
  String? offerType;
  String? pointsOffersName;

  Data(
      {this.userCode,
        this.fullName,
        this.phoneNumber,
        this.id,
        this.date,
        this.time,
        this.creditProcessType,
        this.amount,
        this.shopName,
        this.transactionId,
        this.transactionStatus,
        this.mandoubCode,
        this.mandoubName,
        this.serviceName,
        this.pointsBefore,
        this.numberOfPoints,
        this.pointsAfter,
        this.offerType,
        this.pointsOffersName});

  Data.fromJson(Map<String, dynamic> json) {
    userCode = json['UserCode'];
    fullName = json['FullName'];
    phoneNumber = json['PhoneNumber'];
    id = json['Id'];
    date = json['Date'];
    time = json['Time'];
    creditProcessType = json['CreditProcessType'];
    amount = json['Amount'];
    shopName = json['ShopName'];
    transactionId = json['TransactionId'];
    transactionStatus = json['TransactionStatus'];
    mandoubCode = json['MandoubCode'];
    mandoubName = json['MandoubName'];
    serviceName = json['ServiceName'];
    pointsBefore = json['PointsBefore'];
    numberOfPoints = json['NumberOfPoints'];
    pointsAfter = json['PointsAfter'];
    offerType = json['OfferType'];
    pointsOffersName = json['PointsOffersName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['UserCode'] = this.userCode;
    data['FullName'] = this.fullName;
    data['PhoneNumber'] = this.phoneNumber;
    data['Id'] = this.id;
    data['Date'] = this.date;
    data['Time'] = this.time;
    data['CreditProcessType'] = this.creditProcessType;
    data['Amount'] = this.amount;
    data['ShopName'] = this.shopName;
    data['TransactionId'] = this.transactionId;
    data['TransactionStatus'] = this.transactionStatus;
    data['MandoubCode'] = this.mandoubCode;
    data['MandoubName'] = this.mandoubName;
    data['ServiceName'] = this.serviceName;
    data['PointsBefore'] = this.pointsBefore;
    data['NumberOfPoints'] = this.numberOfPoints;
    data['PointsAfter'] = this.pointsAfter;
    data['OfferType'] = this.offerType;
    data['PointsOffersName'] = this.pointsOffersName;
    return data;
  }
}
