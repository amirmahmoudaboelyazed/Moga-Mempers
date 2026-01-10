class CurrentServiceProviderResponse {
  int? data;
  int? code;
  String? message;

  CurrentServiceProviderResponse({this.data, this.code, this.message});

  CurrentServiceProviderResponse.fromJson(Map<String, dynamic> json) {
    data = json['Data'];
    code = json['Code'];
    message = json['Message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Data'] = this.data;
    data['Code'] = this.code;
    data['Message'] = this.message;
    return data;
  }
}
