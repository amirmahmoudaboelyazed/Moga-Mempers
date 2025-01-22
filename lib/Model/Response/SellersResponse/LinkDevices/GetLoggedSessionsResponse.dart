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
  String? name;
  LastActive? lastActive;

  LinkedDevicesData({this.id, this.name, this.lastActive});

  LinkedDevicesData.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    name = json['Name'];
    lastActive = json['LastActive'] != null
        ? new LastActive.fromJson(json['LastActive'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Id'] = this.id;
    data['Name'] = this.name;
    if (this.lastActive != null) {
      data['LastActive'] = this.lastActive!.toJson();
    }
    return data;
  }
}

class LastActive {
  String? date;
  String? time;

  LastActive({this.date, this.time});

  LastActive.fromJson(Map<String, dynamic> json) {
    date = json['Date'];
    time = json['Time'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Date'] = this.date;
    data['Time'] = this.time;
    return data;
  }
}
