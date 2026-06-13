import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:http/http.dart' as http;
import 'package:http/http.dart';
import 'package:mogapayment/Model/Body/AuthorizationBody/LoginBody.dart';
import 'package:mogapayment/Model/Response/AuthorizationResponse/LoginResponse.dart';
import 'package:mogapayment/Utils/AppUrl.dart';
import 'package:mogapayment/Utils/Common.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../Model/Body/AuthorizationBody/CreateNewAccountBody.dart';
import '../Model/Response/AuthorizationResponse/AddressResponse.dart';
import 'ApiClient.dart';

Future<LoginResponse> loginApi(LoginBody loginBody) async {
  try {
    final String path = "api/Account/Authenticate";
    final machineSerial = await Common.getMachineSerial();
    final response = await ApiClient.dio.post(
      path,
      data: loginBody.toJson(),

      queryParameters: {
        "machineSerial": machineSerial,
      },
    );
    final localMap = Map<String, dynamic>.from(response.data);
    final authResponse = LoginResponse.fromJson(localMap);

    log(localMap.toString());
    return authResponse;

  } on DioException catch (e) {
    if (e.type == DioExceptionType.connectionTimeout || e.type == DioExceptionType.receiveTimeout) {
      throw Exception("انتهت مهلة الاتصال بالخادم، يرجى المحاولة لاحقاً");
    }
    throw Exception("لا يمكن الوصول للمزود حالياً، شيك على الإنترنت");
  } catch (e) {
    throw Exception("حدث خطأ أثناء جلب البيانات");
  }

  // try {
  //   var header = await Common.requestHeader();
  //   return http
  //       .post(
  //     Uri(
  //         scheme: "https",
  //         host: AppUrl.AppDomain,
  //         path: "api/Account/Authenticate"),
  //     body: json.encode(loginBody),
  //     headers: header,
  //   )
  //       .then((http.Response response) async {
  //     final int statusCode = response.statusCode;
  //     print('response.Code:: $statusCode');
  //     print('response.body:: ${response.body}');
  //     LoginResponse loginResponse =
  //         LoginResponse.fromJson(json.decode(response.body));
  //
  //     return loginResponse;
  //   });
  // } catch (e) {
  //   print(e);
  //   throw Exception("Error while fetching data");
  // }
}
Future<LoginResponse> resendCodeApi(LoginBody loginBody) async {
  try {
    var header = await Common.requestHeader();
    return http
        .post(
      Uri(
          scheme: "https",
          host: AppUrl.AppDomain,
          path: "api/Account/ResendConfirmationCode"),
      body: json.encode(loginBody),
      headers: header,
    )
        .then((http.Response response) async {
      final int statusCode = response.statusCode;
      print(response.body.toString());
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
    var url = "api/V1/Agent/CreateNewAgent";
    var header = await Common.requestHeader();
    return http
        .post(
      Uri(scheme: "https", host: AppUrl.AppDomain, path: url),
      body: json.encode(body),
      headers: header,
    )
        .then((http.Response response) async {
      final int statusCode = response.statusCode;
      print("body" + body.toJson().toString());

      print("statusCode" + statusCode.toString());
      print("res" + response.body.toString());

      return response;
    });
  } catch (e) {
    throw Exception("Error while fetching data");
  }
}

Future<AddressResponse> getAddressApi() async {
  try {
    var header = await Common.requestHeader();
    return http
        .post(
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

Future<StreamedResponse> addAttachmentsApi(List<String> listImages) async {
  try {
    var request = http.MultipartRequest(
      'POST',
      Uri(
        scheme: "https",
        host: AppUrl.AppDomain,
        path: "api/V1/Attachment/Images/AddMultipleFile",
      ),
    );

    Map<String, String> headers = {
      'Content-type': 'application/json',
      'Accept': 'application/json',
    };

    request.headers.addAll(headers);

    if (listImages.isNotEmpty) {
      List<http.MultipartFile> newList = [];
      for (var img in listImages) {
        if (img != "") {
          var multipartFile = await http.MultipartFile.fromPath(
            "File",
            File(img).path,
            filename: img.split('/').last,
          );
          newList.add(multipartFile);
        }
      }

      request.files.addAll(newList);
    }
    var res = await request.send();
    print("res" + res.toString());
    return res;
  } catch (e) {
    throw new Exception("Error while fetching data");
  }
}
