import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:isolate';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;
import 'package:mogapayment/Cubit/HomeCubit/HomeCubit.dart';
import 'package:mogapayment/Cubit/ReportsCubit/ReportsCubit.dart';
import 'package:mogapayment/Datebase/DatebaseRepositry.dart';
import 'package:mogapayment/Datebase/Entity/Parameter.dart';
import 'package:mogapayment/Datebase/Entity/Provider.dart';
import 'package:mogapayment/Datebase/Entity/Service.dart';
import 'package:mogapayment/Model/Body/CMBody/CMEnquiryBody.dart';
import 'package:mogapayment/Model/Body/CMBody/CMPaymentBody.dart';
import 'package:mogapayment/Model/Body/DamenBody/DamenEnquiryBody.dart';
import 'package:mogapayment/Model/Body/DamenBody/DamenPaymentBody.dart';
import 'package:mogapayment/Model/Body/FawryBody/FawryEnquiryBody.dart';
import 'package:mogapayment/Model/Body/FawryBody/FawryPaymentBody.dart';
import 'package:mogapayment/Model/Body/KhalesBody/KhalesEnquiryBody.dart';
import 'package:mogapayment/Model/Body/KhalesBody/KhalesPaymentBody.dart';
import 'package:mogapayment/Model/Body/ReportsBody/PrintBody.dart';
import 'package:mogapayment/Model/Body/ServicesBody/CreateLogBody.dart';
import 'package:mogapayment/Model/Body/ServicesBody/EnquiryBody.dart';
import 'package:mogapayment/Model/Body/ServicesBody/PaymentBody.dart';
import 'package:mogapayment/Model/Response/ServicesResponse/EnquiryResponse.dart';
import 'package:mogapayment/Model/Response/ServicesResponse/PaymentResponse.dart';
import 'package:mogapayment/Model/Response/ServicesResponse/ReversalResponse.dart';
import 'package:mogapayment/Repositry/ServicesRepositry.dart';
import 'package:mogapayment/Ui/Screens/Authoriation/Login.dart';
import 'package:mogapayment/Ui/Screens/Services/Belbaey/BelbaeyServiceEnquiry.dart';
import 'package:mogapayment/Ui/Screens/Services/Belbaey/BelbaeyServicePayment.dart';
import 'package:mogapayment/Ui/Screens/Services/CMServices/CMServicesPayment.dart';
import 'package:mogapayment/Ui/Screens/Services/DamenServices/DamenServicesEnquiry.dart';
import 'package:mogapayment/Ui/Screens/Services/DamenServices/DamenServicesPayment.dart';
import 'package:mogapayment/Ui/Screens/Services/FawryServices/FawryServicesEnquiry.dart';
import 'package:mogapayment/Ui/Screens/Services/FawryServices/FawryServicesPayment.dart';
import 'package:mogapayment/Ui/Screens/Services/KhalesServices/KhalesServicesPayment.dart';
import 'package:mogapayment/Ui/Screens/Services/MasrLifeInsuranceServicePayment.dart';
import 'package:mogapayment/Ui/Screens/Services/PaymentDetails.dart';
import 'package:mogapayment/Ui/Screens/Services/ServicesEnquiry.dart';
import 'package:mogapayment/Ui/Screens/Services/ServicesPayment.dart';
import 'package:mogapayment/Ui/Utils/NetworkHelper.dart';
import 'package:mogapayment/Ui/Utils/Progress.dart';
import 'package:mogapayment/Ui/Utils/ServicesProgress.dart';
import 'package:mogapayment/Ui/Utils/UtilsFunctions.dart';
import 'package:mogapayment/Utils/Common.dart';
import 'package:mogapayment/Utils/Language/translation_strings.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../Datebase/TransactionsDio.dart';
import '../../Model/Response/ServicesResponse/ServicesListResponse.dart';
import '../../Ui/Screens/Home/MainHome.dart';
import '../../Ui/Screens/Services/CMServices/CMServicesEnquiry.dart';
import '../../Ui/Screens/Services/KhalesServices/KhalesServicesEnquiry.dart';

part 'ServicesState.dart';

class ServicesCubit extends Cubit<ServicesState> {

  ServicesCubit() : super(InitialServicesState());

  // network helper class to check on network status to call call reversal for fawry services
  final NetworkHelper _networkHelper = NetworkHelper();
  bool _showDialog = false;
  BuildContext? _context;
  bool _isClicked = false;

  static ServicesCubit get(context) => BlocProvider.of(context);



  getLocalProviders(String categoryID, BuildContext context) async {
    try {
      var response = await DataBaseRepositry.getProviders(categoryID);

      // if(response.isEmpty){
      // Common.speak("services_update_wait");
      //  response= (await HomeCubit()..getUnsavedItems(context, categoryID, 1)) as List<Provider>;
      // emit(ProvidersSuccessState(response));
      // }else{
      // emit(ProvidersSuccessState(response));
      // }
      emit(ProvidersSuccessState(response));
    } catch (ex) {
      emit(ErrorState(ex.toString()));
    }
  }

  getLocalServices(String providerID, BuildContext context) async {
    try {
      var response = await DataBaseRepositry.getServices(providerID);
      response.forEach((element) {
        // print('objectService::: ${element.nameAr}');
      });
      // if(response.isEmpty){
      //   Common.speak("services_update_wait");
      //   response= (await HomeCubit()..getUnsavedItems(context, providerID, 1)) as List<Service>;
      //   emit(ServicesSuccessState(response));
      // }else{
      //   emit(ServicesSuccessState(response));
      // }
      emit(ServicesSuccessState(response));
    } catch (ex) {
      emit(ErrorState(ex.toString()));
    }
  }

  getLocalParameters(String serviceID, BuildContext context, int serviceType) async {
        try {
          var response = await DataBaseRepositry.getParameters(serviceID);
          print("getLocalParametersResponse: ${response.length}");
          if ((response.isEmpty && serviceType != 4)) {
              Common.speak("service_is_being_updated");
              response = await HomeCubit().getServiceDetails(context, serviceID);
              print("getParametersResponse2: ${response.toString()}");
              emit(ParameterSuccessState(response));


          } else {
            emit(ParameterSuccessState(response));
          }
        } catch (ex) {
          print("getLocalParametersEX: ${ex.toString()}");
          emit(ErrorState(ex.toString()));
        }


  }
 getServiceParametersDynamic(BuildContext context, String serviceID) async {
    // Progress.show(context);
    try {
      var response = await getServiceDetailsListApi(serviceID);
      print("response.code: ${response.code}");
      // Progress.dismiss();
      if (response.code == 200) {
        emit(ParameterDynamicSuccessState(response.data!.item!.parameters!));
      } else if (response.code == 401) {
        UtilsFunctions.createToast(Translations.of(context)!.userNotFound);
      } else if (response.code == 500) {
        UtilsFunctions.createToast(
            Translations.of(context)!.errorPleaseTryAgain);
      } else {
        Common.logout();
        Navigator.pushAndRemoveUntil<dynamic>(
          context,
          MaterialPageRoute<dynamic>(
            builder: (BuildContext context) => Login(),
          ),
              (route) => false,
        );
      }
    } catch (e) {
      // Progress.dismiss();
      print("PartialServicesEx: ${e.toString()}");
      UtilsFunctions.createToast(e.toString());
      throw Exception("ServiceDetailsEx**: ${e.toString()}");
    }
  }
  /// general Services Enquiry and Payment
  enquiryServices(
      BuildContext context,
      String version,
      EnquiryBody enquiryBody,
      String serviceID,
      String serviceName,
      int paymentType,
      String cardType) async {
    try {
      Common.speak("inquiring");
      http.Response response = await enquiryServicesApi(version, enquiryBody);
      int statusCode = response.statusCode;
      Progress.dismiss();
      if (statusCode == 200) {
        SharedPreferences prefs = await SharedPreferences.getInstance();
        EnquiryResponse enquiryResponse =
            EnquiryResponse.fromJson(json.decode(response.body));
        if (enquiryResponse.code == 200) {
          int currentServiceListVersion =
              prefs.getInt(Common.ServiceListVersion) == null
                  ? 0
                  : prefs.getInt(Common.ServiceListVersion)!;
          print("currentServiceListVersion: $currentServiceListVersion");
          print("newServiceListVersion: ${enquiryResponse.data!.serviceListVersion!}");

          if (enquiryResponse.data!.serviceListVersion! >
              currentServiceListVersion) {
            print('Updaaaaaaate');
            prefs.setInt(Common.ServiceListVersion,
                enquiryResponse.data!.serviceListVersion!);

            prefs.setBool(Common.isNewServices, true);
          }
          if (serviceID == "596") {
            Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                    builder: (context) => BelbaeyServicePayment(
                        serviceID,
                        serviceName,
                        enquiryResponse.data!,
                        enquiryBody.fields,
                        enquiryBody.currentServiceProviderId,
                        paymentType,
                        enquiryBody.CardCount,
                        cardType,
                        enquiryBody.serviceVersion)));
          } else if (enquiryResponse.data!.bIL!.isNotEmpty) {
            Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                    builder: (context) => MasrLifeInsuranceServicePayment(
                        serviceID,
                        serviceName,
                        enquiryResponse.data!,
                        enquiryBody.fields,
                        enquiryBody.currentServiceProviderId,
                        paymentType,
                        // enquiryBody.khalesElectricityCard,
                        enquiryBody.CardCount,
                        cardType,
                        enquiryBody.serviceVersion)));
          } else {
            Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                    builder: (context) => ServicesPayment(
                        serviceID,
                        serviceName,
                        enquiryResponse.data!,
                        enquiryBody.fields,
                        enquiryBody.currentServiceProviderId,
                        paymentType,
                        enquiryBody.CardCount,
                        cardType,
                        enquiryBody.serviceVersion)));
          }
        } else if (enquiryResponse.code == 888) {
          UtilsFunctions.createToast("جاري تحديث بيانات الخدمة");
          Future.delayed(Duration(milliseconds: 1200), () {
            Common.speak("service_is_being_updated");
          });

          ServicesProgress.show(context);
          BlocProvider.of<HomeCubit>(context)
              .getPartialServices(context, serviceID, false);
        } else if (enquiryResponse.code == 666) {
          UtilsFunctions.createToast(enquiryResponse.message!);
          Common.logout();
          Navigator.pushAndRemoveUntil<dynamic>(
            context,
            MaterialPageRoute<dynamic>(
              builder: (BuildContext context) => Login(),
            ),
            (route) => false,
          );
        } else if (enquiryResponse.code == 500) {
          if (enquiryResponse.message!.contains("رقم العميل غير صحيح") ||
              enquiryResponse.message!
                  .contains("Bill account is not available")) {
            UtilsFunctions.createToast("الرقم غير صحيح");
          } else {
            print("enquiryResponse: ${enquiryResponse.toString()}");
            UtilsFunctions.createToast(enquiryResponse.message!);
          }

          Common.speak("invalid_number");
        } else {
            print("enquiryResponse: ${enquiryResponse.toString()}");
            UtilsFunctions.createToast(enquiryResponse.message!);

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
      print("Enquiry Ex: ${e.toString()}");
      UtilsFunctions.createToast(e.toString());
      Progress.dismiss();
    }
  }

  payServices(BuildContext context, String version, PaymentBody paymentBody,
      String serviceID, String serviceName, String cardType) async {
    DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
    AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
    String type = androidInfo.brand;
    try {
      Progress.show(context);
      http.Response response = await payServicesApi(version, paymentBody);
      print(paymentBody);
      int statusCode = response.statusCode;
      print(statusCode);
      print(response.body);
      Progress.dismiss();
      if (statusCode == 200) {
        print("Enter");
        PaymentResponse paymentResponse =
            PaymentResponse.fromJson(json.decode(response.body));
        if (paymentResponse.code == 200) {
          Common.speak("payment_success");
          Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                  builder: (context) => PaymentDetails(
                      serviceID, serviceName, "", paymentResponse.data!)));
        } else if (paymentResponse.code == 500) {
          UtilsFunctions.createToast(paymentResponse.message!);
          PrintBody body =
              PrintBody(transactionNumber: paymentBody.paymentBillInfo);
          Progress.show(context);
          BlocProvider.of<ReportsCubit>(context).PrintMogaResit(
            context,
            "V1",
            body,
          );
        } else {
          UtilsFunctions.createToast(paymentResponse.message!);
          if (paymentResponse.message!.contains("Invalid Bill Type Code")) {
            Common.speak("service_not_available_now");
          } else if (paymentResponse.message!
                  .contains("يجب أن تكون القيمة بين") ||
              paymentResponse.message!
                  .contains("Payment Amount validation Error")) {
            Common.speak("pay_amount_not_avail");
          } else if (paymentResponse.message!
              .contains("غير مسموح بعملية الدفع")) {
            Common.speak("payment_not_avail_1min");
          } else if (paymentResponse.message!
              .contains("Bill account is not available")) {
            Common.speak("invalid_number");
          } else {
            if (paymentResponse.message == "رصيد غير كافى") {
              Common.speak("not_enough_balance");
            }
          }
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
      } else if (statusCode == 500) {
        UtilsFunctions.createToast(
            Translations.of(context)!.errorPleaseTryAgain);

      } else {
        var parsed = json.decode(response.body);
        UtilsFunctions.createToast(parsed["Message"]);
      }
    } catch (e) {
      print("payServicesE: " + e.toString());
      Progress.dismiss();
      UtilsFunctions.createToast(Translations.of(context)!.errorPleaseTryAgain);
    }
  }



  /// Khales Services Enquiry and Payment
  enquiryKhalesServices(
      BuildContext context,
      String version,
      KhalesEnquiryBody khalesEnquiryBody,
      String serviceID,
      String serviceName,
      int paymentType,
      String cardType) async {
    try {
      Common.speak("inquiring");
      http.Response response =
          await enquiryKhalesServicesApi(version, khalesEnquiryBody);
      int statusCode = response.statusCode;
      Progress.dismiss();
      if (statusCode == 200) {
        SharedPreferences prefs = await SharedPreferences.getInstance();
        EnquiryResponse enquiryResponse =
            EnquiryResponse.fromJson(json.decode(response.body));
        if (enquiryResponse.code == 200) {
          int currentServiceListVersion =
              prefs.getInt(Common.ServiceListVersion) == null
                  ? 0
                  : prefs.getInt(Common.ServiceListVersion)!;
          print(
              "serviceListVersion: ${enquiryResponse.data!.serviceListVersion!}");
          print("serviceListVersion2: $currentServiceListVersion");
          if (enquiryResponse.data!.serviceListVersion! >
              currentServiceListVersion) {
            prefs.setInt(Common.ServiceListVersion,
                enquiryResponse.data!.serviceListVersion!);
            print(
                "serviceListVersion3: ${prefs.getInt(Common.ServiceListVersion)}");
            prefs.setBool(Common.isNewServices, true);
          }
          print("enquiryBody: ${khalesEnquiryBody.toString()}");
          Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                  builder: (context) => KhalesServicesPayment(
                      serviceID,
                      serviceName,
                      enquiryResponse.data!,
                      khalesEnquiryBody.currentServiceProviderId,
                      paymentType,
                      khalesEnquiryBody.khalesCard,
                      khalesEnquiryBody.CardCount,
                      cardType,
                      khalesEnquiryBody.serviceVersion)));
        } else if (enquiryResponse.code == 888) {
          UtilsFunctions.createToast("جاري تحديث بيانات الخدمة");
          Future.delayed(Duration(milliseconds: 1200), () {
            Common.speak("service_is_being_updated");
          });

          ServicesProgress.show(context);
          BlocProvider.of<HomeCubit>(context)
              .getPartialServices(context, serviceID, false);
        } else {
          if (enquiryResponse.message!.contains("رقم العميل غير صحيح") ||
              enquiryResponse.message!
                  .contains("Bill account is not available")) {
            UtilsFunctions.createToast("الرقم غير صحيح");
          } else if (enquiryResponse.message!.contains(
              "Biller Request Customer To contact the Biller Office")) {
            UtilsFunctions.createToast(
                "من فضلك توجه الى شركة الكهرباء لتغير كارت الشحن");
          } else {
            UtilsFunctions.createToast(enquiryResponse.message!);
          }

          Common.speak("invalid_number");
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
      } else if (statusCode == 408) {
        Progress.dismiss();
        UtilsFunctions.createToast("Request Time Out");
      } else {
        UtilsFunctions.createToast(
            Translations.of(context)!.errorPleaseTryAgain);
      }
    } catch (e) {
      UtilsFunctions.createToast(e.toString());
      Progress.dismiss();
    }
  }

  payKhalesServices(
      BuildContext context,
      String version,
      KhalesPaymentBody khalesPaymentBody,
      String serviceID,
      String serviceName,
      String cardType) async {
    DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
    AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
    SharedPreferences prefs = await SharedPreferences.getInstance();
    CreateLogBody createLogBody;
    String type = androidInfo.brand;
    if (khalesPaymentBody.khalesCard.billingAcct.isNotEmpty) {
      insertIntoTransactionsDB(
          khalesPaymentBody.paymentBillInfo, "Pending", Common.Khales);
      Progress.show(context);
      http.Response response =
          await payKhalesServicesApi(version, khalesPaymentBody);
      print("Enter Pay Response${response.body.toString()}");
      int statusCode = response.statusCode;
      PaymentResponse paymentResponse =
          PaymentResponse.fromJson(json.decode(response.body));
      print(paymentResponse.message);

      if (statusCode == 200) {
        print("Enter Pay Response **** statusCode == 200");

        if (paymentResponse.code == 200) {
          // print("Enter Pay Response **** paymentResponse.code == 200");

          insertIntoTransactionsDB(
              khalesPaymentBody.paymentBillInfo, "PaySuccess", Common.Khales);

          print(
              "Enter Pay Response **** ${khalesPaymentBody.paymentBillInfo} : PaySuccess");

          if (paymentResponse.data!.khalesCardData == null ||
              paymentResponse.data!.khalesCardData!.isEmpty) {
            print("Enter Pay Response **** لا يوجد شحنة");

            reversalCardElectricity(context, khalesPaymentBody.paymentBillInfo);

            createLogBody = CreateLogBody(
              appVersion: Common.AppVersion,
              machineSerial:khalesPaymentBody.machineSerial,
              charge: "Null From Backend",
              response: "Did not call Library",
              transactionId: int.parse(
                paymentResponse.data!.transactionNumber!,
              ),
            );
            createLogsFacilityCards(context, createLogBody);
          } else {
            print("Enter KhalesData length: " +
                "${paymentResponse.data!.khalesCardData!.length}");
            print("Enter KhalesData[0]" +
                "${paymentResponse.data!.khalesCardData![0]}");
            await Common.platform
                .invokeMethod('write${cardType}' + type + Common.Khales, [
              paymentResponse.data!.khalesCardData![0],
              khalesPaymentBody.khalesCard.billingAcct,
              khalesPaymentBody.khalesCard.cardData
            ]).then((value) {
              print("Enter writeElectricity Response **** statusCode: " +
                  "${value["statusCode"]}");

              switch (value["statusCode"]) {
                case 100:
                  insertIntoTransactionsDB(khalesPaymentBody.paymentBillInfo,
                      "WriteSuccess", Common.Khales);

                  createLogBody = CreateLogBody(
                    appVersion: Common.AppVersion,
                    machineSerial: khalesPaymentBody.machineSerial,
                    charge: paymentResponse.data!.khalesCardData![0],
                    response: "${value["statusCode"]} : Write Success",
                    transactionId:
                        int.parse(paymentResponse.data!.transactionNumber!),
                  );
                  Progress.dismiss();
                  print(
                      "Enter writeElectricity Response **** ${khalesPaymentBody.paymentBillInfo} : WriteSuccess");
                  Common.speak("payment_success");
                  Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                          builder: (context) => PaymentDetails(
                              serviceID,
                              serviceName,
                              khalesPaymentBody.khalesCard.billingAcct,
                              paymentResponse.data!)));
                  break;

                default:
                  //call cancel method
                  insertIntoTransactionsDB(
                      khalesPaymentBody.paymentBillInfo, "WriteFailed",Common.Khales);
                  Progress.dismiss();
                  // UtilsFunctions.createToast(
                  //     "${paymentBody.paymentBillInfo} : WriteFailed");
                  print(
                      "Enter writeElectricity Response **** ${khalesPaymentBody.paymentBillInfo} : WriteFailed");

                  UtilsFunctions.createToast(
                      "حدث خطأ اثناء كتابة الشحنة ,  جاري الغاء الشحنة");
                  reversalCardElectricity(
                      context, khalesPaymentBody.paymentBillInfo);

                  createLogBody = CreateLogBody(
                    appVersion: Common.AppVersion,
                    machineSerial:khalesPaymentBody.machineSerial,
                    charge: paymentResponse.data!.khalesCardData![0],
                    response: "${value["statusCode"]} :${value["message"]}",
                    transactionId:
                        int.parse(paymentResponse.data!.transactionNumber!),
                  );
                  break;
              }
              createLogsFacilityCards(context, createLogBody);
            }); /*.catchError((onError) {
              Progress.dismiss();
              print(onError);
            });*/
          }
        } else {
          Progress.dismiss();
          print(
              "Enter Pay Response failed 1**** ${khalesPaymentBody.paymentBillInfo} : PayFailed");
          print("Enter Pay Response failed 1**** paymentResponse.message!");
          UtilsFunctions.createToast(paymentResponse.message!);
          if (paymentResponse.message == "رصيد غير كافى") {
            Common.speak("not_enough_balance");
          }else{
            insertIntoTransactionsDB(
                khalesPaymentBody.paymentBillInfo, "PayFailed", Common.Khales);
            reversalCardElectricity(
                context, khalesPaymentBody.paymentBillInfo);
          }

          // UtilsFunctions.createToast(
          //     "${paymentBody.paymentBillInfo} : PayFailed");
        }
      } else if (statusCode == 401) {
        Progress.dismiss();
        print("Enter Pay Response **** statusCode == 401");

        // Progress.dismiss();
        // Progress.dismiss();
        insertIntoTransactionsDB(
            khalesPaymentBody.paymentBillInfo, "PayFailed", Common.Khales);
        print(
            "Enter Pay Response failed 2 **** ${khalesPaymentBody.paymentBillInfo} : PayFailed");
        // UtilsFunctions.createToast(
        //     "${paymentBody.paymentBillInfo} : PayFailed");
        Common.logout();
        Navigator.pushAndRemoveUntil<dynamic>(
          context,
          MaterialPageRoute<dynamic>(
            builder: (BuildContext context) => Login(),
          ),
          (route) => false,
        );
      } else if (statusCode == 408) {
        Progress.dismiss();
        UtilsFunctions.createToast("Request Time Out");
      } else {
        Progress.dismiss();
        insertIntoTransactionsDB(khalesPaymentBody.paymentBillInfo, "PayFailed",Common.Khales);
        UtilsFunctions.createToast('فشل في الدفع برجاء المحاولة لاحقا');
        reversalCardElectricity(
            context, khalesPaymentBody.paymentBillInfo);
      }
    } else {
      UtilsFunctions.createToast(Translations.of(context)!.errorPleaseTryAgain);
    }
  }

  reversalCardElectricity(context, PaymentBillInfo) async {
    try {

      http.Response response =
          await reversalCardEelectricityApi(PaymentBillInfo);
      int statusCode = response.statusCode;
      print(response.body);
      Progress.dismiss();
      if (statusCode == 200) {
        Common.speak("retrieved_process");
        insertIntoTransactionsDB(PaymentBillInfo, "CancelSuccess", Common.Khales);
        deleteFromTransactionsDB(PaymentBillInfo);
        UtilsFunctions.createToast("تم الغاء الشحنة");
        Navigator.pushAndRemoveUntil<dynamic>(
          context,
          MaterialPageRoute<dynamic>(
            builder: (BuildContext context) => MainHome(),
          ),
          (route) => false,
        );
      } else if (statusCode == 401) {
        insertIntoTransactionsDB(PaymentBillInfo, "CancelFailed", Common.Khales);
        UtilsFunctions.createToast("${PaymentBillInfo} : CancelFailed");
        Common.logout();
        Navigator.pushAndRemoveUntil<dynamic>(
          context,
          MaterialPageRoute<dynamic>(
            builder: (BuildContext context) => Login(),
          ),
          (route) => false,
        );
      } else if (statusCode == 408) {
        Progress.dismiss();
        UtilsFunctions.createToast("Request Time Out");
      } else {
        insertIntoTransactionsDB(PaymentBillInfo, "CancelFailed", Common.Khales);
        UtilsFunctions.createToast("CancelFailed");
        UtilsFunctions.createToast(statusCode.toString());
        Navigator.pushAndRemoveUntil<dynamic>(
          context,
          MaterialPageRoute<dynamic>(
            builder: (BuildContext context) => MainHome(),
          ),
          (route) => false,
        );
      }
    } catch (e) {
      insertIntoTransactionsDB(PaymentBillInfo, "CancelFailed", Common.Khales);
      UtilsFunctions.createToast("CancelFailed");
      print("e" + e.toString());
      reversalCardElectricity(context, PaymentBillInfo);
      // UtilsFunctions.createToast(Translations.of(context)!.errorPleaseTryAgain);
    }
  }

  createLogsFacilityCards(context, CreateLogBody) async {
    try {
      http.Response response = await createLogApi(CreateLogBody);
      int statusCode = response.statusCode;
      print(response.body);
      Progress.dismiss();
      if (statusCode == 200) {
        UtilsFunctions.createToast("تم حفظ تفاصيل العملية");
      } else if (statusCode == 401) {
        Common.logout();
        Navigator.pushAndRemoveUntil<dynamic>(
          context,
          MaterialPageRoute<dynamic>(
            builder: (BuildContext context) => Login(),
          ),
          (route) => false,
        );
      } else if (statusCode == 408) {
        Progress.dismiss();
        UtilsFunctions.createToast("Request Time Out");
      } else {
        UtilsFunctions.createToast(statusCode.toString());
        Navigator.pushAndRemoveUntil<dynamic>(
          context,
          MaterialPageRoute<dynamic>(
            builder: (BuildContext context) => MainHome(),
          ),
          (route) => false,
        );
      }
    } catch (e) {
      UtilsFunctions.createToast(e.toString());
      print("e" + e.toString());
      createLogsFacilityCards(context, CreateLogBody);
    }
  }

  /// Damen Services Enquiry and Payment
  enquiryDamenServices(
      BuildContext context,
      String version,
      DamenEnquiryBody damenEnquiryBody,
      String serviceID,
      String serviceName,
      int paymentType,
      String cardType) async {
    try {
      Common.speak("inquiring");
      http.Response response =
          await enquiryDamenServicesApi(version, damenEnquiryBody);
      int statusCode = response.statusCode;
      Progress.dismiss();
      if (statusCode == 200) {
        SharedPreferences prefs = await SharedPreferences.getInstance();

        EnquiryResponse enquiryResponse =
            EnquiryResponse.fromJson(json.decode(response.body));
        if (enquiryResponse.code == 200) {
          print("enquiryBody: ${damenEnquiryBody.toString()}");
          int currentServiceListVersion =
              prefs.getInt(Common.ServiceListVersion) == null
                  ? 0
                  : prefs.getInt(Common.ServiceListVersion)!;
          if (enquiryResponse.data!.serviceListVersion! >
              currentServiceListVersion) {
            prefs.setInt(Common.ServiceListVersion,
                enquiryResponse.data!.serviceListVersion!);
            prefs.setBool(Common.isNewServices, true);
          }
          Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                  builder: (context) => DamenServicesPayment(
                      serviceID,
                      serviceName,
                      enquiryResponse.data!,
                      damenEnquiryBody.currentServiceProviderId,
                      paymentType,
                      damenEnquiryBody.damenCard,
                      damenEnquiryBody.CardCount,
                      cardType,
                      damenEnquiryBody.serviceVersion)));
        } else if (enquiryResponse.code == 888) {
          UtilsFunctions.createToast("جاري تحديث بيانات الخدمة");
          Future.delayed(Duration(milliseconds: 1200), () {
            Common.speak("service_is_being_updated");
          });

          ServicesProgress.show(context);
          BlocProvider.of<HomeCubit>(context)
              .getPartialServices(context, serviceID, false);
        } else {
          if (enquiryResponse.message!.contains("رقم العميل غير صحيح") ||
              enquiryResponse.message!
                  .contains("Bill account is not available")) {
            UtilsFunctions.createToast("الرقم غير صحيح");
            Common.speak("invalid_number");
          } else {
            if (enquiryResponse.message!.contains("هذا ليس كارت شحن")) {}
            UtilsFunctions.createToast(enquiryResponse.message!);
          }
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
      } else if (statusCode == 408) {
        Progress.dismiss();
        UtilsFunctions.createToast("Request Time Out");
      } else {
        UtilsFunctions.createToast(
            Translations.of(context)!.errorPleaseTryAgain);
      }
    } catch (e) {
      UtilsFunctions.createToast(e.toString());
      Progress.dismiss();
    }
  }

  payDamenServices(
      BuildContext context,
      String version,
      DamenPaymentBody damenPaymentBody,
      String serviceID,
      String serviceName,
      String cardType) async {
    DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
    AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
    String type = androidInfo.brand;
    SharedPreferences prefs = await SharedPreferences.getInstance();
    CreateLogBody createLogBody;
    try {
      if (damenPaymentBody.damenCard.gasData.CARD_ID.isNotEmpty) {
        insertIntoTransactionsDB(
            damenPaymentBody.paymentBillInfo, "Pending", Common.Damen);
        Progress.show(context);
        // UtilsFunctions.createToast("${paymentBody.paymentBillInfo} : Pending");
        print("damenPaymentBody: ${damenPaymentBody.toString()}");
        http.Response response =
            await payDamenServicesApi(version, damenPaymentBody);
        print("payDamenServices Response${response.body.toString()}");
        int statusCode = response.statusCode;
        print("Damen StatsCode: $statusCode");
        // Progress.dismiss();
        PaymentResponse paymentResponse =
            PaymentResponse.fromJson(json.decode(response.body));
        if (statusCode == 200) {
          print("Enter Pay Response ** statusCode == 200");

          print("Enter Pay Response.code ** ${paymentResponse.code}");

          if (paymentResponse.code == 200) {
            print("Enter Pay Response **** paymentResponse.code == 200");

            insertIntoTransactionsDB(
                damenPaymentBody.paymentBillInfo, "PaySuccess", Common.Damen);
            print(
                "Enter Pay Response **** ${damenPaymentBody.paymentBillInfo} : PaySuccess");

            if (paymentResponse.data!.CardData == null ||
                paymentResponse.data!.CardData!.isEmpty) {
              print("Empty Data ${paymentResponse.data!.CardData}");
              Common.speak("retrieved_process");
              insertIntoTransactionsDB(
                  damenPaymentBody.paymentBillInfo, "WriteFailed", Common.Damen);
              reversalDamenCard(
                  context, damenPaymentBody.paymentBillInfo, false);

              createLogBody = CreateLogBody(
                appVersion: Common.AppVersion,
                machineSerial: prefs.getString(Common.MachineSerial),
                charge: "Null From Backend",
                response: "Did not call Library",
                transactionId: int.parse(
                  paymentResponse.data!.transactionNumber!,
                ),
              );
              createLogsFacilityCards(context, createLogBody);
            } else {
              print(
                  "Enter DamenCardData: " + "${paymentResponse.data!.CardData}");

              await Common.platform
                  .invokeMethod('write${cardType}' + type + Common.Damen, [
                paymentResponse.data!.CardData,
                damenPaymentBody.damenCard.gasData.CARD_ID,
                paymentResponse.data!.CardMetadata ??  "-"
              ]).then((value) {
                print("write  Lib Response **** statusCode: " +
                    "${value["statusCode"]}");

                if (value["statusCode"] == 100) {
                  insertIntoTransactionsDB(
                      damenPaymentBody.paymentBillInfo, "WriteSuccess", Common.Damen);
                  print(
                      "Insert Into DB: **** ${damenPaymentBody.paymentBillInfo} : WriteSuccess");
                  // write success confirmation
                  createLogBody = CreateLogBody(
                    appVersion: Common.AppVersion,
                    machineSerial: prefs.getString(Common.MachineSerial),
                    charge: paymentResponse.data!.CardData,
                    response: "${value["statusCode"]} : Write Success",
                    transactionId:
                    int.parse(paymentResponse.data!.transactionNumber!),
                  );
                  reversalDamenCard(
                      context, damenPaymentBody.paymentBillInfo, true);
                  Progress.dismiss();
                  Common.speak("payment_success");
                  Future.delayed(Duration(milliseconds: 1000), () {
                    Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                            builder: (context) => PaymentDetails(
                                serviceID,
                                serviceName,
                                damenPaymentBody.damenCard.gasData.CARD_ID,
                                paymentResponse.data!)));
                  });
                } else {
                  insertIntoTransactionsDB(
                      damenPaymentBody.paymentBillInfo, "WriteFailed", Common.Damen);
                  Progress.dismiss();
                  print(
                      "Enter writeElectricity Response **** ${damenPaymentBody.paymentBillInfo} : WriteFailed");
                  Common.speak("retrieved_process");
                  UtilsFunctions.createToast(
                      "حدث خطأ اثناء كتابة الشحنة ,  جاري الغاء الشحنة");
                  reversalDamenCard(
                      context, damenPaymentBody.paymentBillInfo, false);
                  createLogBody = CreateLogBody(
                    appVersion: Common.AppVersion,
                    machineSerial: prefs.getString(Common.MachineSerial),
                    charge: paymentResponse.data!.CardData,
                    response: "${value["statusCode"]} }",
                    transactionId:
                    int.parse(paymentResponse.data!.transactionNumber!),
                  );
                }
                createLogsFacilityCards(context, createLogBody);
              });
            }
          } else {
            Progress.dismiss();
            print(
                "Enter Pay Response failed 1** ${damenPaymentBody.paymentBillInfo} : PayFailed");
            reversalDamenCard(context, damenPaymentBody.paymentBillInfo, false);
            // Progress.dismiss();
            UtilsFunctions.createToast(paymentResponse.message!);
            if (paymentResponse.message == "رصيد غير كافى") {
              Common.speak("not_enough_balance");
            }
            insertIntoTransactionsDB(
                damenPaymentBody.paymentBillInfo, "PayFailed", Common.Damen);
          }
        } else if (statusCode == 401) {
          Progress.dismiss();
          print("Enter Pay Response **** statusCode == 401");

          insertIntoTransactionsDB(
              damenPaymentBody.paymentBillInfo, "PayFailed", Common.Damen);
          reversalDamenCard(context, damenPaymentBody.paymentBillInfo, false);
          print(
              "Enter Pay Response failed 2 **** ${damenPaymentBody.paymentBillInfo} : PayFailed");
          Common.logout();
          Navigator.pushAndRemoveUntil<dynamic>(
            context,
            MaterialPageRoute<dynamic>(
              builder: (BuildContext context) => Login(),
            ),
            (route) => false,
          );
        } else if (statusCode == 408) {
          Progress.dismiss();
          UtilsFunctions.createToast("Request Time Out");
        } else {
          Progress.dismiss();
          insertIntoTransactionsDB(
              damenPaymentBody.paymentBillInfo, "PayFailed", Common.Damen);
          print(
              "Enter Pay Response failed 3 **** ${damenPaymentBody.paymentBillInfo} : PayFailed");
          reversalDamenCard(context, damenPaymentBody.paymentBillInfo, false);

          // Progress.dismiss();
        }
      } else {
        UtilsFunctions.createToast(
            Translations.of(context)!.errorPleaseTryAgain);
      }
    } catch (e) {
      Progress.dismiss();
      UtilsFunctions.createToast(e.toString());
    }
  }

  reversalDamenCard(context, PaymentBillInfo, bool chargeStatus) async {
    try {
      http.Response response =
          await reversalDamenCardApi(PaymentBillInfo, chargeStatus);
      int statusCode = response.statusCode;
      print("reversalDamenCard Cubit: ${response.body}");
      print("response.statusCode: ${response.statusCode}");
      Progress.dismiss();
      if (statusCode == 200) {
        insertIntoTransactionsDB(PaymentBillInfo, "CancelSuccess", Common.Damen);
        // deleteFromTransactionsDB(PaymentBillInfo);
        print("chargeStatus: $chargeStatus");
        if (chargeStatus) {
          print("تم كتابة الشحنة بنجاح داخلي");
        } else {
          print("تم الغاء الشحنة بنجاح داخلي");
          Common.speak("retrieved_process");
          UtilsFunctions.createToast("تم الغاء الشحنة");
          Navigator.pushAndRemoveUntil<dynamic>(
            context,
            MaterialPageRoute<dynamic>(
              builder: (BuildContext context) => MainHome(),
            ),
            (route) => false,
          );
        }
      } else if (statusCode == 401) {
        insertIntoTransactionsDB(PaymentBillInfo, "CancelFailed", Common.Damen);
        UtilsFunctions.createToast("${PaymentBillInfo} : CancelFailed");
        Common.logout();
        Navigator.pushAndRemoveUntil<dynamic>(
          context,
          MaterialPageRoute<dynamic>(
            builder: (BuildContext context) => Login(),
          ),
          (route) => false,
        );
      } else if (statusCode == 408) {
        Progress.dismiss();
        UtilsFunctions.createToast("Request Time Out");
      } else {
        insertIntoTransactionsDB(PaymentBillInfo, "CancelFailed", Common.Damen);
        UtilsFunctions.createToast("CancelFailed");
        // UtilsFunctions.createToast(statusCode.toString());
        Navigator.pushAndRemoveUntil<dynamic>(
          context,
          MaterialPageRoute<dynamic>(
            builder: (BuildContext context) => MainHome(),
          ),
          (route) => false,
        );
      }
    } catch (e) {
      insertIntoTransactionsDB(PaymentBillInfo, "CancelFailed", Common.Damen);
      // reversalDamenCard(context, PaymentBillInfo, false);
      Navigator.pushAndRemoveUntil<dynamic>(
        context,
        MaterialPageRoute<dynamic>(
          builder: (BuildContext context) => MainHome(),
        ),
        (route) => false,
      );
      print("e" + e.toString());

      // UtilsFunctions.createToast(Translations.of(context)!.errorPleaseTryAgain);
    }
  }

  /// Fawry Services Enquiry and Payment
  enquiryFawryServices(
      BuildContext context,
      String version,
      FawryEnquiryBody fawryEnquiryBody,
      String serviceID,
      String serviceName,
      int paymentType,
      String cardType) async {
    try {
      Common.speak("inquiring");
      http.Response response =
          await enquiryFawryServicesApi(version, fawryEnquiryBody);
      int statusCode = response.statusCode;
      Progress.dismiss();
      if (statusCode == 200) {
        SharedPreferences prefs = await SharedPreferences.getInstance();

        EnquiryResponse enquiryResponse =
            EnquiryResponse.fromJson(json.decode(response.body));
        if (enquiryResponse.code == 200) {
          print("enquiryBody: ${fawryEnquiryBody.toString()}");
          int currentServiceListVersion =
              prefs.getInt(Common.ServiceListVersion) == null
                  ? 0
                  : prefs.getInt(Common.ServiceListVersion)!;
          if (enquiryResponse.data!.serviceListVersion! >
              currentServiceListVersion) {
            prefs.setInt(Common.ServiceListVersion,
                enquiryResponse.data!.serviceListVersion!);
            prefs.setBool(Common.isNewServices, true);
          }
          Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                  builder: (context) => FawryServicesPayment(
                      serviceID,
                      serviceName,
                      enquiryResponse.data!,
                      paymentType,
                      fawryEnquiryBody.cardData!,
                      cardType,
                      fawryEnquiryBody.serviceVersion!)));
        } else if (enquiryResponse.code == 888) {
          UtilsFunctions.createToast("جاري تحديث بيانات الخدمة");
          Future.delayed(Duration(milliseconds: 1200), () {
            Common.speak("service_is_being_updated");
          });

          ServicesProgress.show(context);
          BlocProvider.of<HomeCubit>(context)
              .getPartialServices(context, serviceID, false);
        } else {
          if (enquiryResponse.message!.contains("رقم العميل غير صحيح") ||
              enquiryResponse.message!
                  .contains("Bill account is not available")) {
            UtilsFunctions.createToast("الرقم غير صحيح");
            Common.speak("invalid_number");
          } else {
            if (enquiryResponse.message!.contains("هذا ليس كارت شحن")) {}
            UtilsFunctions.createToast(enquiryResponse.message!);
          }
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
      } else if (statusCode == 408) {
        Progress.dismiss();
        UtilsFunctions.createToast("Request Time Out");
      } else {
        UtilsFunctions.createToast(
            Translations.of(context)!.errorPleaseTryAgain);
      }
    } catch (e) {
      UtilsFunctions.createToast(e.toString());
      Progress.dismiss();
    }
  }

  payFawryServices(
      BuildContext context,
      String version,
      FawryPaymentBody fawryPaymentBody,
      String serviceID,
      String serviceName,
      String cardType) async {
    try {
      if (fawryPaymentBody.cardData.eSCFBTList!.isNotEmpty) {
        DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
        AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
        SharedPreferences prefs = await SharedPreferences.getInstance();
        String type = androidInfo.brand;
        CreateLogBody createLogBody;
        var billingAcct = "";
        insertIntoTransactionsDB(
            fawryPaymentBody.paymentBillInfo, "Pending", Common.Fawry);
        Progress.show(context);
        print("FawryPaymentBody: ${fawryPaymentBody.toString()}");
        http.Response response =
            await payFawryServicesApi(version, fawryPaymentBody);
        print("payFawryServices Response${response.body.toString()}");

        int statusCode = response.statusCode;
        print("Fawry StatsCode: $statusCode");
        // Progress.dismiss();

        if (statusCode == 200) {
          PaymentResponse paymentResponse = PaymentResponse.fromJson(json.decode(response.body));

          print("Enter Pay Response ** statusCode == 200");

          print("Enter Pay Response.code ** ${paymentResponse.code}");

          if (paymentResponse.code == 200) {
            print("Enter Pay Response **** paymentResponse.code == 200");

            insertIntoTransactionsDB(
                fawryPaymentBody.paymentBillInfo, "PaySuccess", Common.Fawry);
            print(
                "Enter Pay Response **** ${fawryPaymentBody.paymentBillInfo} : PaySuccess");

            if (paymentResponse.data!.CardData == null ||
                paymentResponse.data!.CardData!.isEmpty) {
              Progress.dismiss();
              print("Empty Data ${paymentResponse.data!.CardData}");
              UtilsFunctions.createToast('تعذر شحن الكارت لتعذر الوصول للمزود');
              createLogBody = CreateLogBody(
                appVersion: Common.AppVersion,
                machineSerial: fawryPaymentBody.machineSerial,
                charge: "Null From Backend",
                response: "Did not call Library",
                transactionId: int.parse(
                  paymentResponse.data!.transactionNumber!,
                ),
              );
              createLogsFacilityCards(context, createLogBody);
              // Common.speak("retrieved_process");
              insertIntoTransactionsDB(
                  fawryPaymentBody.paymentBillInfo, "WriteFailed", Common.Fawry);
              reversalCardElectricityFawry(
                  context, fawryPaymentBody.paymentBillInfo);
            } else {
              print("Before Calling Fawry Lib:**" + "Invoke Fawry Lib");


                await Common.platform
                    .invokeMethod('write${cardType}' + type + Common.Fawry, [
                  paymentResponse.data!.CardData ?? "",
                  fawryPaymentBody.cardData.billingAcct ?? "",
                  paymentResponse.data!.CardMetadata ?? ""
                ])
                    .then((value) {
                  print("write  Lib Response **** statusCode: " +
                      "${value["statusCode"]}");

                  if (value["statusCode"] == 100) {
                    insertIntoTransactionsDB(fawryPaymentBody.paymentBillInfo,
                        "WriteSuccess", Common.Fawry);
                    print(
                        "Insert Into DB: **** ${fawryPaymentBody.paymentBillInfo} : WriteSuccess");
                    createLogBody = CreateLogBody(
                      appVersion: Common.AppVersion,
                      machineSerial: fawryPaymentBody.machineSerial,
                      charge: paymentResponse.data!.CardData,
                      response: "${value["statusCode"]} : Write Success",
                      transactionId:
                      int.parse(paymentResponse.data!.transactionNumber!),
                    );
                    Progress.dismiss();

                    Common.speak("payment_success");
                    Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                            builder: (context) => PaymentDetails(
                                serviceID,
                                serviceName,
                                fawryPaymentBody.cardData.billingAcct!,
                                paymentResponse.data!)));
                    // Future.delayed(Duration(milliseconds: 1000), () {
                    //
                    // });
                  } else {
                    Progress.dismiss();
                    createLogBody = CreateLogBody(
                      appVersion: Common.AppVersion,
                      machineSerial: fawryPaymentBody.machineSerial,
                      charge: paymentResponse.data!.CardData,
                      response: "${value["statusCode"]} :${value["message"]}",
                      transactionId:
                      int.parse(paymentResponse.data!.transactionNumber!),
                    );
                    insertIntoTransactionsDB(fawryPaymentBody.paymentBillInfo,
                        "WriteFailed", Common.Fawry);
                    print(
                        "Enter writeElectricity Response **** ${fawryPaymentBody.paymentBillInfo} : WriteFailed");
                    UtilsFunctions.createToast(
                        "حدث خطأ اثناء كتابة الشحنة ,  جاري الغاء الشحنة");
                    reversalCardElectricityFawry(context, fawryPaymentBody.paymentBillInfo);
                  }
                  createLogsFacilityCards(context, createLogBody);
                });


            }
          } else {
            Progress.dismiss();
            print(
                "Enter Pay Response failed 1** ${fawryPaymentBody.paymentBillInfo} : PayFailed");
            UtilsFunctions.createToast(paymentResponse.message!);
            if (paymentResponse.message == "رصيد غير كافى") {
              Common.speak("not_enough_balance");
            }else{
              insertIntoTransactionsDB(fawryPaymentBody.paymentBillInfo, "PayFailed", Common.Fawry);
              reversalCardElectricityFawry(
                  context, fawryPaymentBody.paymentBillInfo);
            }

          }
        }
        else if (statusCode == 401) {
          Progress.dismiss();
          print("Enter Pay Response **** statusCode == 401");

          insertIntoTransactionsDB(fawryPaymentBody.paymentBillInfo, "PayFailed", Common.Fawry);
          print(
              "Enter Pay Response failed 2 **** ${fawryPaymentBody.paymentBillInfo} : PayFailed");
          Common.logout();
          Navigator.pushAndRemoveUntil<dynamic>(
            context,
            MaterialPageRoute<dynamic>(
              builder: (BuildContext context) => Login(),
            ),
            (route) => false,
          );
        }
        else if (statusCode == 408) {
          Progress.dismiss();
          UtilsFunctions.createToast("Request Time Out");
          // insertIntoTransactionsDB(
          //     fawryPaymentBody.paymentBillInfo, "TimeOut", Common.Fawry);
          // _networkHelper.onReconnect(() {
          //   reversalCardElectricityFawry(
          //       context, fawryPaymentBody.paymentBillInfo);
          //   // call reversal on reconnect
          // });
        }
        else {
          Progress.dismiss();
          insertIntoTransactionsDB(fawryPaymentBody.paymentBillInfo, "PayFailed", cardType);
          // UtilsFunctions.createToast(paymentResponse.message!);
          UtilsFunctions.createToast('فشل في الدفع برجاء المحاولة لاحقا');
          // print(
          //     "Enter Pay Response failed 3 **** ${fawryPaymentBody.paymentBillInfo} : PayFailed");
          reversalCardElectricityFawry(
              context, fawryPaymentBody.paymentBillInfo);
          // Progress.dismiss();
        }
      }
      else {
        Progress.dismiss();
        UtilsFunctions.createToast(
            Translations.of(context)!.errorPleaseTryAgain);
      }
    } catch (e) {
      Progress.dismiss();
      UtilsFunctions.createToast(e.toString());
      print('FawryException: ${e.toString()}');
      // if (e is SocketException) {
      //   _networkHelper.onReconnect(() {
      //     reversalCardElectricityFawry(
      //         context, fawryPaymentBody.paymentBillInfo);
      //   });
      // }

    }
  }


  reversalCardElectricityFawry(context, PaymentBillInfo) async {
    try {

      http.Response response =
      await reversalCardElectricityFawryApi(PaymentBillInfo);
      int statusCode = response.statusCode;
      print(response.body);
      Progress.dismiss();
      if (statusCode == 200) {
        ReversalResponse reversalResponse = ReversalResponse.fromJson(json.decode(response.body));
        insertIntoTransactionsDB(PaymentBillInfo, "CancelSuccess", Common.Fawry);
        deleteFromTransactionsDB(PaymentBillInfo);
        Future.delayed(Duration(seconds: 1));
        Navigator.pushAndRemoveUntil<dynamic>(
          context,
          MaterialPageRoute<dynamic>(
            builder: (BuildContext context) => MainHome(),
          ),
              (route) => false,
        );
        if(reversalResponse.code! !=403){
          Common.speak("retrieved_process");
          UtilsFunctions.createToast("تم الغاء الشحنة");

        }

      } else if (statusCode == 401) {
        insertIntoTransactionsDB(PaymentBillInfo, "CancelFailed", Common.Fawry);
        UtilsFunctions.createToast("${PaymentBillInfo} : CancelFailed");
        Common.logout();
        Navigator.pushAndRemoveUntil<dynamic>(
          context,
          MaterialPageRoute<dynamic>(
            builder: (BuildContext context) => Login(),
          ),
              (route) => false,
        );
      } else if (statusCode == 408) {
        Progress.dismiss();
        UtilsFunctions.createToast("Request Time Out");
      } else {
        insertIntoTransactionsDB(PaymentBillInfo, "CancelFailed", Common.Fawry);
        UtilsFunctions.createToast("CancelFailed");
        UtilsFunctions.createToast(statusCode.toString());
        Navigator.pushAndRemoveUntil<dynamic>(
          context,
          MaterialPageRoute<dynamic>(
            builder: (BuildContext context) => MainHome(),
          ),
              (route) => false,
        );
      }
    } catch (e) {
      insertIntoTransactionsDB(PaymentBillInfo, "CancelFailed", Common.Fawry);
      UtilsFunctions.createToast("CancelFailed");
      print("e" + e.toString());
      reversalCardElectricityFawry(context, PaymentBillInfo);
      // UtilsFunctions.createToast(Translations.of(context)!.errorPleaseTryAgain);
    }
  }
  ///
  /// CM Services Enquiry and Payment
  enquiryCMServices(
      BuildContext context,
      String version,
      CMEnquiryBody cmEnquiryBody,
      String serviceID,
      String serviceName,
      int paymentType,
      String cardType) async {
    try {
      Progress.show(context);
      Common.speak("inquiring");
      http.Response response =
      await enquiryCMServicesApi(version, cmEnquiryBody);
      int statusCode = response.statusCode;
      Progress.dismiss();
      if (statusCode == 200) {
        SharedPreferences prefs = await SharedPreferences.getInstance();

        EnquiryResponse enquiryResponse =
        EnquiryResponse.fromJson(json.decode(response.body));
        if (enquiryResponse.code == 200) {
          print("enquiryBody: ${cmEnquiryBody.toString()}");
          int currentServiceListVersion =
          prefs.getInt(Common.ServiceListVersion) == null
              ? 0
              : prefs.getInt(Common.ServiceListVersion)!;
          if (enquiryResponse.data!.serviceListVersion! >
              currentServiceListVersion) {
            prefs.setInt(Common.ServiceListVersion,
                enquiryResponse.data!.serviceListVersion!);
            prefs.setBool(Common.isNewServices, true);
          }
          Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                  builder: (context) => CMServicesPayment(
                      serviceID,
                      serviceName,
                      enquiryResponse.data!,
                      paymentType,
                      cardType,
                      cmEnquiryBody.serviceVersion,
                      cmEnquiryBody.fields)));
        } else if (enquiryResponse.code == 888) {
          UtilsFunctions.createToast("جاري تحديث بيانات الخدمة");
          Future.delayed(Duration(milliseconds: 1200), () {
            Common.speak("service_is_being_updated");
          });

          ServicesProgress.show(context);
          BlocProvider.of<HomeCubit>(context)
              .getPartialServices(context, serviceID, false);
        } else {
          if (enquiryResponse.message!.contains("رقم العميل غير صحيح") ||
              enquiryResponse.message!
                  .contains("Bill account is not available")) {
            UtilsFunctions.createToast("الرقم غير صحيح");
            Common.speak("invalid_number");
          } else {
            if (enquiryResponse.message!.contains("هذا ليس كارت شحن")) {}
            UtilsFunctions.createToast(enquiryResponse.message!);
          }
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
      } else if (statusCode == 408) {
        Progress.dismiss();
        UtilsFunctions.createToast("Request Time Out");
      } else {
        UtilsFunctions.createToast(
            Translations.of(context)!.errorPleaseTryAgain);
      }
    } catch (e) {
      UtilsFunctions.createToast(e.toString());
      Progress.dismiss();
    }
  }

  payCMServices(
      BuildContext context,
      String version,
      CMPaymentBody cmPaymentBody,
      String serviceID,
      String serviceName,
      String cardType) async {
    try {

        DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
        AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
        SharedPreferences prefs = await SharedPreferences.getInstance();
        String type = androidInfo.brand;
        CreateLogBody createLogBody;
        var billingAcct = "";

        Progress.show(context);
        print("CMPaymentBody: ${cmPaymentBody.toString()}");
        http.Response response =
        await payCMServicesApi(version, cmPaymentBody);
        print("payCMPaymentBody Response${response.body.toString()}");

        int statusCode = response.statusCode;
        print("CM StatsCode: $statusCode");
        // Progress.dismiss();

        if (statusCode == 200) {
          PaymentResponse paymentResponse = PaymentResponse.fromJson(json.decode(response.body));

          print("Enter Pay Response ** statusCode == 200");

          print("Enter Pay Response.code ** ${paymentResponse.code}");
          print("Enter Pay Response.cMTransactionID ** ${paymentResponse.data!.cMTransactionID}");

          if (paymentResponse.code == 200) {
            print("Enter Pay Response **** paymentResponse.code == 200");

            if (paymentResponse.data!.cMTransactionID == null ||
                paymentResponse.data!.cMTransactionID ==0) {
              Progress.dismiss();
              print("Empty Data ${paymentResponse.data!.cMTransactionID}");
              UtilsFunctions.createToast('تعذر شحن الكارت لتعذر الوصول للمزود');
              createLogBody = CreateLogBody(
                appVersion: Common.AppVersion,
                machineSerial: cmPaymentBody.machineSerial,
                charge: "Null From Backend",
                response: "Did not call Library",
                transactionId: int.parse(
                  paymentResponse.data!.transactionNumber!,
                ),
              );
              createLogsFacilityCards(context, createLogBody);
            } else {
              print("Before Calling CM Lib:**" + "Invoke CM Lib");

              await Common.platform
                  .invokeMethod('write${cardType}' + type + Common.CM, {
                "transactionId": paymentResponse.data!.cMTransactionID,
              },).then((value) {
                print("write  Lib Response **** statusCode: " +
                    "${value["statusCode"]}");

                if (value["statusCode"] == 100) {

                  createLogBody = CreateLogBody(
                    appVersion: Common.AppVersion,
                    machineSerial: cmPaymentBody.machineSerial,
                    charge: '${paymentResponse.data!.cMTransactionID}',
                    response: "${value["statusCode"]} : Write Success",
                    transactionId:
                    int.parse(paymentResponse.data!.transactionNumber!),
                  );
                  Progress.dismiss();

                  Common.speak("payment_success");
                  Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                          builder: (context) => PaymentDetails(
                              serviceID,
                              serviceName,
                              '${paymentResponse.data!.cMTransactionID!}',
                              paymentResponse.data!)));
                  // Future.delayed(Duration(milliseconds: 1000), () {
                  //
                  // });
                } else {
                  Progress.dismiss();
                  createLogBody = CreateLogBody(
                    appVersion: Common.AppVersion,
                    machineSerial: cmPaymentBody.machineSerial,
                    charge: paymentResponse.data!.CardData,
                    response: "${value["statusCode"]} :${value["message"]}",
                    transactionId:
                    int.parse(paymentResponse.data!.transactionNumber!),
                  );
                  print(
                      "Enter writeElectricity Response **** ${cmPaymentBody.paymentBillInfo} : WriteFailed");
                  UtilsFunctions.createToast(
                      "حدث خطأ اثناء كتابة الشحنة ,  جاري الغاء الشحنة");
                  reversalCardElectricityFawry(context, cmPaymentBody.paymentBillInfo);
                }
                createLogsFacilityCards(context, createLogBody);
              });


            }
          } else {
            Progress.dismiss();
            print(
                "Enter Pay Response failed 1** ${cmPaymentBody.paymentBillInfo} : PayFailed");
            UtilsFunctions.createToast(paymentResponse.message!);
            if (paymentResponse.message == "رصيد غير كافى") {
              Common.speak("not_enough_balance");
            }

          }
        }
        else if (statusCode == 401) {
          Progress.dismiss();
          print("Enter Pay Response **** statusCode == 401");

         Common.logout();
          Navigator.pushAndRemoveUntil<dynamic>(
            context,
            MaterialPageRoute<dynamic>(
              builder: (BuildContext context) => Login(),
            ),
                (route) => false,
          );
        }
        else if (statusCode == 408) {
          Progress.dismiss();
          UtilsFunctions.createToast("Request Time Out");
          // insertIntoTransactionsDB(
          //     fawryPaymentBody.paymentBillInfo, "TimeOut", Common.Fawry);
          // _networkHelper.onReconnect(() {
          //   reversalCardElectricityFawry(
          //       context, fawryPaymentBody.paymentBillInfo);
          //   // call reversal on reconnect
          // });
        }
        else {
          Progress.dismiss();
          UtilsFunctions.createToast('فشل في الدفع برجاء المحاولة لاحقا');

        }


    } catch (e) {
      Progress.dismiss();
      UtilsFunctions.createToast(e.toString());
      print('FawryException: ${e.toString()}');
      // if (e is SocketException) {
      //   _networkHelper.onReconnect(() {
      //     reversalCardElectricityFawry(
      //         context, fawryPaymentBody.paymentBillInfo);
      //   });
      // }

    }
  }



  ///
  checkDirectPay(
    String serviceID,
    String serviceName,
    String currentProviderID,
    String providerID,
    String providerName,
    String categoryID,
    String categoryName,
    int paymentType,
    BuildContext context,
    int exceptionCase,
    int serviceVersion,
    bool fieldsAutoUpdateEnabled,
  ) async {
    try {
      // print("paymentType : ${paymentType}");
      // print("exceptionCase : ${exceptionCase}");
      // print("currentProviderID : ${currentProviderID}");

      var response = await DataBaseRepositry.getParameters(serviceID);
      print("fieldsAutoUpdateEnabled $serviceID ::: $fieldsAutoUpdateEnabled");
      if (paymentType == 5) {
        final utilityType = getUtilityType(exceptionCase);

        /// ===== CARD SERVICES =====
        if (currentProviderID == "8") {
          navigateToCardService(
            context: context,
            page: KhalesServicesEnquiry(
              serviceID,
              serviceName,
              currentProviderID,
              providerID,
              providerName,
              categoryID,
              categoryName,
              paymentType,
              "",
              5,
              utilityType,
              serviceVersion,
            ),
          );
        }

        else if (currentProviderID == "10" || currentProviderID == "11") {
          navigateToCardService(
            context: context,
            page: DamenServicesEnquiry(
              serviceID,
              serviceName,
              currentProviderID,
              providerID,
              providerName,
              categoryID,
              categoryName,
              paymentType,
              "",
              5,
              utilityType,
              serviceVersion,
            ),
          );
        }

        else if (currentProviderID == "2") {
          navigateToCardService(
            context: context,
            page: FawryServicesEnquiry(
              serviceID,
              serviceName,
              currentProviderID,
              providerID,
              providerName,
              categoryID,
              categoryName,
              paymentType,
              "",
              5,
              utilityType,
              serviceVersion,
            ),
          );
        }

        else if (currentProviderID == "1") {
          navigateToCardService(
            context: context,
            page: CMServicesEnquiry(
              serviceID,
              serviceName,
              currentProviderID,
              providerID,
              providerName,
              categoryID,
              categoryName,
              paymentType,
              "",
              5,
              utilityType,
              serviceVersion,
            ),
          );
        }
      }
      else {
        /// ===== NON CARD SERVICES =====
        // if (response.isNotEmpty) {
        //   Navigator.push(
        //     context,
        //     MaterialPageRoute(
        //       builder: (_) => ServicesEnquiry(
        //         serviceID,
        //         serviceName,
        //         currentProviderID,
        //         providerID,
        //         providerName,
        //         categoryID,
        //         categoryName,
        //         paymentType,
        //         "",
        //         -1,
        //         serviceVersion,
        //         fieldsAutoUpdateEnabled,
        //       ),
        //     ),
        //   );
        // }
        // else
          if (exceptionCase == 20) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => BelbaeyServiceEnquiry(
                serviceID,
                serviceName,
                currentProviderID,
                providerID,
                providerName,
                categoryID,
                categoryName,
                paymentType,
                "",
                -1,
                serviceVersion,
                fieldsAutoUpdateEnabled,
              ),
            ),
          );
        }
        else {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => ServicesEnquiry(
                serviceID,
                serviceName,
                currentProviderID,
                providerID,
                providerName,
                categoryID,
                categoryName,
                paymentType,
                "",
                -1,
                serviceVersion,
                fieldsAutoUpdateEnabled,
              ),
            ),
          );
        }
      }

      /* if (response.isNotEmpty) {
        if(response.first.nameAr=='cmob'){
          if (currentProviderID == "1") {
            {
              if (exceptionCase == 2) {
                //CardWater
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => CMServicesEnquiry(
                            serviceID,
                            serviceName,
                            currentProviderID,
                            providerID,
                            providerName,
                            categoryID,
                            categoryName,
                            paymentType,
                            "",
                            5,
                            "Water",
                            serviceVersion)));
              }
              //CardGas
              else if (exceptionCase == 3 ||
                  exceptionCase == 4 ||
                  exceptionCase == 5) {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => CMServicesEnquiry(
                            serviceID,
                            serviceName,
                            currentProviderID,
                            providerID,
                            providerName,
                            categoryID,
                            categoryName,
                            paymentType,
                            "",
                            5,
                            "Gas",
                            serviceVersion)));
              }
              //CardElectricity
              else {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => CMServicesEnquiry(
                            serviceID,
                            serviceName,
                            currentProviderID,
                            providerID,
                            providerName,
                            categoryID,
                            categoryName,
                            paymentType,
                            "",
                            5,
                            "Electricity",
                            serviceVersion)));
              }
            }
          }
        }
        else{
          Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => ServicesEnquiry(
                      serviceID,
                      serviceName,
                      currentProviderID,
                      providerID,
                      providerName,
                      categoryID,
                      categoryName,
                      paymentType,
                      "",
                      -1,
                      serviceVersion,
                      fieldsAutoUpdateEnabled )));
        }

      }
      else {
        // print("ElseEmpty");
        if (paymentType == 5) {
          print("exceptionCase: $exceptionCase ");
          print("currentProviderID: $currentProviderID ");
          if (currentProviderID == "8") {
            //CardWater
            if (exceptionCase == 2) {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => KhalesServicesEnquiry(
                          serviceID,
                          serviceName,
                          currentProviderID,
                          providerID,
                          providerName,
                          categoryID,
                          categoryName,
                          paymentType,
                          "",
                          5,
                          "Water",
                          serviceVersion)));
            }
            //CardGas
            else if (exceptionCase == 3 ||
                exceptionCase == 4 ||
                exceptionCase == 5) {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => KhalesServicesEnquiry(
                          serviceID,
                          serviceName,
                          currentProviderID,
                          providerID,
                          providerName,
                          categoryID,
                          categoryName,
                          paymentType,
                          "",
                          5,
                          "Gas",
                          serviceVersion)));
            }
            //CardElectricity
            else {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => KhalesServicesEnquiry(
                          serviceID,
                          serviceName,
                          currentProviderID,
                          providerID,
                          providerName,
                          categoryID,
                          categoryName,
                          paymentType,
                          "",
                          5,
                          "Electricity",
                          serviceVersion)));
            }
          } else if (currentProviderID == "10" || currentProviderID == "11") {
            if (exceptionCase == 2) {
              //CardWater
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => DamenServicesEnquiry(
                          serviceID,
                          serviceName,
                          currentProviderID,
                          providerID,
                          providerName,
                          categoryID,
                          categoryName,
                          paymentType,
                          "",
                          5,
                          "Water",
                          serviceVersion)));
            }
            //CardGas
            else if (exceptionCase == 3 ||
                exceptionCase == 4 ||
                exceptionCase == 5) {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => DamenServicesEnquiry(
                          serviceID,
                          serviceName,
                          currentProviderID,
                          providerID,
                          providerName,
                          categoryID,
                          categoryName,
                          paymentType,
                          "",
                          5,
                          "Gas",
                          serviceVersion)));
            }
            //CardElectricity
            else {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => DamenServicesEnquiry(
                          serviceID,
                          serviceName,
                          currentProviderID,
                          providerID,
                          providerName,
                          categoryID,
                          categoryName,
                          paymentType,
                          "",
                          5,
                          "Electricity",
                          serviceVersion)));
            }
          }
          else if (currentProviderID == "2") {
            {
              if (exceptionCase == 2) {
                //CardWater
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => FawryServicesEnquiry(
                            serviceID,
                            serviceName,
                            currentProviderID,
                            providerID,
                            providerName,
                            categoryID,
                            categoryName,
                            paymentType,
                            "",
                            5,
                            "Water",
                            serviceVersion)));
              }
              //CardGas
              else if (exceptionCase == 3 ||
                  exceptionCase == 4 ||
                  exceptionCase == 5) {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => FawryServicesEnquiry(
                            serviceID,
                            serviceName,
                            currentProviderID,
                            providerID,
                            providerName,
                            categoryID,
                            categoryName,
                            paymentType,
                            "",
                            5,
                            "Gas",
                            serviceVersion)));
              }
              //CardElectricity
              else {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => FawryServicesEnquiry(
                            serviceID,
                            serviceName,
                            currentProviderID,
                            providerID,
                            providerName,
                            categoryID,
                            categoryName,
                            paymentType,
                            "",
                            5,
                            "Electricity",
                            serviceVersion)));
              }
            }
          }
          else if (currentProviderID == "1") {
            {
              if (exceptionCase == 2) {
                //CardWater
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => CMServicesEnquiry(
                            serviceID,
                            serviceName,
                            currentProviderID,
                            providerID,
                            providerName,
                            categoryID,
                            categoryName,
                            paymentType,
                            "",
                            5,
                            "Water",
                            serviceVersion)));
              }
              //CardGas
              else if (exceptionCase == 3 ||
                  exceptionCase == 4 ||
                  exceptionCase == 5) {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => CMServicesEnquiry(
                            serviceID,
                            serviceName,
                            currentProviderID,
                            providerID,
                            providerName,
                            categoryID,
                            categoryName,
                            paymentType,
                            "",
                            5,
                            "Gas",
                            serviceVersion)));
              }
              //CardElectricity
              else {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => CMServicesEnquiry(
                            serviceID,
                            serviceName,
                            currentProviderID,
                            providerID,
                            providerName,
                            categoryID,
                            categoryName,
                            paymentType,
                            "",
                            5,
                            "Electricity",
                            serviceVersion)));
              }
            }
          }
        }
        else {
          if (exceptionCase == 20) {
            Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => BelbaeyServiceEnquiry(
                        serviceID,
                        serviceName,
                        currentProviderID,
                        providerID,
                        providerName,
                        categoryID,
                        categoryName,
                        paymentType,
                        "",
                        -1,
                        serviceVersion,
                        fieldsAutoUpdateEnabled)));
          } else {
            Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => ServicesEnquiry(
                        serviceID,
                        serviceName,
                        currentProviderID,
                        providerID,
                        providerName,
                        categoryID,
                        categoryName,
                        paymentType,
                        "",
                        -1,
                        serviceVersion,
                    fieldsAutoUpdateEnabled)));
          }

          // String? deviceId = await PlatformDeviceId.getDeviceId;
          // EnquiryBody enquiryBody = EnquiryBody(
          //   fields: [],
          //   currentServiceProviderId: int.parse(currentProviderID),
          //   serviceId: serviceID,
          //   inqueryAmount: "0",
          //   khalesElectricityCard:
          //       KhalesElectricityCard(billingAcct: "", cardData: ""),
          //   MachineSerial: deviceId ?? "0000",
          // );
          // Progress.show(context);
          // BlocProvider.of<ServicesCubit>(context).enquiryServices(
          //     context, "V1", enquiryBody, serviceID, serviceName, paymentType);
        }
      }*/
    } catch (ex) {
      Progress.dismiss();
      UtilsFunctions.createToast(Translations.of(context)!.errorPleaseTryAgain);
      print("DirectPaEx: ${ex.toString()}");
    }
  }

  isFavouriteService(String serviceID, BuildContext context) async {
    try {
      // print("Service id: " + serviceID);
      Service? response = await DataBaseRepositry.isFav(serviceID);
      emit(FavSuccessState(response));
    } catch (ex) {
      emit(ErrorState(ex.toString()));
    }
  }

  updateFavServices(BuildContext context, bool isFav, String serviceID) async {
    try {
      await DataBaseRepositry.updateFavService(isFav, serviceID);
      if (isFav) {
      } else {}
    } catch (e) {
      UtilsFunctions.createToast(Translations.of(context)!.errorPleaseTryAgain);
    }
  }

  Future<void> runIsolate(BuildContext context) async {
    await Future.delayed(Duration(seconds: 1));
    print("In Isolate Method Start Api");
    // Create a ReceivePort to get data from the isolate
    ReceivePort receivePort = ReceivePort();

    // Spawn the isolate
    await Isolate.spawn(updateOneService(context), receivePort.sendPort);

    // Listen for the data from the isolate
    receivePort.listen((data) {
      print('The result is $data');
      receivePort.close();
    });
  }

  updateOneService(context) async {
    // Progress.show(context);
    SharedPreferences prefs = await SharedPreferences.getInstance();
    // Common.speak("servcies_updating");
    // ServicesProgress.show(context);
    BlocProvider.of<HomeCubit>(context).getPartialServices(
        context, prefs.getInt(Common.LastServiceID).toString(), true);
  }


  // new logic for check direct pay
  String getUtilityType(int exceptionCase) {
    if (exceptionCase == 2) return "Water";
    if (exceptionCase == 3 || exceptionCase == 4 || exceptionCase == 5) {
      return "Gas";
    }
    return "Electricity";
  }
  void navigateToCardService({
    required BuildContext context,
    required Widget page,
  }) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => page),
    );
  }


// getContacts() async {
//   // try {
//   //   emit(LoadState());
//   //   if (await FlutterContacts.requestPermission()) {
//   //     List<Contact> contacts = await FlutterContacts.getContacts(
//   //         withProperties: true, withPhoto: true);
//   //     print(contacts);
//   //     emit(ContactsSuccessState(contacts));
//   //   } else {
//   //     emit(ErrorState("Take permission"));
//   //   }
//   // } catch (ex) {
//   //   emit(ErrorState(ex.toString()));
//   // }
// }
}
