// To parse this JSON data, do
//
//     final transferBody = transferBodyFromJson(jsonString);

import 'dart:convert';

AirTimeTransferBody airTimeTransferBodyFromJson(String str) => AirTimeTransferBody.fromJson(json.decode(str));

String airTimeTransferBodyToJson(AirTimeTransferBody data) => json.encode(data.toJson());

class AirTimeTransferBody {
  AirTimeTransferBody({
    required this.amount,
    required this.notes,
  });

  String amount;
  String notes;

  factory AirTimeTransferBody.fromJson(Map<String, dynamic> json) => AirTimeTransferBody(

    amount: json["Amount"],
    notes: json["Notes"],
  );

  Map<String, dynamic> toJson() => {
    "Amount": amount,
    "Notes": notes,
  };
}
