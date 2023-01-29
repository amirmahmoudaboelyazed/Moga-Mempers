import 'dart:convert';
/// UserName : "pio@pioneers-solutions"
/// Password : "asd123A@"
/// RememberMe : true

LoginBody loginBodyFromJson(String str) => LoginBody.fromJson(json.decode(str));
String loginBodyToJson(LoginBody data) => json.encode(data.toJson());
class LoginBody {
  LoginBody({
      String? userName, 
      String? password, 
      bool? rememberMe,}){
    _userName = userName;
    _password = password;
    _rememberMe = rememberMe;
}

  LoginBody.fromJson(dynamic json) {
    _userName = json['UserName'];
    _password = json['Password'];
    _rememberMe = json['RememberMe'];
  }
  String? _userName;
  String? _password;
  bool? _rememberMe;
LoginBody copyWith({  String? userName,
  String? password,
  bool? rememberMe,
}) => LoginBody(  userName: userName ?? _userName,
  password: password ?? _password,
  rememberMe: rememberMe ?? _rememberMe,
);
  String? get userName => _userName;
  String? get password => _password;
  bool? get rememberMe => _rememberMe;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['UserName'] = _userName;
    map['Password'] = _password;
    map['RememberMe'] = _rememberMe;
    return map;
  }

}