import 'dart:convert';

/// Data : {"Amount":1347.47,"ServiceCost":134.747,"Commission":269.494,"PaymentBillInfo":"qTKtVXcXZA0=","BillDetailes":[{"Key":"نوع المركبة","Value":" كيــا","IsSeperator":false},{"Key":"الضرائب والرسوم","Value":" 1132.47","IsSeperator":false},{"Key":"تاريخ الانتهاء","Value":" 2023-07-07","IsSeperator":false},{"Key":"رقم الشاسية","Value":" 629270","IsSeperator":false},{"Key":"رقم الرخصة","Value":" 6759662","IsSeperator":false},{"Key":"موديل المركبة","Value":" سبورتاج","IsSeperator":false},{"Key":"رسوم تطوير","Value":" 105","IsSeperator":false},{"Key":"الاسم","Value":" طة السيد علي السيد","IsSeperator":false},{"Key":"عدد الركاب","Value":" 0","IsSeperator":false},{"Key":"وحدة المرور","Value":" وحده مرور الأميريه","IsSeperator":false},{"Key":"رقم اللوحة","Value":" أقج2368","IsSeperator":false},{"Key":"سعة الاسطوانة","Value":" 1591","IsSeperator":false},{"Key":"مبلغ التأمين","Value":" 110","IsSeperator":false},{"Key":"رقم الماتور","Value":" 970022","IsSeperator":false},{"Key":"ViolationStatus","Value":" 0","IsSeperator":false},{"Key":"VecLoad","Value":" 0","IsSeperator":false},{"Key":"امكانية التسليم بالمنزل","Value":" 1","IsSeperator":false},{"Key":"المحافظة","Value":" 1040","IsSeperator":false},{"Key":"نوع الترخيص","Value":" ملاكــــى","IsSeperator":false},{"Key":"تاريخ التصنيع","Value":" 2015","IsSeperator":false},{"Key":"TrafficBundle","Value":" false","IsSeperator":false}]}
/// Code : 200
/// Message : "عمليه ناجحه"

EnquiryResponse enquiryResponseFromJson(String str) =>
    EnquiryResponse.fromJson(json.decode(str));

String enquiryResponseToJson(EnquiryResponse data) =>
    json.encode(data.toJson());

class EnquiryResponse {
  EnquiryResponse({
    Data? data,
    int? code,
    String? message,
  }) {
    _data = data;
    _code = code;
    _message = message;
  }

  EnquiryResponse.fromJson(dynamic json) {
    _data = json['Data'] != null ? Data.fromJson(json['Data']) : null;
    _code = json['Code'];
    _message = json['Message'];
  }

  Data? _data;
  int? _code;
  String? _message;

  EnquiryResponse copyWith({
    Data? data,
    int? code,
    String? message,
  }) =>
      EnquiryResponse(
        data: data ?? _data,
        code: code ?? _code,
        message: message ?? _message,
      );

  Data? get data => _data;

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

/// Amount : 1347.47
/// ServiceCost : 134.747
/// Commission : 269.494
/// PaymentBillInfo : "qTKtVXcXZA0="
/// BillDetailes : [{"Key":"نوع المركبة","Value":" كيــا","IsSeperator":false},{"Key":"الضرائب والرسوم","Value":" 1132.47","IsSeperator":false},{"Key":"تاريخ الانتهاء","Value":" 2023-07-07","IsSeperator":false},{"Key":"رقم الشاسية","Value":" 629270","IsSeperator":false},{"Key":"رقم الرخصة","Value":" 6759662","IsSeperator":false},{"Key":"موديل المركبة","Value":" سبورتاج","IsSeperator":false},{"Key":"رسوم تطوير","Value":" 105","IsSeperator":false},{"Key":"الاسم","Value":" طة السيد علي السيد","IsSeperator":false},{"Key":"عدد الركاب","Value":" 0","IsSeperator":false},{"Key":"وحدة المرور","Value":" وحده مرور الأميريه","IsSeperator":false},{"Key":"رقم اللوحة","Value":" أقج2368","IsSeperator":false},{"Key":"سعة الاسطوانة","Value":" 1591","IsSeperator":false},{"Key":"مبلغ التأمين","Value":" 110","IsSeperator":false},{"Key":"رقم الماتور","Value":" 970022","IsSeperator":false},{"Key":"ViolationStatus","Value":" 0","IsSeperator":false},{"Key":"VecLoad","Value":" 0","IsSeperator":false},{"Key":"امكانية التسليم بالمنزل","Value":" 1","IsSeperator":false},{"Key":"المحافظة","Value":" 1040","IsSeperator":false},{"Key":"نوع الترخيص","Value":" ملاكــــى","IsSeperator":false},{"Key":"تاريخ التصنيع","Value":" 2015","IsSeperator":false},{"Key":"TrafficBundle","Value":" false","IsSeperator":false}]

Data dataFromJson(String str) => Data.fromJson(json.decode(str));

String dataToJson(Data data) => json.encode(data.toJson());

class Data {
  Data({
    int? serviceListVersion,
    double? amount,
    double? totalAmount,
    double? minAmount,
    double? maxAmount,
    double? serviceCost,
    double? commission,
    String? paymentBillInfo,
    List<BillDetailes>? billDetailes,
    List<BIL>? bIL,
  }) {
    _serviceListVersion = serviceListVersion;
    _amount = amount;
    _totalAmount = totalAmount;
    _minAmount = minAmount;
    _maxAmount = maxAmount;
    _serviceCost = serviceCost;
    _commission = commission;
    _paymentBillInfo = paymentBillInfo;
    _billDetails = billDetailes;
    _bIL = bIL;
  }

  Data.fromJson(dynamic json) {
    _serviceListVersion = json['ServiceListVersion'];
    _amount = json['Amount'];
    _totalAmount = json['TotalAmount'];
    _minAmount = json['MinAmount'];
    _maxAmount = json['MaxAmount'];
    _serviceCost = json['ServiceCost'];
    _commission = json['Commission'];
    _paymentBillInfo = json['PaymentBillInfo'];
    if (json['BillDetailes'] != null) {
      _billDetails = [];
      json['BillDetailes'].forEach((v) {
        _billDetails?.add(BillDetailes.fromJson(v));
      });
    }
    if (json['BIL'] != null) {
      _bIL = <BIL>[];
      json['BIL'].forEach((v) {
        _bIL!.add(new BIL.fromJson(v));
      });
    }
  }

  int? _serviceListVersion;
  double? _amount;
  double? _totalAmount;
  double? _minAmount;
  double? _maxAmount;
  double? _serviceCost;
  double? _commission;
  String? _paymentBillInfo;
  List<BillDetailes>? _billDetails;
  List<BIL>? _bIL;

  Data copyWith({
    int? serviceListVersion,
    double? amount,
    double? totalAmount,
    double? minAmount,
    double? maxAmount,
    double? serviceCost,
    double? commission,
    String? paymentBillInfo,
    List<BillDetailes>? billDetailes,
    List<BIL>? bIL,
  }) =>
      Data(
        serviceListVersion: serviceListVersion ?? _serviceListVersion,
        amount: amount ?? _amount,
        totalAmount: totalAmount ?? _totalAmount,
        minAmount: minAmount ?? _minAmount,
        maxAmount: maxAmount ?? _maxAmount,
        serviceCost: serviceCost ?? _serviceCost,
        commission: commission ?? _commission,
        paymentBillInfo: paymentBillInfo ?? _paymentBillInfo,
        billDetailes: billDetailes ?? _billDetails,
        bIL: bIL ?? _bIL,
      );

  int? get serviceListVersion => _serviceListVersion;
  double? get amount => _amount;
  double? get totalAmount => _totalAmount;
  double? get minAmount => _minAmount;
  double? get maxAmount => _maxAmount;

  double? get serviceCost => _serviceCost;

  double? get commission => _commission;

  String? get paymentBillInfo => _paymentBillInfo;

  List<BillDetailes>? get billDetailes => _billDetails;
  List<BIL>? get bIL => _bIL;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['ServiceListVersion'] = _serviceListVersion;
    map['Amount'] = _amount;
    map['TotalAmount'] = _totalAmount;
    map['MinAmount'] = _minAmount;
    map['MaxAmount'] = _maxAmount;
    map['ServiceCost'] = _serviceCost;
    map['Commission'] = _commission;
    map['PaymentBillInfo'] = _paymentBillInfo;
    if (_billDetails != null) {
      map['BillDetailes'] = _billDetails?.map((v) => v.toJson()).toList();
    }
    if (_bIL != null) {
      map['BIL'] = _bIL?.map((v) => v.toJson()).toList();
    }
    return map;
  }
}

/// Key : "نوع المركبة"
/// Value : " كيــا"
/// IsSeperator : false

BillDetailes billDetailesFromJson(String str) =>
    BillDetailes.fromJson(json.decode(str));

String billDetailesToJson(BillDetailes data) => json.encode(data.toJson());

class BillDetailes {
  BillDetailes({
    String? key,
    String? value,
    bool? isSeperator,
  }) {
    _key = key;
    _value = value;
    _isSeparator = isSeperator;
  }

  BillDetailes.fromJson(dynamic json) {
    _key = json['Key'];
    _value = json['Value'];
    _isSeparator = json['IsSeperator'];
  }

  String? _key;
  String? _value;
  bool? _isSeparator;

  BillDetailes copyWith({
    String? key,
    String? value,
    bool? isSeperator,
  }) =>
      BillDetailes(
        key: key ?? _key,
        value: value ?? _value,
        isSeperator: isSeperator ?? _isSeparator,
      );

  String? get key => _key;

  String? get value => _value;

  bool? get isSeperator => _isSeparator;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['Key'] = _key;
    map['Value'] = _value;
    map['IsSeperator'] = _isSeparator;
    return map;
  }
}

class BIL {
  String? nME;
  String? nUM;
  String? dUE;
  String? bNM;
  String? aVSA;
  String? billRefNumber;
  String? paymentNotes;
  String? serviceCost;
  String? commission;

  BIL(
      {this.nME,
        this.nUM,
        this.dUE,
        this.bNM,
        this.aVSA,
        this.billRefNumber,
        this.paymentNotes,
        this.serviceCost,
        this.commission});

  BIL.fromJson(Map<String, dynamic> json) {
    nME = json['NME'];
    nUM = json['NUM'];
    dUE = json['DUE'];
    bNM = json['BNM'];
    aVSA = json['aVSA'];
    billRefNumber = json['BillRefNumber'];
    paymentNotes = json['PaymentNotes'];
    serviceCost = json['ServiceCost'];
    commission = json['Commission'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['NME'] = this.nME;
    data['NUM'] = this.nUM;
    data['DUE'] = this.dUE;
    data['BNM'] = this.bNM;
    data['aVSA'] = this.aVSA;
    data['BillRefNumber'] = this.billRefNumber;
    data['PaymentNotes'] = this.paymentNotes;
    data['ServiceCost'] = this.serviceCost;
    data['Commission'] = this.commission;
    return data;
  }
}
