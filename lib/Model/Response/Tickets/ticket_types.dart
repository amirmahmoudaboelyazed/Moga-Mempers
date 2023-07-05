// To parse this JSON data, do
//
//     final ticketTypes = ticketTypesFromJson(jsonString);

import 'dart:convert';

TicketTypes ticketTypesFromJson(String str) =>
    TicketTypes.fromJson(json.decode(str));

String ticketTypesToJson(TicketTypes data) => json.encode(data.toJson());

class TicketTypes {
  List<Datum> data;
  int code;
  String message;

  TicketTypes({
    required this.data,
    required this.code,
    required this.message,
  });

  factory TicketTypes.fromJson(Map<String, dynamic> json) => TicketTypes(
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
  String name;
  CreatedDate createdDate;

  Datum({
    required this.id,
    required this.name,
    required this.createdDate,
  });

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["Id"],
        name: json["Name"],
        createdDate: CreatedDate.fromJson(json["CreatedDate"]),
      );

  Map<String, dynamic> toJson() => {
        "Id": id,
        "Name": name,
        "CreatedDate": createdDate.toJson(),
      };
}

class CreatedDate {
  String date;
  String time;

  CreatedDate({
    required this.date,
    required this.time,
  });

  factory CreatedDate.fromJson(Map<String, dynamic> json) => CreatedDate(
        date: json["Date"],
        time: json["Time"],
      );

  Map<String, dynamic> toJson() => {
        "Date": date,
        "Time": time,
      };
}
