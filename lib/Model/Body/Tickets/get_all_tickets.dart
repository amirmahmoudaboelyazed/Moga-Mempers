// To parse this JSON data, do
//
//     final allTicketsReportBody = allTicketsReportBodyFromJson(jsonString);

import 'dart:convert';

AllTicketsReportBody allTicketsReportBodyFromJson(String str) => AllTicketsReportBody.fromJson(json.decode(str));

String allTicketsReportBodyToJson(AllTicketsReportBody data) => json.encode(data.toJson());

class AllTicketsReportBody {
  String dateFrom;
  String dateTo;
  String ticketStatus;

  AllTicketsReportBody({
    required this.dateFrom,
    required this.dateTo,
    required this.ticketStatus,
  });

  factory AllTicketsReportBody.fromJson(Map<String, dynamic> json) => AllTicketsReportBody(
    dateFrom: json["DateFrom"],
    dateTo: json["DateTo"],
    ticketStatus: json["TicketStatus"],
  );

  Map<String, dynamic> toJson() => {
    "DateFrom": dateFrom,
    "DateTo": dateTo,
    "TicketStatus": ticketStatus,
  };
}
