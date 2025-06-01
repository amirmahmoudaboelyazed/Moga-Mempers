class WebTemCodeResponse {
  String? data;
  int? code;
  String? message;

  WebTemCodeResponse({this.data, this.code, this.message});

  WebTemCodeResponse.fromJson(Map<String, dynamic> json) {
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
