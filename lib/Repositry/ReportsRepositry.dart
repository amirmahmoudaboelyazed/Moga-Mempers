import 'dart:convert';
import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:http/http.dart' as http;
import 'package:mogapayment/Model/Body/ReportsBody/BillsReportsBody.dart';
import 'package:mogapayment/Model/Body/ServicesBody/CreateLogBody.dart';
import 'package:mogapayment/Model/Body/ReportsBody/CreditMovementsReportBody.dart';
import 'package:mogapayment/Model/Body/ReportsBody/NewReports/BillsReportsNewBody.dart';
import 'package:mogapayment/Model/Body/ReportsBody/NewReports/CreditMovementsReportNewBody.dart';
import 'package:mogapayment/Model/Body/ReportsBody/PrintBody.dart';
import 'package:mogapayment/Utils/AppUrl.dart';
import 'package:mogapayment/Utils/Common.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../Model/Body/ReportsBody/DailyCreditBody.dart';
import '../Model/Body/ReportsBody/DetailedReportBody.dart';
import 'ApiClient.dart';


/// Moga New Reports With Paging ///

Future<http.Response> getBillsReportsNewApi( BillsReportsNewBody billsReportsBody) async {
  try {

    var url = "api/V2/Reports/GetBills";
    var header = await Common.requestHeaderWithToken();
    return http
        .post(
      Uri(scheme: "https", host: AppUrl.AppDomain, path: url),
      body: json.encode(billsReportsBody),
      headers: header,
    )
        .then((http.Response response) async {
      return response;
    });
  } catch (e) {
    throw Exception("Error while fetching data");
  }
}

Future<Response> getCreditMovementsReportNewApi( CreditMovementsReportNewBody body) async {

  try {
    final String path = "api/V2/Reports/GetCreditMovementsReport";
    final machineSerial = await Common.getMachineSerial();
    final response = await ApiClient.dio.post(
      path,
      data: body.toJson(),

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
  //   var url = "api/V2/Reports/GetCreditMovementsReport";
  //
  //   var header = await Common.requestHeaderWithToken();
  //   return http
  //       .post(
  //     Uri(scheme: "https", host: AppUrl.AppDomain, path: url),
  //     body: json.encode(body),
  //     headers: header,
  //   )
  //       .then((http.Response response) async {
  //     return response;
  //   });
  // } catch (e) {
  //   throw Exception("Error while fetching data");
  // }
}
/// End ///

Future<http.Response> getBillsReportsApi(String version, BillsReportsBody billsReportsBody) async {
  try {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String version=   prefs.getString(Common.Version)??"V1";
    var url = "api/V1/Reports/GetBills";
    var header = await Common.requestHeaderWithToken();
    return http
        .post(
      Uri(scheme: "https", host: AppUrl.AppDomain, path: url),
      body: json.encode(billsReportsBody),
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

Future<http.Response> getArchivedBillsReportsApi(
    String version, BillsReportsBody billsReportsBody) async {
  try {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String version = prefs.getString(Common.Version) ?? "V1";
    var url = "api/V1/Archive/Reports/GetBills";
    var header = await Common.requestHeaderWithToken();
    return http
        .post(
      Uri(scheme: "https", host: AppUrl.AppDomain, path: url),
      body: json.encode(billsReportsBody),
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

Future<Response> getCreditMovementsReportApi(String version, CreditMovementsReportBody body) async {
  try {
    final String path = "api/V1/Reports/GetCreditMovementsReport";
    final machineSerial = await Common.getMachineSerial();
    final response = await ApiClient.dio.post(
      path,
      data: body.toJson(),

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
}

Future<http.Response> getArchivedCreditMovementsReportApi(
    String version, CreditMovementsReportBody body) async {
  try {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String version = prefs.getString(Common.Version) ?? "V1";
    print(version);
    var url = "api/V1/Archive/Reports/GetCreditMovementsReport";

    var header = await Common.requestHeaderWithToken();
    return http
        .post(
      Uri(scheme: "https", host: AppUrl.AppDomain, path: url),
      body: json.encode(body),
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

Future<http.Response> getBillsByIdReportApi(PrintBody body) async {
  try {

    var url = "api/V1/Reports/GetByOperationNumberReport";

    var header = await Common.requestHeaderWithToken();
    return http
        .post(
      Uri(scheme: "https", host: AppUrl.AppDomain, path: url),
      body: json.encode(body),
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

Future<http.Response> reportDetailsApi(String version, PrintBody body) async {
  try {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String version=   prefs.getString(Common.Version)??"V1";
    var url = "api/V1/Transactions/Print";
    var header = await Common.requestHeaderWithToken();
    return http
        .post(
      Uri(scheme: "https", host: AppUrl.AppDomain, path: url),
      body: json.encode(body),
      headers: header,
    )
        .then((http.Response response) async {
      return response;
    });
  } catch (e) {
    throw Exception("Error while fetching data");
  }
}

Future<http.Response> archivedReportDetailsApi(String version, PrintBody body) async {
  try {
    var url = "api/V1/Transactions/Archive/Print";
    var header = await Common.requestHeaderWithToken();
    return http
        .post(
      Uri(scheme: "https", host: AppUrl.AppDomain, path: url),
      body: json.encode(body),
      headers: header,
    )
        .then((http.Response response) async {
      log("archivedReportDetails: ${response.body.toString()}");
      return response;
    });
  } catch (e) {
    log("archivedReportDetailsEx: ${e.toString()}");
    throw Exception("Error while fetching data");
  }
}


Future<http.Response> printMogaResit(String version, PrintBody body) async {
  try {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String version = prefs.getString(Common.Version) ?? "V1";
    var url = "api/V1/Transactions/PrintMogaResit";
    var header = await Common.requestHeaderWithToken();
    return http
        .post(
      Uri(scheme: "https", host: AppUrl.AppDomain, path: url),
      body: json.encode(body),
      headers: header,
    )
        .then((http.Response response) async {
      log("PrintMogaResitBody: ${response.body.toString()}");
      return response;
    });
  } catch (e) {
    throw Exception("Error while fetching data");
  }
}


Future<http.Response> archivedPrintMogaResitApi(String version, PrintBody body) async {
  try {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String version = prefs.getString(Common.Version) ?? "V1";
    var url = "api/V1/Transactions/Archive/PrintMogaResit";
    var header = await Common.requestHeaderWithToken();
    return http
        .post(
      Uri(scheme: "https", host: AppUrl.AppDomain, path: url),
      body: json.encode(body),
      headers: header,
    )
        .then((http.Response response) async {
      log("PrintMogaResitBody: ${response.body.toString()}");
      return response;
    });
  } catch (e) {
    throw Exception("Error while fetching data");
  }
}

Future<http.Response> getPendingBillsApi() async {
  try {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String version=   prefs.getString(Common.Version)??"V1";
    var url = "api/V1/Transactions/GetPending";
    var header = await Common.requestHeaderWithToken();
    return http
        .post(
      Uri(scheme: "https", host: AppUrl.AppDomain, path: url),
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
Future<http.Response> getDailyCreditApi(
    DailyCreditBody body) async {
  try {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    var url = "api/V1/Reports/GetDailyTransactionsV2";
    var header = await Common.requestHeaderWithToken();
    return http
        .post(
      Uri(scheme: "https", host: AppUrl.AppDomain, path: url),
      body: json.encode(body),
      headers: header,
    )
        .then((http.Response response) async {
      final int statusCode = response.statusCode;
      print("Daily Credit Response:" + response.body.toString());
      return response;
    });
  } catch (e) {
    throw Exception("Error while fetching data");
  }
}

Future<http.Response> getDetailedReportApi(
    DetailedReportBody body) async {
  try {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String version=   prefs.getString(Common.Version)??"V1";
    var url = "api/V1/Reports/GetTotalsByCategory";
    var header = await Common.requestHeaderWithToken();
    return http
        .post(
      Uri(scheme: "https", host: AppUrl.AppDomain, path: url),
      body: json.encode(body),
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

////////////// ResellerRequestedCreditReport ///////////

Future<http.Response> getResellerRequestedCreditReportApi(CreditMovementsReportBody body) async {
  try {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String version=   prefs.getString(Common.Version)??"V1";
    var url = "api/V1/Reports/GetResellerRequestedCreditReport";

    var header = await Common.requestHeaderWithToken();
    return http
        .post(
      Uri(scheme: "https", host: AppUrl.AppDomain, path: url),
      body: json.encode(body),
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
Future<http.Response> getResellerRequestedCreditDetailsApi(CreditMovementsReportBody body) async {
  try {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String version=   prefs.getString(Common.Version)??"V1";
    var url = "api/V1/Reports/GetDashbordRequestedCreditMovementsDetialesReport";

    var header = await Common.requestHeaderWithToken();
    return http
        .post(
      Uri(scheme: "https", host: AppUrl.AppDomain, path: url),
      body: json.encode(body),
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
Future<http.Response> getMandoubRequestedCreditReportApi(CreditMovementsReportBody body) async {
  try {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String version=   prefs.getString(Common.Version)??"V1";
    var url = "api/V1/Reports/GetMandoubRequestedCreditReport";

    var header = await Common.requestHeaderWithToken();
    return http
        .post(
      Uri(scheme: "https", host: AppUrl.AppDomain, path: url),
      body: json.encode(body),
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
