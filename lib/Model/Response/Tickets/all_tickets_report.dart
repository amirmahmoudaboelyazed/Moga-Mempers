// To parse this JSON data, do
//
//     final allTicketsReport = allTicketsReportFromJson(jsonString);

import 'dart:convert';

AllTicketsReport allTicketsReportFromJson(String str) => AllTicketsReport.fromJson(json.decode(str));

String allTicketsReportToJson(AllTicketsReport data) => json.encode(data.toJson());

class AllTicketsReport {
  List<Datum> data;
  int code;
  String message;

  AllTicketsReport({
    required this.data,
    required this.code,
    required this.message,
  });

  factory AllTicketsReport.fromJson(Map<String, dynamic> json) => AllTicketsReport(
    data: List<Datum>.from(json["Data"].map((x) => Datum.fromJson(x))),
    code: json["Code"],
    message: json["Message"],
  );

  Map<String, dynamic> toJson() => {
    "Data": List<dynamic>.from(data.map((x) => x.toJson())),
    "Code": code,
    "Message": message,
  };
}

class Datum {
  int id;
  int userCode;
  String tickectUserName;
  String title;
  String description;
  List<ImageFile> imageFile;
  String date;
  String ticketType;
  String ticketStatus;
  int ticketStatusId;
  List<TickectsComment> tickectsComments;

  Datum({
    required this.id,
    required this.userCode,
    required this.tickectUserName,
    required this.title,
    required this.description,
    required this.imageFile,
    required this.date,
    required this.ticketType,
    required this.ticketStatus,
    required this.ticketStatusId,
    required this.tickectsComments,
  });

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
    id: json["Id"],
    userCode: json["UserCode"],
    tickectUserName: json["TickectUserName"],
    title: json["Title"],
    description: json["Description"],
    imageFile: List<ImageFile>.from(json["ImageFile"].map((x) => ImageFile.fromJson(x))),
    date: json["Date"],
    ticketType: json["TicketType"],
    ticketStatus: json["TicketStatus"],
    ticketStatusId: json["TicketStatusId"],
    tickectsComments: List<TickectsComment>.from(json["tickectsComments"].map((x) => TickectsComment.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "Id": id,
    "UserCode": userCode,
    "TickectUserName": tickectUserName,
    "Title": title,
    "Description": description,
    "ImageFile": List<dynamic>.from(imageFile.map((x) => x.toJson())),
    "Date": date,
    "TicketType": ticketType,
    "TicketStatus": ticketStatus,
    "TicketStatusId": ticketStatusId,
    "tickectsComments": List<dynamic>.from(tickectsComments.map((x) => x.toJson())),
  };
}

class ImageFile {
  String path;

  ImageFile({
    required this.path,
  });

  factory ImageFile.fromJson(Map<String, dynamic> json) => ImageFile(
    path: json["Path"],
  );

  Map<String, dynamic> toJson() => {
    "Path": path,
  };
}

class TickectsComment {
  int id;
  int userCode;
  String userName;
  String comment;

  TickectsComment({
    required this.id,
    required this.userCode,
    required this.userName,
    required this.comment,
  });

  factory TickectsComment.fromJson(Map<String, dynamic> json) => TickectsComment(
    id: json["Id"],
    userCode: json["UserCode"],
    userName: json["UserName"],
    comment: json["Comment"],
  );

  Map<String, dynamic> toJson() => {
    "Id": id,
    "UserCode": userCode,
    "UserName": userName,
    "Comment": comment,
  };
}
