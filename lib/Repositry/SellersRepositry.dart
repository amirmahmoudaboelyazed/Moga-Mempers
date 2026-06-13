import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:mogapayment/Model/Body/SellersBody/airTimeTransfer.dart';
import 'package:mogapayment/Model/Response/SellersResponse/LinkDevices/GetLoggedSessionsResponse.dart';
import 'package:mogapayment/Model/Response/SellersResponse/LinkDevices/LinkWebDeviceResponse.dart';
import 'package:mogapayment/Model/Response/SellersResponse/LinkDevices/LogoutWebSessionBody.dart';
import 'package:mogapayment/Ui/Utils/UtilsFunctions.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../Model/Body/SellersBody/CreateNewAgentUnderAgentBody.dart';
import '../Model/Body/SellersBody/GetGoldenPointsReportsBody.dart';
import '../Model/Body/SellersBody/add_deposit_body.dart';
import '../Model/Body/SellersBody/get_deposits_body.dart';
import '../Model/Body/SellersBody/transfer_body.dart';
import '../Model/Body/Tickets/add_ticket.dart';
import '../Model/Body/Tickets/get_all_tickets.dart';
import '../Model/Response/HomeResponse/banks_response.dart';
import '../Model/Response/HomeResponse/credit_response.dart';
import '../Model/Response/SellersResponse/ResellerAssignMachine.dart';
import '../Model/Response/SellersResponse/merchant_list_response.dart';
import '../Model/Response/Tickets/ticket_types.dart';
import '../Utils/AppUrl.dart';
import '../Utils/Common.dart';
import 'ApiClient.dart';

Future<http.Response> createNewAgentApi(
    CreateNewAgentUnderAgentBody body) async {
  try {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String version = prefs.getString(Common.Version) ?? "V1";
    var url = "api/V1/Agent/CreateNewAgentUnderAgent";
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
    print("e" + e.toString());

    throw Exception("Error while fetching data");
  }
}

Future<MerchantListResponse> getMyAgentsApi() async {
  try {
    var url = "api/V1/Agent/GetMyAgents";
    var header = await Common.requestHeaderWithToken();
    return http
        .get(
      Uri(scheme: "https", host: AppUrl.AppDomain, path: url),
      headers: header,
    )
        .then((http.Response response) async {
      final int statusCode = response.statusCode;

      MerchantListResponse merchantListResponse =
          MerchantListResponse.fromJson(json.decode(response.body));
      return merchantListResponse;
    });
  } catch (e) {
    throw Exception("Error while fetching data");
  }
}

Future<BanksResponse> getBanksApi() async {
  try {
    var url = "api/V1/Bank/GetAll";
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

      BanksResponse banksResponse =
          BanksResponse.fromJson(json.decode(response.body));
      return banksResponse;
    });
  } catch (e) {
    throw Exception("Error while fetching data");
  }
}

Future<CreditResponse> getCreditApi() async {
  try {
    final String path = "api/V1/Credit/GetAll";
    final response = await ApiClient.dio.get(
      path,

    );
    final localMap = Map<String, dynamic>.from(response.data);
    final creditResponse = CreditResponse.fromJson(localMap);
    return creditResponse;
  } on DioException catch (e) {
    if (e.type == DioExceptionType.connectionTimeout ||
        e.type == DioExceptionType.receiveTimeout) {
      throw Exception("انتهت مهلة الاتصال بالخادم، يرجى المحاولة لاحقاً");
    }
    throw Exception("لا يمكن الوصول للمزود حالياً، شيك على الإنترنت");
  } catch (e) {
    throw Exception("حدث خطأ أثناء جلب البيانات");
  }

  // try {
  //   var url = "api/V1/Credit/GetAll";
  //   var header = await Common.requestHeaderWithToken();
  //   return http
  //       .get(
  //     Uri(scheme: "https", host: AppUrl.AppDomain, path: url),
  //     headers: header,
  //   )
  //       .then((http.Response response) async {
  //     print("statusCode" + response.statusCode.toString());
  //     print("res" + response.body.toString());
  //     // UtilsFunctions.createToast(response.body.toString());
  //
  //     CreditResponse creditResponse =
  //         CreditResponse.fromJson(json.decode(response.body));
  //     return creditResponse;
  //   });
  // } catch (e) {
  //   throw Exception("Error while fetching data");
  // }
}

Future<http.Response> addDepositApi(AddDepositBody body) async {
  try {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String version = prefs.getString(Common.Version) ?? "V1";
    var url = "api/V1/Bank/Deposit/AddNew";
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
    print("e" + e.toString());

    throw Exception("Error while fetching data");
  }
}

Future<http.Response> transferCreditApi(TransferBody body) async {
  try {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String version = prefs.getString(Common.Version) ?? "V1";
    var url = "api/V1/RequestedCredit/TransferCreditFromResellerToMandoub";
    var header = await Common.requestHeaderWithToken();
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

//////////////////// transfer air time credit /////////////
Future<http.Response> airTimeCreditTransferApi(AirTimeTransferBody body) async {
  try {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String version = prefs.getString(Common.Version) ?? "V1";
    var url = "api/V1/Credit/TransferFromServiceToAirTime";
    var header = await Common.requestHeaderWithToken();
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

Future<http.Response> getUserByCodeApi(String id) async {
  try {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String version = prefs.getString(Common.Version) ?? "V1";
    var url = "api/V1/Credit/GetUserFullName/UserCode/$id";
    var header = await Common.requestHeaderWithToken();
    return http
        .post(
      Uri(scheme: "https", host: AppUrl.AppDomain, path: url),
      headers: header,
    )
        .then((http.Response response) async {
      final int statusCode = response.statusCode;
      print("statusCode" + statusCode.toString());
      print("res" + response.body.toString());

      return response;
    });
  } catch (e) {
    throw Exception("Error while fetching data");
  }
}

Future<http.Response> getDepositsReportApi(GetDepositBody body) async {
  try {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String version = prefs.getString(Common.Version) ?? "V1";
    var url = "api/V1/Bank/Deposit/GetAllBankDepositReport";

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

Future<CreditResponse> getAllDepositStatusApi() async {
  try {
    var url = "api/V1/Bank/Deposit/GetAllDepositStatus";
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

      CreditResponse creditResponse =
          CreditResponse.fromJson(json.decode(response.body));
      return creditResponse;
    });
  } catch (e) {
    throw Exception("Error while fetching data");
  }
}

///////////////////// Tickets //////////////////

Future<TicketTypes> getTicketTypeApi() async {
  try {
    var url = "api/V1/TicketType/GetData";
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

      TicketTypes ticketTypes =
          TicketTypes.fromJson(json.decode(response.body));
      return ticketTypes;
    });
  } catch (e) {
    throw Exception("Error while fetching data");
  }
}

Future<http.Response> addTicketApi(AddTicketBody body) async {
  try {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String version = prefs.getString(Common.Version) ?? "V1";
    var url = "api/V1/Ticket/AddTicket";
    var header = await Common.requestHeaderWithToken();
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

Future<http.Response> getAllTicketsReportApi(AllTicketsReportBody body) async {
  try {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String version = prefs.getString(Common.Version) ?? "V1";
    var url = "api/V1/Ticket/GetAllTicketsReport";
    var header = await Common.requestHeaderWithToken();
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

Future<http.Response> addCommentApi(ticketId, comment) async {
  try {
    var body = {
      "ticketId": ticketId.toString(),
      "comment": comment,
      "userId": "0"
    };

    SharedPreferences prefs = await SharedPreferences.getInstance();
    String version = prefs.getString(Common.Version) ?? "V1";
    var url = "api/V1/Ticket/AddComment";
    var header = await Common.requestHeaderWithToken();
    return http
        .post(
      Uri(scheme: "https", host: AppUrl.AppDomain, path: url),
      body: json.encode(body),
      headers: header,
    )
        .then((http.Response response) async {
      final int statusCode = response.statusCode;
      print("statusCode" + statusCode.toString());
      print("res" + response.body.toString());

      return response;
    });
  } catch (e) {
    throw Exception("Error while fetching data");
  }
}

Future<ResellerAssignMachineDetails> getMachineDetailsApi(id) async {
  try {
    var url = "api/V1/MachineStore/GetResellerAssignMachine/ResellerCode/$id";
    var header = await Common.requestHeaderWithToken();
    return http
        .get(
      Uri(scheme: "https", host: AppUrl.AppDomain, path: url),
      headers: header,
    )
        .then((http.Response response) async {
      final int statusCode = response.statusCode;

      ResellerAssignMachineDetails details =
          ResellerAssignMachineDetails.fromJson(json.decode(response.body));
      return details;
    });
  } catch (e) {
    throw Exception("Error while fetching data");
  }
}

/// Link Api Companies With QR ///

Future<GetLoggedSessionsResponse> getLinkedDevicesApi() async {
  try {
    var url = "api/account/GetLoggedSessions";
    var header = await Common.requestHeaderWithToken();
    return http
        .get(
      Uri(scheme: "https", host: AppUrl.AppDomain, path: url),
      headers: header,
    )
        .then((http.Response response) async {
      final int statusCode = response.statusCode;

      GetLoggedSessionsResponse details =
          GetLoggedSessionsResponse.fromJson(json.decode(response.body));
      return details;
    });
  } catch (e) {
    throw Exception("Error while fetching data");
  }
}

Future<LinkWebDeviceResponse> linkNewDeviceApi(String QrCode) async {
  try {
    var body = {"QRCodeValue": QrCode};
    var url = "api/account/LinkWebDevice";
    var header = await Common.requestHeaderWithToken();
    return http
        .post(
      Uri(scheme: "https", host: AppUrl.AppDomain, path: url),
      body: json.encode(body),
      headers: header,
    )
        .then((http.Response response) async {
      final int statusCode = response.statusCode;
      LinkWebDeviceResponse details =
          LinkWebDeviceResponse.fromJson(json.decode(response.body));
      return details;
    });
  } catch (e) {
    throw Exception("Error while fetching data");
  }
}

Future<http.Response> logoutDeviceApi(LinkedDevicesData data) async {
  try {
    var body = {
      "Id": data.id,
      "BrowserName": data.browserName,
      "Platform": data.platform,
    };
    var url = "api/account/LogoutWebSession";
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

Future<http.Response> getWebTempCodeApi() async {
  try {
    var url = "api/V1/Agent/GetWebTempCode";
    var header = await Common.requestHeaderWithToken();
    return http
        .get(
      Uri(scheme: "https", host: AppUrl.AppDomain, path: url),
      headers: header,
    )
        .then((http.Response response) async {
      print("res" + response.body.toString());
      return response;
    });
  } catch (e) {
    throw Exception("Error while fetching data");
  }
}

/// Seller Golden Points Apis ///

Future<Response> getGoldenPointsApi() async {
  try {
    final String path = "api/GoldenPoints/GetGoldenPointsCredit";
    final machineSerial = await Common.getMachineSerial();
    final response = await ApiClient.dio.get(
      path,
      // data: body.toJson(),

      queryParameters: {
        "machineSerial": machineSerial,
      },
    );

    return response;
  } on DioException catch (e) {
    if (e.type == DioExceptionType.connectionTimeout ||
        e.type == DioExceptionType.receiveTimeout) {
      throw Exception("انتهت مهلة الاتصال بالخادم، يرجى المحاولة لاحقاً");
    }
    throw Exception("لا يمكن الوصول للمزود حالياً، شيك على الإنترنت");
  } catch (e) {
    print(e);
    throw Exception("حدث خطأ أثناء جلب البيانات");
  }

  // try {
  //
  //   var url ="api/GoldenPoints/GetGoldenPointsCredit";
  //   var header = await Common.requestHeaderWithToken();
  //   return http
  //       .get(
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

Future<http.Response> transferGoldenPointsApi(
    int pointsOffersId, int categoryId) async {
  try {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String version = prefs.getString(Common.Version) ?? "V1";
    var url =
        "api/GoldenPoints/CreateNewTransferGoldenPoint/PointsOffersId/$pointsOffersId/CategoryId/$categoryId";
    var header = await Common.requestHeaderWithToken();
    return http
        .post(
      Uri(scheme: "https", host: AppUrl.AppDomain, path: url),
      headers: header,
    )
        .then((http.Response response) async {
      final int statusCode = response.statusCode;
      print("statusCode" + statusCode.toString());
      print("res" + response.body.toString());

      return response;
    });
  } catch (e) {
    throw Exception("Error while fetching data");
  }
}

Future<http.Response> getGoldenPointsCreditMovementsReportApi(
    GetGoldenPointsReportsBody body) async {
  try {
    var url = "api/GoldenPoints/GetGoldenPointsCreditMovementsReport";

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
