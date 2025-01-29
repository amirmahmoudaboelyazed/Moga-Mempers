
import 'dart:convert';

GetLoggedSessionsResponse getLoggedSessionsResponseFromJson(String str) =>
    GetLoggedSessionsResponse.fromJson(json.decode(str));

String getLoggedSessionsResponseToJson(GetLoggedSessionsResponse data) =>
    json.encode(data.toJson());

class GetLoggedSessionsResponse {
  List<LinkedDevicesData>? data;
  int? code;
  String? message;

  GetLoggedSessionsResponse({this.data, this.code, this.message});

  GetLoggedSessionsResponse.fromJson(Map<String, dynamic> json) {
    if (json['Data'] != null) {
      data = <LinkedDevicesData>[];
      json['Data'].forEach((v) {
        data!.add(new LinkedDevicesData.fromJson(v));
      });
    }
    code = json['Code'];
    message = json['Message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.data != null) {
      data['Data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['Code'] = this.code;
    data['Message'] = this.message;
    return data;
  }
}

class LinkedDevicesData {
  int? id;
  String? platform;
  String? browserName;
  String? lastActive;

  LinkedDevicesData({this.id, this.platform, this.browserName, this.lastActive});

  LinkedDevicesData.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    platform = json['Platform'];
    browserName = json['BrowserName'];
    lastActive = json['LastActive'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Id'] = this.id;
    data['Platform'] = this.platform;
    data['BrowserName'] = this.browserName;
    data['LastActive'] = this.lastActive;
    return data;
  }
}
