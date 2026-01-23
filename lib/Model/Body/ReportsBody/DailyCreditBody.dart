class DailyCreditBody {
  DailyCreditBody({
      this.dateFrom, 
      this.dateTo,
      this.creditType,
  });

  DailyCreditBody.fromJson(dynamic json) {
    dateFrom = json['DateFrom'];
    dateTo = json['DateTo'];
    creditType = json['CreditType'];
  }
  String? dateFrom;
  String? dateTo;
  String? creditType;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['DateFrom'] = dateFrom;
    map['DateTo'] = dateTo;
    map['CreditType'] = creditType;
    return map;
  }

}