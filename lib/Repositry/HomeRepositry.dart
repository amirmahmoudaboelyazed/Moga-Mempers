import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:http/http.dart' as http;
import 'package:mogapayment/Utils/AppUrl.dart';
import 'package:mogapayment/Utils/Common.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:mogapayment/Model/Response/HomeResponse/AppInfoResponse.dart';

import '../Model/Response/HomeResponse/NotificationsResponse.dart';
import 'ApiClient.dart';

Future<Response> getAccountInfoApi() async {


  try {
    final String path = "api/Account/GetAccountInfo";
    final machineSerial = await Common.getMachineSerial();
    final response = await ApiClient.dio.post(
      path,
      // data: body.toJson(),

      queryParameters: {
        "machineSerial": machineSerial,
      },
    );

    return response;

  } on DioException catch (e) {
    if (e.type == DioExceptionType.connectionTimeout || e.type == DioExceptionType.receiveTimeout) {
      throw Exception("انتهت مهلة الاتصال بالخادم، يرجى المحاولة لاحقاً");
    }
    throw Exception("لا يمكن الوصول للمزود حالياً، شيك على الإنترنت");
  } catch (e) {
    print(e);
    throw Exception("حدث خطأ أثناء جلب البيانات");
  }


  // try {
  //
  //   var url ="api/Account/GetAccountInfo";
  //   var header = await Common.requestHeaderWithToken();
  //   return http
  //       .post(
  //     Uri(
  //         scheme: "https",
  //         host: AppUrl.AppDomain,
  //         path: url),
  //     headers: header,
  //   )
  //       .then((http.Response response) async {
  //     print("statusCode" + response.statusCode.toString());
  //     print("res" + response.body.toString());
  //     return response;
  //   });
  // } catch (e) {
  //   throw Exception("Error while fetching data");
  // }
}
Future<Response> getBalanceApi() async {
  try {
    const String path = "api/Account/GetBalance";

    final header = await Common.requestHeaderWithToken();

    final response = await ApiClient.dio.post(
      path,
      options: Options(
        headers: header,
        responseType: ResponseType.json,
      ),
    );

    return response;
  } on DioException catch (e) {
    if (e.type == DioExceptionType.connectionTimeout ||
        e.type == DioExceptionType.receiveTimeout) {
      throw Exception("انتهت مهلة الاتصال بالخادم، يرجى المحاولة لاحقاً");
    }

    throw Exception("لا يمكن الوصول للمزود حالياً، شيك على الإنترنت");
  } catch (e) {
    throw Exception("حدث خطأ أثناء جلب البيانات");
  }
}
// Future<http.Response> getBalanceApi() async {
//   try {
//
//     var url ="api/Account/GetBalance";
//     var header = await Common.requestHeaderWithToken();
//     return http
//         .post(
//       Uri(
//           scheme: "https",
//           host: AppUrl.AppDomain,
//           path: url),
//       headers: header,
//     )
//         .then((http.Response response) async {
//       print("statusCode" + response.statusCode.toString());
//       print("res" + response.body.toString());
//       return response;
//     });
//   } catch (e) {
//     throw Exception("Error while fetching data");
//   }
// }

Future<AppInfoResponse> getAppInfoApi() async {
  try {
    var url = "api/V1/AppInfo/GetData";
    var header = await Common.requestHeader();
    return http
        .post(
      Uri(scheme: "https", host: AppUrl.AppDomain, path: url),
      headers: header,
    )
        .then((http.Response response) async {
      print("statusCode" + response.statusCode.toString());
      print("res" + response.body.toString());
      // UtilsFunctions.createToast(response.body.toString());

      AppInfoResponse appInfoResponse =
      AppInfoResponse.fromJson(json.decode(response.body));
      return appInfoResponse;
    });
  } catch (e) {
    throw Exception("Error while fetching data");
  }
}
Future<NotificationsResponse> getNotificationsApi() async {
  try {
    var url = "api/V1/Notifications/GetNotifications";
    var header = await Common.requestHeaderWithToken();
    return http
        .get(
      Uri(scheme: "https", host: AppUrl.AppDomain, path: url),
      headers: header,
    )
        .then((http.Response response) async {
      print("statusCode" + response.statusCode.toString());
      print("res" + response.body.toString());
      // UtilsFunctions.createToast(response.body.toString());

      NotificationsResponse notificationsResponse =
      NotificationsResponse.fromJson(json.decode(response.body));
      return notificationsResponse;
    });
  } catch (e) {
    throw Exception("Error while fetching data");
  }
}

Future<http.Response> updateFavApi(String serviceID, bool isFav) async {
  try {
    var url = "api/Services/FavoriteServices/Update/ServiceId/$serviceID/IsFav/$isFav";
    var header = await Common.requestHeaderWithToken();
    return http
        .post(
      Uri(
          scheme: "https",
          host: AppUrl.AppDomain,
          path: url),
      headers: header,
    )
        .then((http.Response response) async {
      print("statusCode" + response.statusCode.toString());
      print("res" + response.body.toString());
      return response;
    });
  } catch (e) {
    throw Exception("Error while fetching data");
  }
}


