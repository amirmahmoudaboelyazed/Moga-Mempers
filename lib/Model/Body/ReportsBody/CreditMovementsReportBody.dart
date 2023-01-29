import 'dart:convert';
/// DateFrom : "2022-12-15"
/// DateTo : "2022-12-15"

CreditMovementsReportBody creditMovementsReportBodyFromJson(String str) => CreditMovementsReportBody.fromJson(json.decode(str));
String creditMovementsReportBodyToJson(CreditMovementsReportBody data) => json.encode(data.toJson());
class CreditMovementsReportBody {
  CreditMovementsReportBody({
      String? dateFrom, 
      String? dateTo,}){
    _dateFrom = dateFrom;
    _dateTo = dateTo;
}

  CreditMovementsReportBody.fromJson(dynamic json) {
    _dateFrom = json['DateFrom'];
    _dateTo = json['DateTo'];
  }
  String? _dateFrom;
  String? _dateTo;
CreditMovementsReportBody copyWith({  String? dateFrom,
  String? dateTo,
}) => CreditMovementsReportBody(  dateFrom: dateFrom ?? _dateFrom,
  dateTo: dateTo ?? _dateTo,
);
  String? get dateFrom => _dateFrom;
  String? get dateTo => _dateTo;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['DateFrom'] = _dateFrom;
    map['DateTo'] = _dateTo;
    return map;
  }

}