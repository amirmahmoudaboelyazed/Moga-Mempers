import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:skycash/Model/Body/AuthorizationBody/LoginBody.dart';
import 'package:skycash/Model/Response/AuthorizationResponse/LoginResponse.dart';
import 'package:skycash/Utils/AppUrl.dart';
import 'package:skycash/Utils/Common.dart';

Future<LoginResponse> loginApi(LoginBody loginBody) async {
  try {
    var header = await Common.requestHeader();
    return http
        .post(
      Uri(
          scheme: "https",
          host: AppUrl.AppDomain,
          path: "api/Account/Authenticate"),
      body: json.encode(loginBody),
      headers: header,
    )
        .then((http.Response response) async {
      final int statusCode = response.statusCode;

      LoginResponse loginResponse =
          LoginResponse.fromJson(json.decode(response.body));

      return loginResponse;
    });
  } catch (e) {
    throw Exception("Error while fetching data");
  }
}
