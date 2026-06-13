import 'dart:convert';
import 'dart:developer';

import 'package:device_info/device_info.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;
import 'package:mogapayment/Model/Body/ReportsBody/BillsReportsBody.dart';
import 'package:mogapayment/Model/Body/ReportsBody/CreditMovementsReportBody.dart';
import 'package:mogapayment/Model/Body/ReportsBody/NewReports/CreditMovementsReportNewBody.dart';
import 'package:mogapayment/Model/Body/ReportsBody/PrintBody.dart';
import 'package:mogapayment/Model/Response/ReportsResponse/BillsByIdReportResponse.dart';
import 'package:mogapayment/Model/Response/ReportsResponse/BillsReportsResponse.dart';
import 'package:mogapayment/Model/Response/ReportsResponse/CreditMovementsReportResponse.dart';
import 'package:mogapayment/Model/Response/ReportsResponse/PendingBillsResponse.dart';
import 'package:mogapayment/Model/Response/ReportsResponse/PrintResponse.dart';
import 'package:mogapayment/Repositry/ReportsRepositry.dart';
import 'package:mogapayment/Repositry/ServicesRepositry.dart';
import 'package:mogapayment/Ui/Screens/Authoriation/Login.dart';
import 'package:mogapayment/Ui/Screens/Reports/ArchivedBillsReports/ArchivedBillsReportsResult.dart';
import 'package:mogapayment/Ui/Screens/Reports/ArchivedCreditMovementsReport/ArchivedCreditMovementsReportResult.dart';
import 'package:mogapayment/Ui/Screens/Reports/ArchivedCreditMovementsReport/ArchivedCreditMovmentReportDetails.dart';
import 'package:mogapayment/Ui/Screens/Reports/BillsReports/BillsReportsResult.dart';
import 'package:mogapayment/Ui/Screens/Reports/CreditMovementsReport/CreditMovementsReportResult.dart';
import 'package:mogapayment/Ui/Screens/Reports/CreditMovementsReport/CreditMovmentReportDetails.dart';
import 'package:mogapayment/Ui/Utils/Progress.dart';
import 'package:mogapayment/Ui/Utils/UtilsFunctions.dart';
import 'package:mogapayment/Utils/Common.dart';
import 'package:mogapayment/Utils/Language/translation_strings.dart';
import 'package:printerpay/printerpay.dart';

import '../../Model/Body/ReportsBody/DailyCreditBody.dart';
import '../../Model/Body/ReportsBody/DetailedReportBody.dart';
import '../../Model/General/DetailsPayModel.dart';
import '../../Model/Response/ReportsResponse/DailyCredit/DailyCreditResponse.dart';
import '../../Model/Response/ReportsResponse/DetailedReportResponse.dart';
import '../../Model/Response/ReportsResponse/GetMandoubRequestedCreditResponse.dart';
import '../../Model/Response/ReportsResponse/MandoubRequestedCreditResults.dart';
import '../../Model/Response/ReportsResponse/RequestedCreditMovementsDetialesResponse.dart';
import '../../Model/Response/ReportsResponse/ResellerRequestedCreditReportResponse.dart';
import '../../Model/Response/ServicesResponse/MainPrintResponse.dart';
import '../../Ui/Screens/Reports/CreditMovementsReport/CreditMovmentReportForCashDetails.dart';
import '../../Ui/Screens/Reports/DetailedReport/DetailedReportResult.dart';
import '../../Ui/Screens/Reports/RePrintCardsReport/RePrintCardsReportResult.dart';
import '../../Ui/Screens/SellersServices/TermBalance/ResellerRequestedCreditDetails.dart';
import '../../Ui/Screens/SellersServices/TermBalance/ResellerRequestedCreditReportResult.dart';

part 'ReportsState.dart';

class ReportsCubit extends Cubit<ReportsState> {
  ReportsCubit() : super(InitialReportsState());

  static ReportsCubit get(context) => BlocProvider.of(context);

  /// Moga New Reports With Paging ///

  List<dynamic> _reports = []; // Store all reports
  int _page = 0; // Pagination
  final int _pageSize = 10; // Page size (10 items per request)
  bool _isLoading = false; // Prevent multiple API calls

  getCreditMovementReportsNew(
      BuildContext context, CreditMovementsReportNewBody body) async {
    try {
      var response = await getCreditMovementsReportNewApi(body);
      final statusCode = response.statusCode;
      // print(response.body);
      Progress.dismiss();
      if (statusCode == 200) {
        // log("response.body: ${response.body} ");
        // CreditMovementsReportResponse creditMovementsReportResponse =
        //     CreditMovementsReportResponse.fromJson(json.decode(response.body));

        final localMap = Map<String, dynamic>.from(response.data);
        final creditMovementsReportResponse =
            CreditMovementsReportResponse.fromJson(localMap);

        if (creditMovementsReportResponse.code == 200) {
          // Navigator.push(
          //     context,
          //     MaterialPageRoute(
          //         builder: (context) => CreditMovementsReportResultNew(
          //             creditMovementsReportResponse.data!, String.fromCharCode(body.userCode!))));
        } else {
          UtilsFunctions.createToast(creditMovementsReportResponse.message!);
        }
      } else if (statusCode == 401) {
        Common.logout();
        Navigator.pushAndRemoveUntil<dynamic>(
          context,
          MaterialPageRoute<dynamic>(
            builder: (BuildContext context) => Login(),
          ),
          (route) => false,
        );
      } else {
        UtilsFunctions.createToast(
            Translations.of(context)!.errorPleaseTryAgain);
      }
    } catch (e) {
      print("e" + e.toString());
      Progress.dismiss();
      UtilsFunctions.createToast(Translations.of(context)!.errorPleaseTryAgain);
    }
  }

  // /////////////
  // Future<void> fetchReports({
  //   required String fromDate,
  //   required String toDate,
  //   required String userCode,
  //   required String creditType,
  // }) async {
  //   if (_isLoading) return; // Avoid multiple requests
  //   _isLoading = true;
  //
  //   if (_page == 0) {
  //     emit(ReportsLoading());
  //   }
  //
  //   try {
  //     final response = await http.post(
  //       Uri.parse(apiUrl),
  //       headers: {"Content-Type": "application/json"},
  //       body: jsonEncode({
  //         "from_date": fromDate,
  //         "to_date": toDate,
  //         "page_size": _pageSize,
  //         "skip": _page * _pageSize,
  //         "user_code": userCode,
  //         "credit_type": creditType
  //       }),
  //     );
  //
  //     if (response.statusCode == 200) {
  //       final data = jsonDecode(response.body);
  //       final List<dynamic> newReports = data["reports"] ?? [];
  //
  //       _reports.addAll(newReports);
  //       _page++; // Move to next page
  //
  //       emit(ReportsLoaded(
  //         reports: _reports,
  //         hasMore: newReports.length == _pageSize, // If fewer items returned, no more pages
  //       ));
  //     } else {
  //       emit(ReportsError("Failed to load reports"));
  //     }
  //   } catch (e) {
  //     emit(ReportsError("Error: $e"));
  //   } finally {
  //     _isLoading = false;
  //   }
  // }
  //
  // void reset() {
  //   _reports.clear();
  //   _page = 0;
  //   emit(ReportsInitial());
  // }
  /// End ///

  /// Old Reports
  getBillsReports(BuildContext context, String version,
      BillsReportsBody billsReportsBody) async {
    try {
      http.Response response =
          await getBillsReportsApi(version, billsReportsBody);
      int statusCode = response.statusCode;
      Progress.dismiss();
      if (statusCode == 200) {
        BillsReportsResponse billsReportsResponse =
            BillsReportsResponse.fromJson(json.decode(response.body));
        if (billsReportsResponse.code == 200) {
          Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) =>
                      BillsReportsResult(billsReportsResponse.data!)));
        } else {
          UtilsFunctions.createToast(billsReportsResponse.message!);
        }
      } else if (statusCode == 401) {
        Common.logout();
        Navigator.pushAndRemoveUntil<dynamic>(
          context,
          MaterialPageRoute<dynamic>(
            builder: (BuildContext context) => Login(),
          ),
          (route) => false,
        );
      } else {
        UtilsFunctions.createToast(statusCode.toString());
      }
    } catch (e) {
      print("e" + e.toString());
      Progress.dismiss();
      UtilsFunctions.createToast(Translations.of(context)!.errorPleaseTryAgain);
    }
  }

  getArchivedBillsReports(BuildContext context, String version,
      BillsReportsBody billsReportsBody) async {
    try {
      http.Response response =
          await getArchivedBillsReportsApi(version, billsReportsBody);
      int statusCode = response.statusCode;
      Progress.dismiss();
      if (statusCode == 200) {
        BillsReportsResponse billsReportsResponse =
            BillsReportsResponse.fromJson(json.decode(response.body));
        if (billsReportsResponse.code == 200) {
          Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) =>
                      ArchivedBillsReportsResult(billsReportsResponse.data!)));
        } else {
          UtilsFunctions.createToast(billsReportsResponse.message!);
        }
      } else if (statusCode == 401) {
        Common.logout();
        Navigator.pushAndRemoveUntil<dynamic>(
          context,
          MaterialPageRoute<dynamic>(
            builder: (BuildContext context) => Login(),
          ),
          (route) => false,
        );
      } else {
        UtilsFunctions.createToast(statusCode.toString());
      }
    } catch (e) {
      print("e" + e.toString());
      Progress.dismiss();
      UtilsFunctions.createToast(Translations.of(context)!.errorPleaseTryAgain);
    }
  }

  getCreditMovementReports(BuildContext context, String version,
      CreditMovementsReportBody body) async {
    try {
      var response = await getCreditMovementsReportApi(version, body);
      final statusCode = response.statusCode;
      // print(response.body);
      Progress.dismiss();
      if (statusCode == 200) {
        // log("response.body: ${response.body} ");
        final localMap = Map<String, dynamic>.from(response.data);
        final creditMovementsReportResponse =
            CreditMovementsReportResponse.fromJson(localMap);

        if (creditMovementsReportResponse.code == 200) {
          List<CreditMovementData>? filteredList =
              creditMovementsReportResponse.data?.where((e) {
            if (e.printServiceDetailes == null ||
                e.printServiceDetailes!.isEmpty) {
              return true;
            }

            String value = e.printServiceDetailes![0].value ?? "";

            if (value == "خصم عدم تحقيق تارجت") {
              return false;
            }

            if (value == "رسوم تعاقد على مكنه" && body.creditType == "2") {
              return false;
            }

            return true;
          }).toList();

          filteredList?.sort(
            (a, b) => (b.transactionId ?? 0).compareTo(a.transactionId ?? 0),
          );

          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => CreditMovementsReportResult(
                filteredList!,
                body.userCode,
              ),
            ),
          );
        } else {
          UtilsFunctions.createToast(creditMovementsReportResponse.message!);
        }
      } else if (statusCode == 401) {
        Common.logout();
        Navigator.pushAndRemoveUntil<dynamic>(
          context,
          MaterialPageRoute<dynamic>(
            builder: (BuildContext context) => Login(),
          ),
          (route) => false,
        );
      } else {
        UtilsFunctions.createToast(
            Translations.of(context)!.errorPleaseTryAgain);
      }
    } catch (e) {
      print("e" + e.toString());
      Progress.dismiss();
      UtilsFunctions.createToast(Translations.of(context)!.errorPleaseTryAgain);
    }
  }

  getCardsMovementReports(BuildContext context, String version,
      CreditMovementsReportBody body) async {
    try {
      var response = await getCreditMovementsReportApi(version, body);
      final statusCode = response.statusCode;
      // print(response.body);
      Progress.dismiss();
      if (statusCode == 200) {
        final localMap = Map<String, dynamic>.from(response.data);
        final creditMovementsReportResponse =
            CreditMovementsReportResponse.fromJson(localMap);

        if (creditMovementsReportResponse.code == 200) {
          List<CreditMovementData> filteredList =
              creditMovementsReportResponse.data?.where((item) {
                    return item.printServiceDetailes?.any((detail) {
                          return detail.key
                                  ?.toLowerCase()
                                  .contains("كود الشحن".toLowerCase()) ??
                              false;
                        }) ??
                        false;
                  }).toList() ??
                  [];

          filteredList.sort(
            (a, b) => (b.transactionId ?? 0).compareTo(a.transactionId ?? 0),
          );

          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => RePrintCardsReportResult(
                filteredList,
                body.userCode,
              ),
            ),
          );
        } else {
          UtilsFunctions.createToast(creditMovementsReportResponse.message!);
        }
      } else if (statusCode == 401) {
        Common.logout();
        Navigator.pushAndRemoveUntil<dynamic>(
          context,
          MaterialPageRoute<dynamic>(
            builder: (BuildContext context) => Login(),
          ),
          (route) => false,
        );
      } else {
        UtilsFunctions.createToast(
            Translations.of(context)!.errorPleaseTryAgain);
      }
    } catch (e) {
      print("e" + e.toString());
      Progress.dismiss();
      UtilsFunctions.createToast(Translations.of(context)!.errorPleaseTryAgain);
    }
  }

  getArchivedCreditMovementReports(BuildContext context, String version,
      CreditMovementsReportBody body) async {
    try {
      http.Response response =
          await getArchivedCreditMovementsReportApi(version, body);
      int statusCode = response.statusCode;
      print(response.body);
      Progress.dismiss();
      if (statusCode == 200) {
        log("response.body: ${response.body} ");
        CreditMovementsReportResponse creditMovementsReportResponse =
            CreditMovementsReportResponse.fromJson(json.decode(response.body));
        if (creditMovementsReportResponse.code == 200) {
          Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => ArchivedCreditMovementsReportResult(
                      creditMovementsReportResponse.data!, body.userCode)));
        } else {
          UtilsFunctions.createToast(creditMovementsReportResponse.message!);
        }
      } else if (statusCode == 401) {
        Common.logout();
        Navigator.pushAndRemoveUntil<dynamic>(
          context,
          MaterialPageRoute<dynamic>(
            builder: (BuildContext context) => Login(),
          ),
          (route) => false,
        );
      } else {
        UtilsFunctions.createToast(response.body.toString());
      }
    } catch (e) {
      print("e" + e.toString());
      Progress.dismiss();
      UtilsFunctions.createToast(Translations.of(context)!.errorPleaseTryAgain);
    }
  }

  getBillsByID(BuildContext context, PrintBody body) async {
    try {
      http.Response response = await getBillsByIdReportApi(body);
      int statusCode = response.statusCode;
      print(response.body);
      print("statusCode: $statusCode");
      Progress.dismiss();
      if (statusCode == 200) {
        log("response.body: ${response.body} ");
        BillsByIdReportResponse billsByIdReportResponse =
            BillsByIdReportResponse.fromJson(json.decode(response.body));
        if (billsByIdReportResponse.code == 200) {
          emit(BillsByIDSuccessState(billsByIdReportResponse));
        } else {
          UtilsFunctions.createToast(billsByIdReportResponse.message!);
        }
      } else if (statusCode == 401) {
        Common.logout();
        Navigator.pushAndRemoveUntil<dynamic>(
          context,
          MaterialPageRoute<dynamic>(
            builder: (BuildContext context) => Login(),
          ),
          (route) => false,
        );
      } else {
        UtilsFunctions.createToast(response.body.toString());
      }
    } catch (e) {
      print("getBillsByIDEX: " + e.toString());
      Progress.dismiss();
      UtilsFunctions.createToast(Translations.of(context)!.errorPleaseTryAgain);
    }
  }

  List<DetailsPayModel> getListDetailsPay(data) {
    List<DetailsPayModel> list = [];

    DetailsPayModel detailsPayModel = DetailsPayModel(
        key: Translations().centerNumber,
        value: "${data.userCode}",
        isSeperator: false);
    list.add(detailsPayModel);
    detailsPayModel = DetailsPayModel(
        key: Translations().centerName,
        value: "${data.fullName}",
        isSeperator: false);

    list.add(detailsPayModel);

    detailsPayModel = DetailsPayModel(
        key: Translations().date,
        value: data.date.toString(),
        isSeperator: false);
    list.add(detailsPayModel);
    detailsPayModel = DetailsPayModel(
        key: Translations().time,
        value: data.time.toString(),
        isSeperator: false);
    list.add(detailsPayModel);
    detailsPayModel = DetailsPayModel(
        key: Translations().operNumber,
        value: data.transactionId.toString(),
        isSeperator: false);
    list.add(detailsPayModel);

    detailsPayModel = DetailsPayModel(
        key: Translations().refNumber,
        value: data.refNumber.toString(),
        isSeperator: false);
    list.add(detailsPayModel);

    detailsPayModel = DetailsPayModel(key: "--", value: "", isSeperator: true);
    list.add(detailsPayModel);

    if (data.printServiceDetailes != null &&
        data.printServiceDetailes!.isNotEmpty) {
      for (int i = 0; i < data.printServiceDetailes!.length; i++) {
        if (!data.printServiceDetailes!.elementAt(i).isSeperator!) {
          DetailsPayModel detailsPayModel = DetailsPayModel(
              key: data.printServiceDetailes!.elementAt(i).key,
              value: data.printServiceDetailes!.elementAt(i).value,
              isSeperator: data.printServiceDetailes!.elementAt(i).isSeperator);
          list.add(detailsPayModel);
        }
      }
    }

    double total = data.amount! + data.serviceCost!;
    String inString = total.toStringAsFixed(2); // '2.35'
    double inDoubleTotal = double.parse(inString);
    detailsPayModel = DetailsPayModel(key: "", value: "", isSeperator: true);
    list.add(detailsPayModel);

    detailsPayModel = DetailsPayModel(
        key: Translations().amount,
        value: data.amount.toString(),
        isSeperator: false);
    list.add(detailsPayModel);
    detailsPayModel = DetailsPayModel(
        key: Translations().serviceCost,
        value: data.serviceCost.toString(),
        isSeperator: false);
    list.add(detailsPayModel);

    detailsPayModel = DetailsPayModel(
        key: Translations().totalAmount, value: inString, isSeperator: false);
    list.add(detailsPayModel);
    detailsPayModel =
        DetailsPayModel(key: "true", value: "", isSeperator: true);
    list.add(detailsPayModel);

    return list;
  }

  reportDetails(
      BuildContext context, String version, PrintBody body, title) async {
    try {
      http.Response response = await reportDetailsApi(version, body);
      int statusCode = response.statusCode;
      Progress.dismiss();
      log(response.body);
      if (statusCode == 200) {
        PrintResponse printResponse =
            PrintResponse.fromJson(json.decode(response.body));
        if (printResponse.code == 200) {
          if (Common.IsGomlaCashMerchant!) {
            Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => CreditMovementsReportForCashDetails(
                        printResponse.data!, title)));
          } else {
            Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => CreditMovementsReportDetails(
                        printResponse.data!, title)));
          }
        } else {
          UtilsFunctions.createToast(printResponse.message!);
        }
      } else if (statusCode == 401) {
        Common.logout();
        Navigator.pushAndRemoveUntil<dynamic>(
          context,
          MaterialPageRoute<dynamic>(
            builder: (BuildContext context) => Login(),
          ),
          (route) => false,
        );
      } else {
        UtilsFunctions.createToast(statusCode.toString());
      }
    } catch (e) {
      print("e" + e.toString());
      Progress.dismiss();
      UtilsFunctions.createToast(Translations.of(context)!.errorPleaseTryAgain);
    }
  }

  Future<void> _printToPos(data) async {
    DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
    AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
    String s1 = "";
    String s2 = "";
    String type = androidInfo.brand;
    print(type);
    UtilsFunctions.createToast(type);
    List<DetailsPayModel> list = getListDetailsPay(data);
    List<List<String>> printCardList = [];
    List<String> printList = [];

    printList.add("/header/" + data.serviceName!);
    printList.add("${Translations().serviceCode} : ${data.serviceId}");

    for (int i = 0; i < list.length; i++) {
      if (list[i].key == "كود الشحن") {
        printList.add(list[i].key!);
        printList.add("/chargeCard/" +
            " ${list[i].value!.replaceAllMapped(RegExp(r".{4}"), (match) => "${match.group(0)}-").endsWith("-") ? list[i].value!.replaceAllMapped(RegExp(r".{4}"), (match) => "${match.group(0)}-").substring(0, list[i].value!.replaceAllMapped(RegExp(r".{4}"), (match) => "${match.group(0)}-").length - 1) : list[i].value!.replaceAllMapped(RegExp(r".{4}"), (match) => "${match.group(0)}-")}");
      } else if (list[i].key == "العمولة") {
      } else if (list[i].value!.contains("الاسم")) {
        printList.add("${list[i].value}");
      } else if (list[i].key == "--") {
        printList.add("/line/");
      } else if (list[i].isSeperator == true) {
        // printList.add("/line/");
      } else {
        printList.add("${list[i].key} : ${list[i].value}");
      }
    }
    printList.add("/center/" + "عمليه دفع ناجحه");
    printList.add("/line/");

    data.descriptionAr!.isEmpty ? null : printList.add(data.descriptionAr!);
    printList.add("/center/" + "Powered by " + data.poweredByAr!);

    printCardList.add(printList);

    await Common.platform.invokeMethod(Common.Print + type, printCardList);
  }

  Map<String, dynamic> base64ToJsonStepByStep(String base64String) {
    // Step 1: Decode Base64 string into a list of bytes
    List<int> bytes = base64Decode(base64String);

    // Step 2: Convert the bytes into a normal UTF-8 string
    String jsonString = utf8.decode(bytes);

    // Step 3: Parse the string into a Dart Map
    Map<String, dynamic> jsonMap = jsonDecode(jsonString);

    return jsonMap;
  }

  mainPrint(BuildContext context, transactionId) async {
    try {
      PrintBody body = PrintBody(transactionNumber: transactionId);
      var response = await mainPrintForReportsApi(body);
      final statusCode = response.statusCode;

      if (statusCode == 200) {
        final localMap = Map<String, dynamic>.from(response.data);
        log(localMap.toString());
        final printResponse = MainPrintResponse.fromJson(localMap);
        // MainPrintResponse printResponse =
        //     MainPrintResponse.fromJson(json.decode(response.body));
        if (printResponse.code == 200) {
          // String printBodyBase64 = Common.convertBodyToBase64(printResponse.data?.body);
          // print('printBodyBase64:: ${printResponse.data}');

          var type = await Common.getMachineType();
          if (type == "SUNMI" || type == "PAX" || type == "qcom" || type == "Verifone") {
            // String decodedJsonString = utf8.decode(base64.decode(printResponse.data!));

            // Map<String, dynamic> printMap = jsonDecode(decodedJsonString);

            await Common.platform
                .invokeMethod(Common.Print + type,
                    base64ToJsonStepByStep(printResponse.data!))
                .then((value) {
              Progress.dismiss();
            });
          } else {
            Progress.dismiss();
            await Common.platform.invokeMethod(Common.PrintCM, {
              "PrintBody": printResponse.data,
            });
          }
        } else {
          Progress.dismiss();
          UtilsFunctions.createToast(printResponse.message!);
        }
      } else if (statusCode == 401) {
        Progress.dismiss();
        Common.logout();
        Navigator.pushAndRemoveUntil<dynamic>(
          context,
          MaterialPageRoute<dynamic>(
            builder: (BuildContext context) => Login(),
          ),
          (route) => false,
        );
      } else {
        Progress.dismiss();
        // print(response.body);
        UtilsFunctions.createToast(statusCode.toString());
      }
    } catch (e) {
      print("e" + e.toString());
      Progress.dismiss();
      UtilsFunctions.createToast(Translations.of(context)!.errorPleaseTryAgain);
    }
  }

  Future<bool> isMobile() async {
    var type = await Common.getMachineType();

    if (type.contains("Verifone") ||
        type.contains("SUNMI") ||
        type.contains("PAX") ||
        type.contains("qcom") ||
        type.contains("MobiWire") ||
        type.contains("Ciontek")) {
      return false;
    } else {
      return true;
    }
  }

  PrinterPay printer = PrinterPay();

  Future<void> _printToBluetooth(data) async {
    List<List<String>> printCardList = [];
    List<String> printList = [];

    ByteData data1 = await rootBundle.load("assets/images/blackLogo.png");
    List<int> bytes = data1.buffer.asUint8List();
    String base64Image = base64Encode(bytes);
    printList.add("/logoBase64/" + base64Image);

    List<DetailsPayModel> list = getListDetailsPay(data);

    printList.add("/header/" + data.serviceName!);
    printList.add("${Translations().serviceCode} : ${data.serviceId}");

    for (int i = 0; i < list.length; i++) {
      if (list[i].key == "كود الشحن") {
        printList.add(list[i].key!);
        printList.add("/chargeCard/" +
            " ${list[i].value!.replaceAllMapped(RegExp(r".{4}"), (match) => "${match.group(0)}-").endsWith("-") ? list[i].value!.replaceAllMapped(RegExp(r".{4}"), (match) => "${match.group(0)}-").substring(0, list[i].value!.replaceAllMapped(RegExp(r".{4}"), (match) => "${match.group(0)}-").length - 1) : list[i].value!.replaceAllMapped(RegExp(r".{4}"), (match) => "${match.group(0)}-")}");
      } else if (list[i].key == "العمولة") {
      } else if (list[i].value!.contains("الاسم")) {
        printList.add("${list[i].value}");
      } else if (list[i].key == "--") {
        printList.add("/line/");
      } else if (list[i].isSeperator == true) {
        // printList.add("/line/");
      } else {
        printList.add("${list[i].key} : ${list[i].value}");
      }
    }
    printList.add("/center/" + "عمليه دفع ناجحه");
    printList.add("/line/");

    data.descriptionAr!.isEmpty ? null : printList.add(data.descriptionAr!);
    printList.add("/center/" + "Powered by " + data.poweredByAr!);

    printCardList.add(printList);

    printer.printByAndroid(printCardList);
  }

  printDetails(BuildContext context, String version, PrintBody body) async {
    try {
      http.Response response = await reportDetailsApi(version, body);
      int statusCode = response.statusCode;

      log(response.body);
      if (statusCode == 200) {
        PrintResponse printResponse =
            PrintResponse.fromJson(json.decode(response.body));
        if (printResponse.code == 200) {
          if (printResponse.data!.isReprintDisabled!) {
            Progress.dismiss();
            UtilsFunctions.createToast('غير مسموح بطباعة هذه العملية');
          } else {
            Progress.dismiss();
            var type = await Common.getMachineType();
            if (type.contains('MobiWire')) {
              _printToPos(printResponse.data);
            } else {
              bool mobile = await isMobile();
              if (mobile) {
                // mainPrint(context, printResponse.data!.transactionId!);
                _printToBluetooth(printResponse.data);
              } else {
                mainPrint(context, printResponse.data!.transactionId!);
              }
            }
            // _getPrintDetails(data.transactionId!);
          }
        } else {
          Progress.dismiss();
          UtilsFunctions.createToast("غير مسموح بطباعة هذه العملية");
        }
      } else if (statusCode == 401) {
        Common.logout();
        Navigator.pushAndRemoveUntil<dynamic>(
          context,
          MaterialPageRoute<dynamic>(
            builder: (BuildContext context) => Login(),
          ),
          (route) => false,
        );
      } else {
        UtilsFunctions.createToast(statusCode.toString());
      }
    } catch (e) {
      print("e" + e.toString());
      Progress.dismiss();
      UtilsFunctions.createToast(Translations.of(context)!.errorPleaseTryAgain);
    }
  }

  archivedReportDetails(
      BuildContext context, String version, PrintBody body) async {
    try {
      http.Response response = await archivedReportDetailsApi(version, body);
      int statusCode = response.statusCode;
      Progress.dismiss();
      log(response.body);
      if (statusCode == 200) {
        PrintResponse printResponse =
            PrintResponse.fromJson(json.decode(response.body));
        if (printResponse.code == 200) {
          Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) =>
                      ArchivedCreditMovmentReportDetails(printResponse.data!)));
        } else {
          UtilsFunctions.createToast(printResponse.message!);
        }
      } else if (statusCode == 401) {
        Common.logout();
        Navigator.pushAndRemoveUntil<dynamic>(
          context,
          MaterialPageRoute<dynamic>(
            builder: (BuildContext context) => Login(),
          ),
          (route) => false,
        );
      } else {
        UtilsFunctions.createToast(statusCode.toString());
      }
    } catch (e) {
      print("e" + e.toString());
      Progress.dismiss();
      UtilsFunctions.createToast(Translations.of(context)!.errorPleaseTryAgain);
    }
  }

  PrintMogaResit(BuildContext context, String version, PrintBody body) async {
    try {
      http.Response response = await printMogaResit(version, body);
      int statusCode = response.statusCode;
      Progress.dismiss();
      log(response.body);
      if (statusCode == 200) {
        PrintResponse printResponse =
            PrintResponse.fromJson(json.decode(response.body));
        if (printResponse.code == 200) {
          Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => CreditMovementsReportDetails(
                      printResponse.data!,
                      Translations.of(context)!.transactionsReports)));
        } else {
          print("PrintMogaResit: ${printResponse.message}");
          UtilsFunctions.createToast(printResponse.message!);
        }
      } else if (statusCode == 401) {
        Common.logout();
        Navigator.pushAndRemoveUntil<dynamic>(
          context,
          MaterialPageRoute<dynamic>(
            builder: (BuildContext context) => Login(),
          ),
          (route) => false,
        );
      } else {
        UtilsFunctions.createToast(statusCode.toString());
      }
    } catch (e) {
      Progress.dismiss();
      print("PrintMogaResitE: " + e.toString());
      Progress.dismiss();
      UtilsFunctions.createToast(Translations.of(context)!.errorPleaseTryAgain);
    }
  }

  archivedPrintMogaResit(
      BuildContext context, String version, PrintBody body) async {
    try {
      http.Response response = await archivedPrintMogaResitApi(version, body);
      int statusCode = response.statusCode;
      Progress.dismiss();
      log(response.body);
      if (statusCode == 200) {
        PrintResponse printResponse =
            PrintResponse.fromJson(json.decode(response.body));
        if (printResponse.code == 200) {
          Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => CreditMovementsReportDetails(
                      printResponse.data!,
                      Translations.of(context)!.transactionsReports)));
        } else {
          print("PrintMogaResit: ${printResponse.message}");
          UtilsFunctions.createToast(printResponse.message!);
        }
      } else if (statusCode == 401) {
        Common.logout();
        Navigator.pushAndRemoveUntil<dynamic>(
          context,
          MaterialPageRoute<dynamic>(
            builder: (BuildContext context) => Login(),
          ),
          (route) => false,
        );
      } else {
        UtilsFunctions.createToast(statusCode.toString());
      }
    } catch (e) {
      Progress.dismiss();
      print("PrintMogaResitE: " + e.toString());
      Progress.dismiss();
      UtilsFunctions.createToast(Translations.of(context)!.errorPleaseTryAgain);
    }
  }

  getPendingBills(BuildContext context) async {
    try {
      emit(PendingBillsLoadState());
      http.Response response = await getPendingBillsApi();
      int statusCode = response.statusCode;
      if (statusCode == 200) {
        PendingBillsResponse pendingBillsResponse =
            PendingBillsResponse.fromJson(json.decode(response.body));
        emit(PendingBillsSuccessState(pendingBillsResponse));
      } else if (statusCode == 401) {
        Common.logout();
        Navigator.pushAndRemoveUntil<dynamic>(
          context,
          MaterialPageRoute<dynamic>(
            builder: (BuildContext context) => Login(),
          ),
          (route) => false,
        );
      } else {
        emit(PendingBillsErrorState(
            Translations.of(context)!.errorPleaseTryAgain));
      }
    } catch (ex) {
      emit(PendingBillsErrorState(ex.toString()));
    }
  }

  getDailyCredit(BuildContext context, DailyCreditBody body) async {
    try {
      emit(DailyCreditLoadState());
      http.Response response = await getDailyCreditApi(body);
      int statusCode = response.statusCode;
      if (statusCode == 200) {
        DailyCreditResponse dailyCreditResponse =
            DailyCreditResponse.fromJson(json.decode(response.body));

        emit(DailyCreditSuccessState(dailyCreditResponse));
      } else if (statusCode == 401) {
        Common.logout();
        Navigator.pushAndRemoveUntil<dynamic>(
          context,
          MaterialPageRoute<dynamic>(
            builder: (BuildContext context) => Login(),
          ),
          (route) => false,
        );
      } else {
        emit(DailyCreditErrorState(
            Translations.of(context)!.errorPleaseTryAgain));
      }
    } catch (ex) {
      emit(DailyCreditErrorState(ex.toString()));
    }
  }

  getDetailedReport(
      BuildContext context, DetailedReportBody detailedReportBody) async {
    try {
      http.Response response = await getDetailedReportApi(detailedReportBody);
      int statusCode = response.statusCode;
      Progress.dismiss();
      if (statusCode == 200) {
        DetailedReportResponse detailedReportResponse =
            DetailedReportResponse.fromJson(json.decode(response.body));
        if (detailedReportResponse.code == 200) {
          Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) =>
                      DetailedReportResult(detailedReportResponse.data!)));
        } else {
          UtilsFunctions.createToast(detailedReportResponse.message!);
        }
      } else if (statusCode == 401) {
        Common.logout();
        Navigator.pushAndRemoveUntil<dynamic>(
          context,
          MaterialPageRoute<dynamic>(
            builder: (BuildContext context) => Login(),
          ),
          (route) => false,
        );
      } else {
        UtilsFunctions.createToast(statusCode.toString());
      }
    } catch (e) {
      print("e" + e.toString());
      Progress.dismiss();
      UtilsFunctions.createToast(Translations.of(context)!.errorPleaseTryAgain);
    }
  }

  ////////// ResellerRequestedCreditReport /////////////

  getResellerRequestedCreditReport(
      BuildContext context, CreditMovementsReportBody body) async {
    try {
      http.Response response = await getResellerRequestedCreditReportApi(body);
      int statusCode = response.statusCode;
      Progress.dismiss();
      if (statusCode == 200) {
        ResellerRequestedCreditReportResponse requestedCreditReportResponse =
            ResellerRequestedCreditReportResponse.fromJson(
                json.decode(response.body));
        if (requestedCreditReportResponse.code == 200) {
          Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => ResellerRequestedCreditReportResults(
                      requestedCreditReportResponse.data, body)));
        } else {
          UtilsFunctions.createToast(requestedCreditReportResponse.message);
        }
      } else if (statusCode == 401) {
        Common.logout();
        Navigator.push(
            context, MaterialPageRoute(builder: (context) => Login()));
      } else {
        UtilsFunctions.createToast(statusCode.toString());
      }
    } catch (e) {
      print("e" + e.toString());
      Progress.dismiss();
      UtilsFunctions.createToast(Translations.of(context)!.errorPleaseTryAgain);
    }
  }

  getResellerRequestedCreditDetailedReport(
      BuildContext context, CreditMovementsReportBody body) async {
    try {
      http.Response response = await getResellerRequestedCreditDetailsApi(body);
      int statusCode = response.statusCode;
      Progress.dismiss();
      if (statusCode == 200) {
        RequestedCreditMovementsDetialesResponse
            requestedCreditMovementsDetialesResponse =
            RequestedCreditMovementsDetialesResponse.fromJson(
                json.decode(response.body));
        if (requestedCreditMovementsDetialesResponse.code == 200) {
          Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => ResellerRequestedCreditDetails(
                      requestedCreditMovementsDetialesResponse.data)));
        } else {
          UtilsFunctions.createToast(
              requestedCreditMovementsDetialesResponse.message);
        }
      } else if (statusCode == 401) {
        Common.logout();
        Navigator.push(
            context, MaterialPageRoute(builder: (context) => Login()));
      } else {
        UtilsFunctions.createToast(statusCode.toString());
      }
    } catch (e) {
      print("e" + e.toString());
      Progress.dismiss();
      UtilsFunctions.createToast(Translations.of(context)!.errorPleaseTryAgain);
    }
  }

  getMandoubRequestedCreditReport(
      BuildContext context, CreditMovementsReportBody body) async {
    try {
      http.Response response = await getMandoubRequestedCreditReportApi(body);
      int statusCode = response.statusCode;
      Progress.dismiss();
      if (statusCode == 200) {
        GetMandoubRequestedCreditResponse requestedCreditResponse =
            GetMandoubRequestedCreditResponse.fromJson(
                json.decode(response.body));
        if (requestedCreditResponse.code == 200) {
          Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => MandoubRequestedCreditResults(
                      requestedCreditResponse.data, body)));
        } else {
          UtilsFunctions.createToast(requestedCreditResponse.message);
        }
      } else if (statusCode == 401) {
        Common.logout();
        Navigator.push(
            context, MaterialPageRoute(builder: (context) => Login()));
      } else {
        UtilsFunctions.createToast(statusCode.toString());
      }
    } catch (e) {
      print("e" + e.toString());
      Progress.dismiss();
      UtilsFunctions.createToast(Translations.of(context)!.errorPleaseTryAgain);
    }
  }
}
