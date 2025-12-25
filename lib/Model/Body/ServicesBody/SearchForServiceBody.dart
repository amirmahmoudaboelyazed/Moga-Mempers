import 'dart:convert';

SearchForServiceBody SearchForServiceBodyFromJson(String str) => SearchForServiceBody.fromJson(json.decode(str));
String SearchForServiceBodyToJson(SearchForServiceBody data) => json.encode(data.toJson());

class SearchForServiceBody {
  String? searchText;


  SearchForServiceBody({this.searchText});

  SearchForServiceBody.fromJson(Map<String, dynamic> json) {
    searchText = json['SearchText'];

  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['SearchText'] = this.searchText;
    return data;
  }
}
