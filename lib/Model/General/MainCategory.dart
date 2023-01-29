import 'dart:convert';
/// Name : ""
/// Img : ""

MainCategory mainCategoryFromJson(String str) => MainCategory.fromJson(json.decode(str));
String mainCategoryToJson(MainCategory data) => json.encode(data.toJson());
class MainCategory {
  MainCategory({
      String? name, 
      String? img,}){
    _name = name;
    _img = img;
}

  MainCategory.fromJson(dynamic json) {
    _name = json['Name'];
    _img = json['Img'];
  }
  String? _name;
  String? _img;
MainCategory copyWith({  String? name,
  String? img,
}) => MainCategory(  name: name ?? _name,
  img: img ?? _img,
);
  String? get name => _name;
  String? get img => _img;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['Name'] = _name;
    map['Img'] = _img;
    return map;
  }

}