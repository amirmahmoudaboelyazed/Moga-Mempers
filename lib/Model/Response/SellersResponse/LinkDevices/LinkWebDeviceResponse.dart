class LinkWebDeviceResponse {
  WebDeviceData? data;
  int? code;
  String? message;

  LinkWebDeviceResponse({this.data, this.code, this.message});

  LinkWebDeviceResponse.fromJson(Map<String, dynamic> json) {
    data = json['Data'] != null ? new WebDeviceData.fromJson(json['Data']) : null;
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

class WebDeviceData {
  String? firstName;
  String? lastName;
  String? email;
  String? role;
  String? shopName;
  String? agentName;
  String? agentCode;
  String? phoneNumber;
  String? qRCodeImage;

  WebDeviceData(
      {this.firstName,
        this.lastName,
        this.email,
        this.role,
        this.shopName,
        this.agentName,
        this.agentCode,
        this.phoneNumber,
        this.qRCodeImage});

  WebDeviceData.fromJson(Map<String, dynamic> json) {
    firstName = json['FirstName'];
    lastName = json['LastName'];
    email = json['Email'];
    role = json['Role'];
    shopName = json['ShopName'];
    agentName = json['AgentName'];
    agentCode = json['AgentCode'];
    phoneNumber = json['PhoneNumber'];
    qRCodeImage = json['QRCodeImage'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['FirstName'] = this.firstName;
    data['LastName'] = this.lastName;
    data['Email'] = this.email;
    data['Role'] = this.role;
    data['ShopName'] = this.shopName;
    data['AgentName'] = this.agentName;
    data['AgentCode'] = this.agentCode;
    data['PhoneNumber'] = this.phoneNumber;
    data['QRCodeImage'] = this.qRCodeImage;
    return data;
  }
}
