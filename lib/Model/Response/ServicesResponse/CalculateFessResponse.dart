class CalculateFessResponse {
  Data? data;
  int? code;
  String? message;

  CalculateFessResponse({this.data, this.code, this.message});

  CalculateFessResponse.fromJson(Map<String, dynamic> json) {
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
  dynamic amount;
  dynamic serviceCost;
  dynamic commission;
  dynamic totalAmount;
  String? message;
  int? requestState;

  Data(
      {this.amount,
        this.serviceCost,
        this.commission,
        this.totalAmount,
        this.message,
        this.requestState});

  Data.fromJson(Map<String, dynamic> json) {
    amount = json['Amount'];
    serviceCost = json['ServiceCost'];
    commission = json['Commission'];
    totalAmount = json['TotalAmount'];
    message = json['Message'];
    requestState = json['RequestState'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Amount'] = this.amount;
    data['ServiceCost'] = this.serviceCost;
    data['Commission'] = this.commission;
    data['TotalAmount'] = this.totalAmount;
    data['Message'] = this.message;
    data['RequestState'] = this.requestState;
    return data;
  }
}
