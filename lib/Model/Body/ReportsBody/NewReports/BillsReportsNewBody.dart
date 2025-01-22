/// DateFrom : "2025-01-01"
/// DateTo : "2025-01-20"

class BillsReportsNewBody {
  String? searchValue;
  int? billSearchMethod;
  int? billTransactionStatus;
  String? dateFrom;
  String? dateTo;
  int? skip;
  int? pageSize;

  BillsReportsNewBody(
      {this.searchValue,
        this.billSearchMethod,
        this.billTransactionStatus,
        this.dateFrom,
        this.dateTo,
        this.skip,
        this.pageSize});

  BillsReportsNewBody.fromJson(Map<String, dynamic> json) {
    searchValue = json['SearchValue'];
    billSearchMethod = json['BillSearchMethod'];
    billTransactionStatus = json['BillTransactionStatus'];
    dateFrom = json['DateFrom'];
    dateTo = json['DateTo'];
    skip = json['Skip'];
    pageSize = json['PageSize'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['SearchValue'] = this.searchValue;
    data['BillSearchMethod'] = this.billSearchMethod;
    data['BillTransactionStatus'] = this.billTransactionStatus;
    data['DateFrom'] = this.dateFrom;
    data['DateTo'] = this.dateTo;
    data['Skip'] = this.skip;
    data['PageSize'] = this.pageSize;
    return data;
  }
}
