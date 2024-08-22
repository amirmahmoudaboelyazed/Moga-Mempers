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
    bool? rememberMe,
    String? AppId,
    String? VersionID,
    String? OldSmsCode,
    String? IsConfirmationProcess,
    String? AppType,
  }) {
    _userName = userName;
    _password = password;
    _rememberMe = rememberMe;
    _AppId = AppId;
    _VersionID = VersionID;
    _OldSmsCode = OldSmsCode;
    _IsConfirmationProcess = IsConfirmationProcess;
    _AppType = AppType;
  }

  LoginBody.fromJson(dynamic json) {
    _userName = json['UserName'];
    _password = json['Password'];
    _rememberMe = json['RememberMe'];
    _AppId = json['AppId'];
    _VersionID = json['VersionID'];
    _OldSmsCode = json['OldSmsCode'];
    _IsConfirmationProcess = json['IsConfirmationProcess'];
    _AppType = json['AppType'];
  }

  String? _userName;
  String? _password;
  bool? _rememberMe;
  String? _AppId;
  String? _VersionID;
  String? _OldSmsCode;
  String? _IsConfirmationProcess;
  String? _AppType;

  LoginBody copyWith({
    String? userName,
    String? password,
    bool? rememberMe,
    String? AppId,
    String? VersionID,
    String? OldSmsCode,
    String? IsConfirmationProcess,
    String? AppType,
  }) =>
      LoginBody(
        userName: userName ?? _userName,
        password: password ?? _password,
        rememberMe: rememberMe ?? _rememberMe,
        AppId: AppId ?? _AppId,
        VersionID: VersionID ?? _VersionID,
        OldSmsCode: OldSmsCode ?? _OldSmsCode,
        IsConfirmationProcess: IsConfirmationProcess ?? _IsConfirmationProcess,
        AppType: AppType ?? _AppType,
      );

  String? get userName => _userName;

  String? get password => _password;

  bool? get rememberMe => _rememberMe;

  String? get AppId => _AppId;
  String? get VersionID => _VersionID;

  String? get OldSmsCode => _OldSmsCode;

  String? get IsConfirmationProcess => _IsConfirmationProcess;
  String? get AppType => _AppType;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['UserName'] = _userName;
    map['Password'] = _password;
    map['RememberMe'] = _rememberMe;
    map['AppId'] = _AppId;
    map['VersionID'] = _VersionID;
    map['OldSmsCode'] = _OldSmsCode;
    map['IsConfirmationProcess'] = _IsConfirmationProcess;
    map['AppType'] = _AppType;
    return map;
  }
}
