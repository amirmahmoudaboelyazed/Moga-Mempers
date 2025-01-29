import 'dart:convert';

CreateLogBody createLogBodyFromJson(String str) => CreateLogBody.fromJson(json.decode(str));
String createLogBodyToJson(CreateLogBody data) => json.encode(data.toJson());

class CreateLogBody {
  String? response;
  String? charge;
  int? transactionId;
  String? appVersion;
  String? machineSerial;

  CreateLogBody({this.response, this.charge, this.transactionId,  this.appVersion, this.machineSerial});

  CreateLogBody.fromJson(Map<String, dynamic> json) {
    response = json['Response'];
    charge = json['Charge'];
    transactionId = json['TransactionId'];
    appVersion = json['AppVersion'];
    machineSerial = json['MachineSerial'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Response'] = this.response;
    data['Charge'] = this.charge;
    data['TransactionId'] = this.transactionId;
    data['AppVersion'] = this.appVersion;
    data['MachineSerial'] = this.machineSerial;
    return data;
  }
}
