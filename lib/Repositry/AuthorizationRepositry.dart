import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:skycash/Model/Body/AuthorizationBody/LoginBody.dart';
import 'package:skycash/Model/Response/AuthorizationResponse/LoginResponse.dart';
import 'package:skycash/Ui/Screens/SellersServices/CreateNewAgentUnderAgent.dart';
import 'package:skycash/Utils/AppUrl.dart';
import 'package:skycash/Utils/Common.dart';

import '../Model/Body/AuthorizationBody/CreateNewAccountBody.dart';
import '../Model/Response/AuthorizationResponse/AddressResponse.dart';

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

Future<http.Response> createNewAccountApi(CreateNewAccountBody body) async {
  try {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String version = prefs.getString(Common.Version) ?? "V1";
    var url = "api/V$version/Agent/CreateNewAgent";
    var header = await Common.requestHeader();
    return http
        .post(
      Uri(scheme: "https", host: AppUrl.AppDomain, path: url),
      body: json.encode(body),
      headers: header,
    )
        .then((http.Response response) async {
      final int statusCode = response.statusCode;
      // print("body" + enquiryBody.toJson().toString());
      //
      // print("statusCode" + statusCode.toString());
      // print("res" + response.body.toString());

      return response;
    });
  } catch (e) {
    throw Exception("Error while fetching data");
  }
}

Future<AddressResponse> getAddressApi() async {
  try {
    var header = await Common.requestHeaderWithToken();
    return http
        .get(
      Uri(
          scheme: "https",
          host: AppUrl.AppDomain,
          path: "api/V1/Address/GetData"),
      headers: header,
    )
        .then((http.Response response) async {
      final int statusCode = response.statusCode;

      AddressResponse addressResponse =
      AddressResponse.fromJson(json.decode(response.body));

      return addressResponse;
    });
  } catch (e) {
    throw Exception("Error while fetching data");
  }
}
