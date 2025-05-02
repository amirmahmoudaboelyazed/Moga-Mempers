import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;
import 'package:mogapayment/Model/Body/ReportsBody/BillsReportsBody.dart';
import 'package:mogapayment/Model/Body/ReportsBody/CreditMovementsReportBody.dart';
import 'package:mogapayment/Model/Body/ReportsBody/NewReports/BillsReportsNewBody.dart';
import 'package:mogapayment/Model/Body/ReportsBody/NewReports/CreditMovementsReportNewBody.dart';
import 'package:mogapayment/Model/Body/ReportsBody/PrintBody.dart';
import 'package:mogapayment/Model/Response/ReportsResponse/BillsByIdReportResponse.dart';
import 'package:mogapayment/Model/Response/ReportsResponse/BillsReportsResponse.dart';
import 'package:mogapayment/Model/Response/ReportsResponse/CreditMovementsReportResponse.dart';
import 'package:mogapayment/Model/Response/ReportsResponse/NewReports/BillsReportsNewResponse.dart';
import 'package:mogapayment/Model/Response/ReportsResponse/PendingBillsResponse.dart';
import 'package:mogapayment/Model/Response/ReportsResponse/PrintResponse.dart';
import 'package:mogapayment/Repositry/ReportsRepositry.dart';
import 'package:mogapayment/Ui/Screens/Authoriation/Login.dart';
import 'package:mogapayment/Ui/Screens/Reports/ArchivedBillsReports/ArchivedBillsReportsResult.dart';
import 'package:mogapayment/Ui/Screens/Reports/ArchivedCreditMovementsReport/ArchivedCreditMovementsReportResult.dart';
import 'package:mogapayment/Ui/Screens/Reports/ArchivedCreditMovementsReport/ArchivedCreditMovmentReportDetails.dart';
import 'package:mogapayment/Ui/Screens/Reports/BillsReports/BillsReportsResult.dart';
import 'package:mogapayment/Ui/Screens/Reports/CreditMovementsReport/CreditMovementsReportResult.dart';
import 'package:mogapayment/Ui/Screens/Reports/CreditMovementsReport/CreditMovmentReportDetails.dart';
import 'package:mogapayment/Ui/Screens/Reports/NewBillsReports/BillsReportsResultNew.dart';
import 'package:mogapayment/Ui/Screens/Reports/NewCreditReports/CreditMovementsReportResultNew.dart';
import 'package:mogapayment/Ui/Utils/Progress.dart';
import 'package:mogapayment/Ui/Utils/UtilsFunctions.dart';
import 'package:mogapayment/Utils/Common.dart';
import 'package:mogapayment/Utils/Language/translation_strings.dart';

import '../../Model/Body/ReportsBody/DailyCreditBody.dart';
import '../../Model/Body/ReportsBody/DetailedReportBody.dart';
import '../../Model/Response/ReportsResponse/DailyCredit/DailyCreditResponse.dart';
import '../../Model/Response/ReportsResponse/DetailedReportResponse.dart';
import '../../Model/Response/ReportsResponse/GetMandoubRequestedCreditResponse.dart';
import '../../Model/Response/ReportsResponse/MandoubRequestedCreditResults.dart';
import '../../Model/Response/ReportsResponse/RequestedCreditMovementsDetialesResponse.dart';
import '../../Model/Response/ReportsResponse/ResellerRequestedCreditReportResponse.dart';
import '../../Ui/Screens/Reports/DetailedReport/DetailedReportResult.dart';
import '../../Ui/Screens/SellersServices/TermBalance/ResellerRequestedCreditDetails.dart';
import '../../Ui/Screens/SellersServices/TermBalance/ResellerRequestedCreditReportResult.dart';

part 'ReportsState.dart';

class ReportsCubit extends Cubit<ReportsState> {
  ReportsCubit() : super(InitialReportsState());

  static ReportsCubit get(context) => BlocProvider.of(context);



  /// Moga New Reports With Paging ///

  getBillsReportsNew(BuildContext context, BillsReportsNewBody billsReportsBody) async {
    try {
      http.Response response =
      await getBillsReportsNewApi( billsReportsBody);
      int statusCode = response.statusCode;
      Progress.dismiss();
      if (statusCode == 200) {
        BillsReportsNewResponse billsReportsResponse =
        BillsReportsNewResponse.fromJson(json.decode(response.body));
        if (billsReportsResponse.code == 200) {
          Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) =>
                      BillsReportsResultNew(billsReportsResponse.data!.data!)));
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
  List<dynamic> _reports = []; // Store all reports
  int _page = 0; // Pagination
  final int _pageSize = 10; // Page size (10 items per request)
  bool _isLoading = false; // Prevent multiple API calls

  getCreditMovementReportsNew(BuildContext context,  CreditMovementsReportNewBody body) async {
    try {
      http.Response response = await getCreditMovementsReportNewApi( body);
      int statusCode = response.statusCode;
      print(response.body);
      Progress.dismiss();
      if (statusCode == 200) {
        log("response.body: ${response.body} ");
        CreditMovementsReportResponse creditMovementsReportResponse =
        CreditMovementsReportResponse.fromJson(json.decode(response.body));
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
        UtilsFunctions.createToast(response.body.toString());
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
  getBillsReports(BuildContext context, String version, BillsReportsBody billsReportsBody) async {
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


  getArchivedBillsReports(BuildContext context, String version, BillsReportsBody billsReportsBody) async {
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


  getCreditMovementReports(BuildContext context, String version, CreditMovementsReportBody body) async {
    try {
      http.Response response = await getCreditMovementsReportApi(version, body);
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
                  builder: (context) => CreditMovementsReportResult(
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


  getArchivedCreditMovementReports(BuildContext context, String version, CreditMovementsReportBody body) async {
    try {
      http.Response response = await getArchivedCreditMovementsReportApi(version, body);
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


  reportDetails(BuildContext context, String version, PrintBody body) async {
    try {
      http.Response response = await reportDetailsApi(version, body);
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
                        CreditMovementsReportDetails(printResponse.data!)));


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


  archivedReportDetails(BuildContext context, String version, PrintBody body) async {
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
                  builder: (context) =>
                      CreditMovementsReportDetails(printResponse.data!)));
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


  archivedPrintMogaResit(BuildContext context, String version, PrintBody body) async {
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
                  builder: (context) =>
                      CreditMovementsReportDetails(printResponse.data!)));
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


  getDetailedReport(BuildContext context, DetailedReportBody detailedReportBody) async {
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
