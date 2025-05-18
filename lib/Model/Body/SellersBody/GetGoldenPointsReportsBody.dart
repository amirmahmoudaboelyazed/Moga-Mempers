// To parse this JSON data, do
//
//     final getDepositBody = getDepositBodyFromJson(jsonString);

import 'dart:convert';

GetGoldenPointsReportsBody getGoldenPointsReportsBodyFromJson(String str) => GetGoldenPointsReportsBody.fromJson(json.decode(str));

String getGoldenPointsReportsBodyToJson(GetGoldenPointsReportsBody data) => json.encode(data.toJson());

class GetGoldenPointsReportsBody {
  GetGoldenPointsReportsBody({
    required this.dateFrom,
    required this.dateTo,
    required this.pointsOffersId,
  });

  String dateFrom;
  String dateTo;
  String pointsOffersId;

  factory GetGoldenPointsReportsBody.fromJson(Map<String, dynamic> json) => GetGoldenPointsReportsBody(
    dateFrom: json["DateFrom"],
    dateTo: json["DateTo"],
    pointsOffersId: json["PointsOffersId"],
  );

  Map<String, dynamic> toJson() => {
    "DateFrom": dateFrom,
    "DateTo": dateTo,
    "PointsOffersId": pointsOffersId,
  };
}
