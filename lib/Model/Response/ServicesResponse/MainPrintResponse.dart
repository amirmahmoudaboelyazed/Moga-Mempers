class MainPrintResponse {
  String? data;
  int? code;
  String? message;

  MainPrintResponse({this.data, this.code, this.message});

  MainPrintResponse.fromJson(Map<String, dynamic> json) {
    code = json['Code'];
    message = json['Message'];
    data = json['Data'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['Code'] = code;
    data['Message'] = message;
    data['Data'] = data;
    return data;
  }
}
