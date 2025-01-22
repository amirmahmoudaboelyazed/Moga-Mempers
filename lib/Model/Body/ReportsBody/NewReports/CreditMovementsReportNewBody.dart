/// DateFrom : "2025-01-01"
/// DateTo : "2025-01-20"
///
class CreditMovementsReportNewBody {
  String? searchValue;
  int? creditType;
  int? userCode;
  String? dateFrom;
  String? dateTo;
  int? skip;
  int? pageSize;

  CreditMovementsReportNewBody(
      {this.searchValue,
        this.creditType,
        this.userCode,
        this.dateFrom,
        this.dateTo,
        this.skip,
        this.pageSize});

  CreditMovementsReportNewBody.fromJson(Map<String, dynamic> json) {
    searchValue = json['SearchValue'];
    creditType = json['CreditType'];
    userCode = json['UserCode'];
    dateFrom = json['DateFrom'];
    dateTo = json['DateTo'];
    skip = json['Skip'];
    pageSize = json['PageSize'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['SearchValue'] = this.searchValue;
    data['CreditType'] = this.creditType;
    data['UserCode'] = this.userCode;
    data['DateFrom'] = this.dateFrom;
    data['DateTo'] = this.dateTo;
    data['Skip'] = this.skip;
    data['PageSize'] = this.pageSize;
    return data;
  }
}
