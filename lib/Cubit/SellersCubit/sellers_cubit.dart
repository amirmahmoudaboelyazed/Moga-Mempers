import 'dart:convert';
import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:mogapayment/Model/Response/SellersResponse/LinkDevices/GetLoggedSessionsResponse.dart';
import 'package:mogapayment/Ui/Screens/SellersServices/LinkCompanies/LinkedDevices.dart';

import '../../Model/Body/SellersBody/CreateNewAgentUnderAgentBody.dart';
import '../../Model/Body/SellersBody/GetGoldenPointsReportsBody.dart';
import '../../Model/Response/AuthorizationResponse/AttachmentsResponse.dart';
import '../../Model/Response/SellersResponse/CreateNewAgentUnderAgentResponse.dart';
import '../../Model/Response/SellersResponse/GoldenPionts/GoldenPointsCreditMovementsReportResponse.dart';
import '../../Model/Response/SellersResponse/GoldenPionts/GoldenPointsCreditResponse.dart';
import '../../Model/Response/SellersResponse/LinkDevices/WebTemCodeResponse.dart';
import '../../Repositry/AuthorizationRepositry.dart';
import '../../Repositry/SellersRepositry.dart';
import '../../Ui/Screens/Authoriation/Login.dart';
import '../../Ui/Screens/Home/MainHome.dart';
import '../../Ui/Screens/SellersServices/GoldenPoints/GoldenPointsReportsDetails.dart';
import '../../Ui/Utils/Progress.dart';
import '../../Ui/Utils/UtilsFunctions.dart';
import '../../Utils/Common.dart';
import '../../Utils/Language/translation_strings.dart';

part 'sellers_state.dart';

class SellersCubit extends Cubit<SellersState> {
  SellersCubit() : super(SellersInitial());

  createNewAgent(
      BuildContext context, CreateNewAgentUnderAgentBody body) async {
    try {
      http.Response response = await createNewAgentApi(body);
      int statusCode = response.statusCode;
      Progress.dismiss();
      print("Statsu $statusCode");
      print("res ${response.body}");
      if (statusCode == 200) {
        CreateNewAgentUnderAgentResponse res =
            CreateNewAgentUnderAgentResponse.fromJson(
                json.decode(response.body));
        if (res.code == 200) {
          UtilsFunctions.createToast(res.message!);

          Navigator.pushAndRemoveUntil<dynamic>(
            context,
            MaterialPageRoute<dynamic>(
              builder: (BuildContext context) => MainHome(),
            ),
            (route) => false,
          );
        } else {
          UtilsFunctions.createToast(res.message!);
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
    } catch (ex) {
      Progress.dismiss();
      UtilsFunctions.createToast(ex.toString());
    }
  }

  addAttachments(
      List<String> listImages,
      CreateNewAgentUnderAgentBody createNewAgentUnderAgentBody,
      BuildContext context) async {
    try {
      var response = await addAttachmentsApi(listImages);
      String body = await response.stream.bytesToString();
      print("res" + body.toString());

      AttachmentsResponse attachmentsResponse =
          AttachmentsResponse.fromJson(json.decode(body));
      if (attachmentsResponse.code == 200) {
        createNewAgentUnderAgentBody.attachmentsIds = attachmentsResponse.data!;
        createNewAgent(context, createNewAgentUnderAgentBody);
      } else {
        Progress.dismiss();
        UtilsFunctions.createToast(attachmentsResponse.message!);
      }
    } catch (e) {
      Progress.dismiss();
      UtilsFunctions.createToast(Translations.of(context)!.errorPleaseTryAgain);
    }
  }

  logoutWebSession(BuildContext context, LinkedDevicesData data) async {
    try {
      var response = await logoutDeviceApi(data);
      int statusCode = response.statusCode;
      Progress.dismiss();
      if (statusCode == 200) {
        GetLoggedSessionsResponse getLoggedSessionsResponse =
            GetLoggedSessionsResponse.fromJson(json.decode(response.body));
        if (getLoggedSessionsResponse.code == 200) {
          UtilsFunctions.createToast(getLoggedSessionsResponse.message!);
          Navigator.push(context,
              MaterialPageRoute(builder: (context) => LinkedDevices()));
        } else {
          UtilsFunctions.createToast(getLoggedSessionsResponse.message!);
        }
      }
    } catch (e) {
      Progress.dismiss();
      print("Logout Ex: $e");
      UtilsFunctions.createToast(Translations.of(context)!.errorPleaseTryAgain);
    }
  }

  getWebTempCode(BuildContext context) async {
    try {
      http.Response response = await getWebTempCodeApi();
      int statusCode = response.statusCode;
      if (statusCode == 200) {
        WebTemCodeResponse temCodeResponse =
            WebTemCodeResponse.fromJson(json.decode(response.body));
        emit(WebTempCodeSuccessState(temCodeResponse));
      } else if (statusCode == 401) {
        Common.logout();
        Navigator.pushAndRemoveUntil<dynamic>(
          context,
          MaterialPageRoute<dynamic>(
            builder: (BuildContext context) => Login(),
          ),
          (route) => false,
        );
      }else {
        emit(WebTempCodeErrorState(Translations.of(context)!.errorPleaseTryAgain));
      }
    } catch (e) {
      print("Logout Ex: $e");
      UtilsFunctions.createToast(Translations.of(context)!.errorPleaseTryAgain);
    }
  }

  //////////////// Seller Golden Points Apis ////////////////////

  getGoldenPoints(BuildContext context) async {
    try {
      emit(SellerGoldenPointsLoadState());
      var response = await getGoldenPointsApi();
      final statusCode = response.statusCode;
      if (statusCode == 200) {

        final localMap = Map<String, dynamic>.from(response.data);
        final pointsCreditResponse =GoldenPointsCreditResponse.fromJson(localMap);

        // GoldenPointsCreditResponse pointsCreditResponse =
        //     GoldenPointsCreditResponse.fromJson(json.decode(response.body));
        emit(SellerGoldenPointsSuccessState(pointsCreditResponse));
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
        emit(SellerGoldenPointsErrorState(
            Translations.of(context)!.errorPleaseTryAgain));
      }
    } catch (ex) {
      emit(SellerGoldenPointsErrorState(ex.toString()));
    }
  }

  getGoldenPointsCreditMovementsReport(
      BuildContext context, GetGoldenPointsReportsBody body) async {
    try {
      http.Response response =
          await getGoldenPointsCreditMovementsReportApi(body);
      int statusCode = response.statusCode;
      print(response.body);
      Progress.dismiss();
      if (statusCode == 200) {
        log("response.body: ${response.body} ");
        GoldenPointsCreditMovementsReportResponse pointsReportsResponse =
            GoldenPointsCreditMovementsReportResponse.fromJson(
                json.decode(response.body));
        if (pointsReportsResponse.code == 200) {
          Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) =>
                      GoldenPointsReportsDetails(pointsReportsResponse.data!)));
        } else {
          UtilsFunctions.createToast(pointsReportsResponse.message!);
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
      print("GoldenPointsEx:" + e.toString());
      Progress.dismiss();
      UtilsFunctions.createToast(Translations.of(context)!.errorPleaseTryAgain);
    }
  }
}
