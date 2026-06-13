import 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:dio/io.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:mogapayment/Model/Body/CMBody/CMEnquiryBody.dart';
import 'package:mogapayment/Model/Body/CMBody/CMPaymentBody.dart';
import 'package:mogapayment/Model/Body/DamenBody/DamenEnquiryBody.dart';
import 'package:mogapayment/Model/Body/DamenBody/DamenPaymentBody.dart';
import 'package:mogapayment/Model/Body/FawryBody/FawryEnquiryBody.dart';
import 'package:mogapayment/Model/Body/FawryBody/FawryPaymentBody.dart';
import 'package:mogapayment/Model/Body/KhalesBody/KhalesEnquiryBody.dart';
import 'package:mogapayment/Model/Body/KhalesBody/KhalesPaymentBody.dart';
import 'package:mogapayment/Model/Body/ServicesBody/CreateLogBody.dart';
import 'package:mogapayment/Model/Body/ServicesBody/EnquiryBody.dart';
import 'package:mogapayment/Model/Body/ServicesBody/PaymentBody.dart';
import 'package:mogapayment/Model/Response/ServicesResponse/ServicesListResponse.dart';
import 'package:mogapayment/Utils/AppUrl.dart';
import 'package:mogapayment/Utils/Common.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../Model/Body/ReportsBody/PrintBody.dart';
import '../Model/Body/ServicesBody/SearchForServiceBody.dart';
import '../Model/Response/ServicesResponse/CalculateFessResponse.dart';
import '../Model/Response/ServicesResponse/CurrentServiceProviderResponse.dart';
import '../Ui/Screens/Services/SearchByService.dart';
import 'ApiClient.dart';

/// New Print API
Future<Response> mainPrintApi(PrintBody body) async {

  try {
    final String path = "api/V1/Transactions/PrintV2";
    final machineSerial = await Common.getMachineSerial();
    final response = await ApiClient.dio.post(
      path,
      data: body.toJson(),

      queryParameters: {
        "machineSerial": machineSerial,
      },
    );
    print(response.statusCode);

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
  //   var urlPath = "api/V1/Transactions/PrintV2";
  //   var headers = await Common.requestHeaderWithToken();
  //   var uri = Uri(scheme: "https", host: AppUrl.AppDomain, path: urlPath);
  //   var bodyJson = jsonEncode(body);
  //
  //
  //
  //   final response = await http.post(
  //     uri,
  //     headers: headers,
  //     body: bodyJson,
  //   );
  //
  //   log("===== API Response =====");
  //   // log("Status Code: ${response.statusCode}");
  //   log("Response Body: ${response.body}");
  //   log("========================");
  //
  //   return response;
  // } catch (e) {
  //   throw Exception("Error while fetching data");
  // }
}
Future<Response> mainPrintForReportsApi(PrintBody body) async {

  try {
    final String path = "api/V1/Transactions/PrintV3";
    final machineSerial = await Common.getMachineSerial();
    final response = await ApiClient.dio.post(
      path,
      data: body.toJson(),

      queryParameters: {
        "machineSerial": machineSerial,
      },
    );
    print(response.statusCode);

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
  //   var urlPath = "api/V1/Transactions/PrintV2";
  //   var headers = await Common.requestHeaderWithToken();
  //   var uri = Uri(scheme: "https", host: AppUrl.AppDomain, path: urlPath);
  //   var bodyJson = jsonEncode(body);
  //
  //
  //
  //   final response = await http.post(
  //     uri,
  //     headers: headers,
  //     body: bodyJson,
  //   );
  //
  //   log("===== API Response =====");
  //   // log("Status Code: ${response.statusCode}");
  //   log("Response Body: ${response.body}");
  //   log("========================");
  //
  //   return response;
  // } catch (e) {
  //   throw Exception("Error while fetching data");
  // }
}

/// Electricity logs Api ////

Future<http.Response> createLogApi(CreateLogBody createLogBody) async {
  try {
    var url = "api/Logs/CreateLog";
    var header = await Common.requestHeaderWithToken();
    return http
        .post(
      Uri(scheme: "https", host: AppUrl.AppDomain, path: url),
      body: json.encode(createLogBody),
      headers: header,
    )
        .then((http.Response response) async {
      final int statusCode = response.statusCode;

      return response;
    });
  } catch (e) {
    throw Exception("Error while fetching data");
  }
}

/// End ///
///
Future<ServicesListResponse> getServicesListApi() async {


  try {
    final String path = "api/Services/GetServiceList";
    final machineSerial = await Common.getMachineSerial();
    final response = await ApiClient.dio.post(
      path,
      // data: loginBody.toJson(),

      queryParameters: {
        "machineSerial": machineSerial,
      },
    );
    print(response.statusCode);
    final localMap = Map<String, dynamic>.from(response.data);
    final servicesResponse = ServicesListResponse.fromJson(localMap);
    return servicesResponse;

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
  //   var header = await Common.requestHeaderWithToken();
  //   var machineSerial = await Common.getMachineSerial();
  //   //print('machineSerial:: $machineSerial');
  //   return http
  //       .post(
  //     Uri(
  //       scheme: "https",
  //       host: AppUrl.AppDomain,
  //       path: "api/Services/GetServiceList",
  //       queryParameters: {
  //         "machineSerial": machineSerial,
  //       },
  //     ),
  //     headers: header,
  //   )
  //       .then((http.Response response) async {
  //     ServicesListResponse servicesListResponse =
  //         ServicesListResponse.fromJson(json.decode(response.body));
  //
  //     return servicesListResponse;
  //   });
  // } catch (e) {
  //   throw Exception("Error while fetching data");
  // }
}

Future<ServicesListResponse> getServiceBySearchTextApi(
    SearchForServiceBody serviceBody) async {
  try {
    var header = await Common.requestHeaderWithToken();
    return http
        .post(
            Uri(
              scheme: "https",
              host: AppUrl.AppDomain,
              path: "api/Services/GetServiceBySearchText",
            ),
            headers: header,
            body: json.encode(serviceBody))
        .then((http.Response response) async {
      final int statusCode = response.statusCode;
      //
      // //print("statusCodePartial**: " + statusCode.toString());
      // //print("resPartial**: " + response.body.toString());

      ServicesListResponse servicesListResponse =
          ServicesListResponse.fromJson(json.decode(response.body));

      return servicesListResponse;
    });
  } catch (e) {
    throw Exception("ServiceDetailsEx**: ${e.toString()}");
  }
}

Future<ServicesListResponse> getServiceDetailsListApi(String serviceId) async {
  try {
    var header = await Common.requestHeaderWithToken();
    var machineSerial = await Common.getMachineSerial();
    return http
        .post(
      Uri(
        scheme: "https",
        host: AppUrl.AppDomain,
        path: "api/Services/GetPartialServiceList/ServiceId/$serviceId",
        queryParameters: {
          "machineSerial": machineSerial,
        },
      ),
      headers: header,
    )
        .then((http.Response response) async {
      final int statusCode = response.statusCode;
      //
      // print("statusCodePartial**: " + statusCode.toString());
      // print("resPartial**: " + response.body.toString());

      ServicesListResponse servicesListResponse =
          ServicesListResponse.fromJson(json.decode(response.body));

      return servicesListResponse;
    });
  } catch (e) {
    throw Exception("ServiceDetailsEx**: ${e.toString()}");
  }
}

Future<ServicesListResponse> getPartialServicesListApi(
    String serviceId, bool isBulk) async {
  try {
    var header = await Common.requestHeaderWithToken();
    var machineSerial = await Common.getMachineSerial();
    return http
        .post(
      Uri(
        scheme: "https",
        host: AppUrl.AppDomain,
        path:
            "api/Services/GetPartialServiceList/ServiceId/$serviceId/ISBulk/$isBulk",
        queryParameters: {
          "machineSerial": machineSerial,
        },
      ),
      headers: header,
    )
        .then((http.Response response) async {
      final int statusCode = response.statusCode;
      ServicesListResponse servicesListResponse =
          ServicesListResponse.fromJson(json.decode(response.body));

      return servicesListResponse;
    });
  } catch (e) {
    throw Exception("PartialEx**: ${e.toString()}");
  }
}

Future<ServicesListResponse> getUnsavedItemsApi(String itemId, int type) async {
  // type 1 send category id to get providers, 2 send provider id to get services
  try {
    var header = await Common.requestHeaderWithToken();
    var machineSerial = await Common.getMachineSerial();
    return http
        .post(
      Uri(
        scheme: "https",
        host: AppUrl.AppDomain,
        path: "api/Services/GetPartialServiceList/ItemId/$itemId/Type/$type",
        queryParameters: {
          "machineSerial": machineSerial,
        },
      ),
      headers: header,
    )
        .then((http.Response response) async {
      final int statusCode = response.statusCode;
      //
      // print("statusCodePartial**: " + statusCode.toString());
      print("resUnsavedItems**: " + response.body.toString());

      ServicesListResponse servicesListResponse =
          ServicesListResponse.fromJson(json.decode(response.body));

      return servicesListResponse;
    });
  } catch (e) {
    throw Exception("UnsavedItemsEx**: ${e.toString()}");
  }
}

/// general Services Enquiry and Payment
Future<http.Response> enquiryServicesApi(
    String versionParam, EnquiryBody enquiryBody) async {
  try {
    // تشغيل جلب البيانات المحلية بالتوازي لتوفير الوقت
    final results = await Future.wait([
      Common.requestHeaderWithToken(),
      Common.getMachineSerial(),
    ]);

    final Map<String, String> header = results[0] as Map<String, String>;
    final String machineSerial = results[1] as String;

    final url = "api/V1/Transactions/Inquiry";
    final stopwatch = Stopwatch()..start();
    var response= await http.post(
      Uri(
        scheme: "https",
        host: AppUrl.AppDomain,
        path: url,
        queryParameters: {
          "machineSerial": machineSerial,
        },
      ),
      body: json.encode(enquiryBody),
      headers: header,
    ).timeout(
      const Duration(seconds: 30),
      onTimeout: () => http.Response('{"message": "انتهت مهلة الاتصال بالخادم"}', 408),
    );
    stopwatch.stop();

    // 3. طباعة الوقت المستغرق بالملّي ثانية في الـ Console
    //debugPrint("⏱️ الريكوست خد وقت بالظبط: ${stopwatch.elapsedMilliseconds} مللي ثانية");
    //debugPrint("⏱️ يعني بالثواني حوالي: ${(stopwatch.elapsedMilliseconds / 1000).toStringAsFixed(2)} ثانية");
    return response;

  } catch (e) {
    //debugPrint("Enquiry API Exception: $e");
    throw Exception("Error while fetching data: $e");
  }
}




Future<Response> enquiryServicesApi2(String versionParam, EnquiryBody enquiryBody) async {
  try {


    final String path = "api/V1/Transactions/Inquiry";
     log(enquiryBody.toJson().toString());

    // final sw = Stopwatch()..start();

    final machineSerial = await Common.getMachineSerial();
    // print("Serial: ${sw.elapsedMilliseconds}");

    final response = await ApiClient.dio.post(
      path,
      data: enquiryBody.toJson(),

      queryParameters: {
        "machineSerial": machineSerial,
      },
    );

    // print("API: ${sw.elapsedMilliseconds}");
    // sw.stop();
    // debugPrint("⏱️ بـ Dio الريكوست خد بالظبط: ${sw.elapsedMilliseconds} مللي ثانية");
    // debugPrint(response.data.toString());
    return response;

  } on DioException catch (e) {
    // debugPrint("Dio Enquiry Error: ${e.message} | Type: ${e.type}");
    if (e.type == DioExceptionType.connectionTimeout || e.type == DioExceptionType.receiveTimeout) {
      throw Exception("انتهت مهلة الاتصال بالخادم، يرجى المحاولة لاحقاً");
    }
    throw Exception("لا يمكن الوصول للمزود حالياً، شيك على الإنترنت");
  } catch (e) {
    // debugPrint("General API Exception: $e");
    throw Exception("حدث خطأ أثناء جلب البيانات");
  }
}
Future<Response> payServicesApi2(String version, PaymentBody paymentBody) async {
  try {


    final String path = "api/V1/Transactions/Payment";

    // final sw = Stopwatch()..start();

    final machineSerial = await Common.getMachineSerial();
    // print("Serial: ${sw.elapsedMilliseconds}");

    final response = await ApiClient.dio.post(
      path,
      data: paymentBody.toJson(),

      queryParameters: {
        "machineSerial": machineSerial,
      },
    );

    // print("API: ${sw.elapsedMilliseconds}");
    // sw.stop();
    // debugPrint("⏱️ بـ Dio الريكوست خد بالظبط: ${sw.elapsedMilliseconds} مللي ثانية");
    // debugPrint(response.data.toString());
    return response;

  } on DioException catch (e) {
    debugPrint("Dio Enquiry Error: ${e.message} | Type: ${e.type}");
    if (e.type == DioExceptionType.connectionTimeout || e.type == DioExceptionType.receiveTimeout) {
      throw Exception("انتهت مهلة الاتصال بالخادم، يرجى المحاولة لاحقاً");
    }
    throw Exception("لا يمكن الوصول للمزود حالياً، شيك على الإنترنت");
  } catch (e) {
    debugPrint("General API Exception: $e");
    throw Exception("حدث خطأ أثناء جلب البيانات");
  }
}









Future<http.Response> payServicesApi(
    String version, PaymentBody paymentBody) async {
  try {
    print(paymentBody);
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String version = prefs.getString(Common.Version) ?? "V1";
    var url = "api/V1/Transactions/Payment";
    var header = await Common.requestHeaderWithToken();
    var machineSerial = await Common.getMachineSerial();
    return http
        .post(
      Uri(
        scheme: "https",
        host: AppUrl.AppDomain,
        path: url,
        queryParameters: {
          "machineSerial": machineSerial,
        },
      ),
      body: json.encode(paymentBody),
      headers: header,
    )
        .timeout(const Duration(seconds: 120), onTimeout: () {
      return http.Response("Request Time Out", 408);
    }).then((http.Response response) async {
      final int statusCode = response.statusCode;
      print("body" + paymentBody.toJson().toString());
      //
      print("statusCode" + statusCode.toString());
      log("payServicesApi" + response.body.toString());

      return response;
    });
  } catch (e) {
    throw Exception("Error while fetching data");
  }
}

/// Utilities Cards Get Current Provider before enquiry
Future<CurrentServiceProviderResponse> getCurrentServiceProviderApi(
    String serviceIed) async {
  // type 1 send category id to get providers, 2 send provider id to get services
  try {
    var header = await Common.requestHeaderWithToken();
    var machineSerial = await Common.getMachineSerial();
    print("getMachineSerial: " + machineSerial);
    return http
        .post(
      Uri(
        scheme: "https",
        host: AppUrl.AppDomain,
        path:
            "api/Services/GetCurrentServiceProvider/ServiceId/$serviceIed/MachineSerial/$machineSerial",
      ),
      headers: header,
    )
        .then((http.Response response) async {
      final int statusCode = response.statusCode;

      print("getCurrentServiceProvider**: " + response.body.toString());

      CurrentServiceProviderResponse currentServiceProviderResponse =
          CurrentServiceProviderResponse.fromJson(json.decode(response.body));

      return currentServiceProviderResponse;
    });
  } catch (e) {
    print("getCurrentServiceProvider**: " + e.toString());
    throw Exception("getCurrentServiceProviderEx**: ${e.toString()}");
  }
}

/// Khales Services Enquiry and Payment
Future<http.Response> enquiryKhalesServicesApi(
    String version, KhalesEnquiryBody enquiryBody) async {
  try {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String version = prefs.getString(Common.Version) ?? "V1";
    var url = "api/V1/Transactions/Inquiry";
    var header = await Common.requestHeaderWithToken();
    var machineSerial = await Common.getMachineSerial();
    print('machineSerial:: $machineSerial');
    return http
        .post(
      Uri(
        scheme: "https",
        host: AppUrl.AppDomain,
        path: url,
      ),
      body: json.encode(enquiryBody),
      headers: header,
    )
        .timeout(const Duration(seconds: 120), onTimeout: () {
      return http.Response("Request Time Out", 408);
    }).then((http.Response response) async {
      final int statusCode = response.statusCode;
      // print("body" + enquiryBody.toJson().toString());
      //
      // print("statusCode" + statusCode.toString());
      // print("res" + response.body.toString());

      print(response.body);
      return response;
    });
  } catch (e) {
    throw Exception("Error while fetching data");
  }
}

Future<http.Response> payKhalesServicesApi(
    String version, KhalesPaymentBody paymentBody) async {
  try {
    print(paymentBody);
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String version = prefs.getString(Common.Version) ?? "V1";
    var url = "api/V1/Transactions/Payment";
    var header = await Common.requestHeaderWithToken();
    var machineSerial = await Common.getMachineSerial();
    return http
        .post(
      Uri(
        scheme: "https",
        host: AppUrl.AppDomain,
        path: url,
      ),
      body: json.encode(paymentBody),
      headers: header,
    )
        .timeout(const Duration(seconds: 120), onTimeout: () {
      return http.Response("Request Time Out", 408);
    }).then((http.Response response) async {
      final int statusCode = response.statusCode;
      // print("body" + paymentBody.toJson().toString());
      //
      // print("statusCode" + statusCode.toString());
      log("payServicesApi" + response.body.toString());

      return response;
    });
  } catch (e) {
    throw Exception("Error while fetching data");
  }
}

/// Damen Services Enquiry and Payment
Future<http.Response> enquiryDamenServicesApi(
    String version, DamenEnquiryBody enquiryBody) async {
  try {
    var url = "api/V1/Transactions/Inquiry";
    var header = await Common.requestHeaderWithToken();
    var machineSerial = await Common.getMachineSerial();
    return http
        .post(
      Uri(
        scheme: "https",
        host: AppUrl.AppDomain,
        path: url,
      ),
      body: json.encode(enquiryBody),
      headers: header,
    )
        .timeout(const Duration(seconds: 120), onTimeout: () {
      return http.Response("Request Time Out", 408);
    }).then((http.Response response) async {
      final int statusCode = response.statusCode;
      print(response.body);
      return response;
    });
  } catch (e) {
    throw Exception("Error while fetching data");
  }
}

Future<http.Response> payDamenServicesApi(
    String version, DamenPaymentBody paymentBody) async {
  try {
    var url = "api/V1/Transactions/Payment";
    var header = await Common.requestHeaderWithToken();
    var machineSerial = await Common.getMachineSerial();
    return http
        .post(
      Uri(
        scheme: "https",
        host: AppUrl.AppDomain,
        path: url,
      ),
      body: json.encode(paymentBody),
      headers: header,
    )
        .timeout(const Duration(seconds: 120), onTimeout: () {
      return http.Response("Request Time Out", 408);
    }).then((http.Response response) async {
      final int statusCode = response.statusCode;
      return response;
    });
  } on TimeoutException catch (_) {
    throw Exception("Request Time Out");
  } on SocketException catch (_) {
    throw Exception("Socket Time Out");
  } catch (e) {
    throw Exception("Error while fetching data");
  }
}

/// Fawry Services Enquiry and Payment
Future<http.Response> enquiryFawryServicesApi(
    String version, FawryEnquiryBody enquiryBody) async {
  try {
    var url = "api/V1/Transactions/Inquiry";
    var header = await Common.requestHeaderWithToken();
    var machineSerial = await Common.getMachineSerial();
    return http
        .post(
      Uri(
        scheme: "https",
        host: AppUrl.AppDomain,
        path: url,
      ),
      body: json.encode(enquiryBody),
      headers: header,
    )
        .timeout(const Duration(seconds: 180), onTimeout: () {
      return http.Response("Request Time Out", 408);
    }).then((http.Response response) async {
      final int statusCode = response.statusCode;

      print(response.body);
      return response;
    });
  } catch (e) {
    throw Exception("Error while fetching data");
  }
}

Future<http.Response> payFawryServicesApi(
    String version, FawryPaymentBody paymentBody) async {
  try {
    var url = "api/V1/Transactions/Payment";
    var header = await Common.requestHeaderWithToken();
    var machineSerial = await Common.getMachineSerial();
    return http
        .post(
      Uri(
        scheme: "https",
        host: AppUrl.AppDomain,
        path: url,
      ),
      body: json.encode(paymentBody),
      headers: header,
    )
        .timeout(const Duration(seconds: 180), onTimeout: () {
      return http.Response("Request Time Out", 408);
    }).then((http.Response response) async {
      return response;
    });
  } on TimeoutException catch (_) {
    throw Exception("Request Time Out");
  } on SocketException catch (_) {
    throw Exception("Socket Time Out");
  } catch (e) {
    throw Exception("Error while fetching data");
  }
}

/// CM Services Enquiry and Payment
Future<http.Response> enquiryCMServicesApi(
    String version, CMEnquiryBody enquiryBody) async {
  try {
    var url = "api/V1/Transactions/Inquiry";
    var header = await Common.requestHeaderWithToken();
    return http
        .post(
      Uri(
        scheme: "https",
        host: AppUrl.AppDomain,
        path: url,
      ),
      body: json.encode(enquiryBody),
      headers: header,
    )
        .timeout(const Duration(seconds: 180), onTimeout: () {
      return http.Response("Request Time Out", 408);
    }).then((http.Response response) async {
      final int statusCode = response.statusCode;

      print(response.body);
      return response;
    });
  } catch (e) {
    throw Exception("Error while fetching data");
  }
}

Future<http.Response> payCMServicesApi(
    String version, CMPaymentBody paymentBody) async {
  try {
    var url = "api/V1/Transactions/Payment";
    var header = await Common.requestHeaderWithToken();
    var machineSerial = await Common.getMachineSerial();
    return http
        .post(
      Uri(
        scheme: "https",
        host: AppUrl.AppDomain,
        path: url,
      ),
      body: json.encode(paymentBody),
      headers: header,
    )
        .timeout(const Duration(seconds: 180), onTimeout: () {
      return http.Response("Request Time Out", 408);
    }).then((http.Response response) async {
      return response;
    });
  } on TimeoutException catch (_) {
    throw Exception("Request Time Out");
  } on SocketException catch (_) {
    throw Exception("Socket Time Out");
  } catch (e) {
    throw Exception("Error while fetching data");
  }
}

Future<CalculateFessResponse> CalculateFeesApi(
    String Amount, String ServiceId, String PaymentBillInfo) async {
  try {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    print(ServiceId);
    var url = "/api/V1/Transactions/CalculateFess";
    var header = await Common.requestHeaderWithToken();
    var machineSerial = await Common.getMachineSerial();
    return http
        .post(
      Uri(
        scheme: "https",
        host: AppUrl.AppDomain,
        path: url,
        queryParameters: {
          "machineSerial": machineSerial,
        },
      ),
      body: jsonEncode(<String, String>{
        'Amount': Amount,
        'ServiceId': ServiceId,
        'PaymentBillInfo': PaymentBillInfo,
      }),
      headers: header,
    )
        .then((http.Response response) async {
      CalculateFessResponse calculateFessResponse =
          CalculateFessResponse.fromJson(json.decode(response.body));

      return calculateFessResponse;
    });
  } catch (e) {
    throw Exception("Error while fetching data");
  }
}

Future<http.Response> reversalCardEelectricityApi(
    String PaymentBillInfo) async {
  try {
    print(PaymentBillInfo);
    SharedPreferences prefs = await SharedPreferences.getInstance();
    var url = "api/V1/Transactions/Reversal/CardEelectricity/8";
    var header = await Common.requestHeaderWithToken();
    return http
        .post(
      Uri(scheme: "https", host: AppUrl.AppDomain, path: url),
      body: jsonEncode(<String, String>{
        'PaymentBillInfo': PaymentBillInfo,
      }),
      headers: header,
    )
        .timeout(const Duration(seconds: 120), onTimeout: () {
      return http.Response("Request Time Out", 408);
    }).then((http.Response response) async {
      return response;
    });
  } catch (e) {
    throw Exception("Error while fetching data");
  }
}

Future<http.Response> reversalDamenCardApi(
    String PaymentBillInfo, bool chargeStatus) async {
  try {
    print(PaymentBillInfo);
    SharedPreferences prefs = await SharedPreferences.getInstance();
    var url = "api/V1/Transactions/Reversal/CardEelectricity/10";
    var header = await Common.requestHeaderWithToken();
    return http
        .post(
      Uri(scheme: "https", host: AppUrl.AppDomain, path: url),
      body: jsonEncode(<String, dynamic>{
        'PaymentBillInfo': PaymentBillInfo,
        'ChargeStatus': chargeStatus,
      }),
      headers: header,
    )
        .timeout(const Duration(seconds: 120), onTimeout: () {
      return http.Response("Request Time Out", 408);
    }).then((http.Response response) async {
      return response;
    });
  } catch (e) {
    throw Exception("Error while fetching data");
  }
}

Future<http.Response> reversalCardElectricityFawryApi(
    String PaymentBillInfo) async {
  try {
    print(PaymentBillInfo);
    SharedPreferences prefs = await SharedPreferences.getInstance();
    var url = "api/V1/Transactions/Reversal/CardEelectricity/2";
    var header = await Common.requestHeaderWithToken();
    return http
        .post(
      Uri(scheme: "https", host: AppUrl.AppDomain, path: url),
      body: jsonEncode(<String, String>{
        'PaymentBillInfo': PaymentBillInfo,
      }),
      headers: header,
    )
        .timeout(const Duration(seconds: 180), onTimeout: () {
      return http.Response("Request Time Out", 408);
    }).then((http.Response response) async {
      return response;
    });
  } catch (e) {
    throw Exception("Error while fetching data");
  }
}
