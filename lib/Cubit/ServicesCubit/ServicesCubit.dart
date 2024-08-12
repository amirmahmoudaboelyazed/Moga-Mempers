import 'dart:convert';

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
import 'package:mogapayment/Model/Body/ReportsBody/PrintBody.dart';
import 'package:mogapayment/Model/Body/ServicesBody/EnquiryBody.dart';
import 'package:mogapayment/Model/Body/ServicesBody/PaymentBody.dart';
import 'package:mogapayment/Model/Response/ServicesResponse/EnquiryResponse.dart';
import 'package:mogapayment/Model/Response/ServicesResponse/PaymentResponse.dart';
import 'package:mogapayment/Repositry/ServicesRepositry.dart';
import 'package:mogapayment/Ui/Screens/Authoriation/Login.dart';
import 'package:mogapayment/Ui/Screens/Services/PaymentDetails.dart';
import 'package:mogapayment/Ui/Screens/Services/ServicesEnquiry.dart';
import 'package:mogapayment/Ui/Screens/Services/ServicesPayment.dart';
import 'package:mogapayment/Ui/Utils/Progress.dart';
import 'package:mogapayment/Ui/Utils/ServicesProgress.dart';
import 'package:mogapayment/Ui/Utils/UtilsFunctions.dart';
import 'package:mogapayment/Utils/Common.dart';
import 'package:mogapayment/Utils/Language/translation_strings.dart';

import '../../Datebase/TransactionsDio.dart';
import '../../Ui/Screens/Home/MainHome.dart';
import '../../Ui/Screens/Services/ElectricityEnquiry.dart';

part 'ServicesState.dart';

class ServicesCubit extends Cubit<ServicesState> {
  ServicesCubit() : super(InitialServicesState());

  static ServicesCubit get(context) => BlocProvider.of(context);

  getLocalProviders(String serviceID, BuildContext context) async {
    try {
      var response = await DataBaseRepositry.getProviders(serviceID);
      emit(ProvidersSuccessState(response));
    } catch (ex) {
      emit(ErrorState(ex.toString()));
    }
  }

  getLocalServices(String providerID, BuildContext context) async {
    try {
      var response = await DataBaseRepositry.getServices(providerID);
      emit(ServicesSuccessState(response));
    } catch (ex) {
      emit(ErrorState(ex.toString()));
    }
  }

  getLocalParameters(String serviceID, BuildContext context) async {
    try {
      var response = await DataBaseRepositry.getParameters(serviceID);
      emit(ParameterSuccessState(response));
    } catch (ex) {
      emit(ErrorState(ex.toString()));
    }
  }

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
        EnquiryResponse enquiryResponse =
            EnquiryResponse.fromJson(json.decode(response.body));
        if (enquiryResponse.code == 200) {
          print("enquiryBody: ${enquiryBody.toString()}");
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
                      enquiryBody.khalesElectricityCard,
                      enquiryBody.CardCount,
                      cardType,
                      enquiryBody.serviceVersion)));
        } else if (enquiryResponse.code == 888) {
          UtilsFunctions.createToast("جاري تحديث بيانات الخدمة");
          // ServicesProgress.show(context);
          Future.delayed(Duration(milliseconds: 1200), () {
            Common.speak("service_is_being_updated");
          });

          ServicesProgress.show(context);
          BlocProvider.of<HomeCubit>(context).getPartialServices(context,serviceID);
          // Navigator.pushAndRemoveUntil<dynamic>(
          //   context,
          //   MaterialPageRoute<dynamic>(
          //     builder: (BuildContext context) => MainHome(true, serviceID),
          //   ),
          //   (route) => false,
          // );
        } else {
          if (enquiryResponse.message!.contains("رقم العميل غير صحيح") ||
              enquiryResponse.message!
                  .contains("Bill account is not available")) {
            UtilsFunctions.createToast("الرقم غير صحيح");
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
      } else {
        UtilsFunctions.createToast(
            Translations.of(context)!.errorPleaseTryAgain);
      }
    } catch (e) {
      UtilsFunctions.createToast(e.toString());
      Progress.dismiss();
    }
  }

  payServices(BuildContext context, String version, PaymentBody paymentBody,
      String serviceID, String serviceName, String cardType) async {
    DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
    AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
    String type = androidInfo.brand;
    if (paymentBody.khalesElectricityCard.billingAcct.isNotEmpty) {
      insertIntoTransactionsDB(paymentBody.paymentBillInfo, "Pending");
      Progress.show(context);
      // UtilsFunctions.createToast("${paymentBody.paymentBillInfo} : Pending");
      http.Response response = await payServicesApi(version, paymentBody);
      print("Enter Pay Response${response.body.toString()}");
      int statusCode = response.statusCode;
      // Progress.dismiss();
      PaymentResponse paymentResponse =
          PaymentResponse.fromJson(json.decode(response.body));
      print(paymentResponse.message);
      if (statusCode == 200) {
        print("Enter Pay Response **** statusCode == 200");

        if (paymentResponse.code == 200) {
          print("Enter Pay Response **** paymentResponse.code == 200");

          insertIntoTransactionsDB(paymentBody.paymentBillInfo, "PaySuccess");
          // UtilsFunctions.createToast("${paymentBody.paymentBillInfo } : PaySuccess");
          print(
              "Enter Pay Response **** ${paymentBody.paymentBillInfo} : PaySuccess");

          if (paymentResponse.data!.khalesCardData == null ||
              paymentResponse.data!.khalesCardData!.isEmpty) {
            // UtilsFunctions.createToast("لا يوجد شحنة");
            print("Enter Pay Response **** لا يوجد شحنة");

            reversalCardEelectricity(context, paymentBody.paymentBillInfo);
          } else {
            print("Enter khalesCardData length" +
                "${paymentResponse.data!.khalesCardData!.length}");
            print("Enter khalesCardData[0]" +
                "${paymentResponse.data!.khalesCardData![0]}");
            await Common.platform.invokeMethod('write${cardType}' + type, [
              paymentResponse.data!.khalesCardData![0],
              paymentBody.khalesElectricityCard.billingAcct,
              paymentBody.khalesElectricityCard.cardData
            ]).then((value) {
              print("Enter writeElectricity Response **** statusCode" +
                  "${value["statusCode"]}");

              switch (value["statusCode"]) {
                case 100:
                  insertIntoTransactionsDB(
                      paymentBody.paymentBillInfo, "WriteSuccess");
                  // UtilsFunctions.createToast("WriteSuccess");
                  // UtilsFunctions.createToast("تمت العملية بنجاح");
                  Progress.dismiss();
                  print(
                      "Enter writeElectricity Response **** ${paymentBody.paymentBillInfo} : WriteSuccess");
                  Common.speak("payment_success");
                  // AudioPlayer().play(AssetSource('images/successPay.mp3'));

                  Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                          builder: (context) => PaymentDetails(
                              serviceID,
                              serviceName,
                              paymentBody.khalesElectricityCard.billingAcct,
                              paymentResponse.data!)));
                  break;

                default:
                  //call cancel method
                  insertIntoTransactionsDB(
                      paymentBody.paymentBillInfo, "WriteFailed");
                  Progress.dismiss();
                  // UtilsFunctions.createToast(
                  //     "${paymentBody.paymentBillInfo} : WriteFailed");
                  print(
                      "Enter writeElectricity Response **** ${paymentBody.paymentBillInfo} : WriteFailed");

                  UtilsFunctions.createToast(
                      "حدث خطأ اثناء كتابة الشحنة ,  جاري الغاء الشحنة");
                  reversalCardEelectricity(
                      context, paymentBody.paymentBillInfo);

                  break;
              }
            }); /*.catchError((onError) {
              Progress.dismiss();
              print(onError);
            });*/
          }
        } else {
          Progress.dismiss();
          print(
              "Enter Pay Response failed 1**** ${paymentBody.paymentBillInfo} : PayFailed");
          print("Enter Pay Response failed 1**** paymentResponse.message!");
          // Progress.dismiss();
          UtilsFunctions.createToast(paymentResponse.message!);
          if (paymentResponse.message == "رصيد غير كافى") {
            Common.speak("not_enough_balance");
          }
          insertIntoTransactionsDB(paymentBody.paymentBillInfo, "PayFailed");
          // UtilsFunctions.createToast(
          //     "${paymentBody.paymentBillInfo} : PayFailed");
        }
      }
      else if (statusCode == 401) {
        Progress.dismiss();
        print("Enter Pay Response **** statusCode == 401");

        // Progress.dismiss();
        // Progress.dismiss();
        insertIntoTransactionsDB(paymentBody.paymentBillInfo, "PayFailed");
        print(
            "Enter Pay Response failed 2 **** ${paymentBody.paymentBillInfo} : PayFailed");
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
      }
      else {
        Progress.dismiss();
        // insertIntoTransactionsDB(paymentBody.paymentBillInfo, "PayFailed");
        // UtilsFunctions.createToast(
        //     "${paymentBody.paymentBillInfo} : PayFailed");
        // UtilsFunctions.createToast(paymentResponse.message!);
        print(
            "Enter Pay Response failed 3 **** ${paymentBody.paymentBillInfo} : PayFailed");

        // Progress.dismiss();
      }
    }
    else {
      try {
        Progress.show(context);
        // PrintBody body = PrintBody(transactionNumber: "G2M80wkYIZg27EwzLwkW+Q==");
        // BlocProvider.of<ReportsCubit>(context).PrintMogaResit(
        //   context,
        //   "V1",
        //   body,
        // );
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
          }
          else if(paymentResponse.code == 500){
            PrintBody body = PrintBody(transactionNumber: paymentBody.paymentBillInfo);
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
        }
        else if (statusCode == 401) {
          Common.logout();
          Navigator.pushAndRemoveUntil<dynamic>(
            context,
            MaterialPageRoute<dynamic>(
              builder: (BuildContext context) => Login(),
            ),
            (route) => false,
          );
        }
        else if (statusCode == 500) {
          PrintBody body =
          PrintBody(transactionNumber: paymentBody.paymentBillInfo);
          Progress.show(context);
          BlocProvider.of<ReportsCubit>(context).PrintMogaResit(
            context,
            "V1",
            body,
          );
        }
        else {
          var parsed = json.decode(response.body);
          UtilsFunctions.createToast(parsed["Message"]);
        }
      } catch (e) {
        print("payServicesE: " + e.toString());
        Progress.dismiss();
        UtilsFunctions.createToast(
            Translations.of(context)!.errorPleaseTryAgain);
      }
    }
  }

  reversalCardEelectricity(context, PaymentBillInfo) async {
    try {
      Common.speak("retrieved_process");
      http.Response response =
          await reversalCardEelectricityApi(PaymentBillInfo);
      int statusCode = response.statusCode;
      print(response.body);
      Progress.dismiss();
      if (statusCode == 200) {
        insertIntoTransactionsDB(PaymentBillInfo, "CancelSuccess");
        UtilsFunctions.createToast("${PaymentBillInfo} : CancelSuccess");
        deleteFromTransactionsDB(PaymentBillInfo);
        UtilsFunctions.createToast("تم الغاء الشحنة");
        Navigator.pushAndRemoveUntil<dynamic>(
          context,
          MaterialPageRoute<dynamic>(
            builder: (BuildContext context) => MainHome(false, ""),
          ),
          (route) => false,
        );
      } else if (statusCode == 401) {
        insertIntoTransactionsDB(PaymentBillInfo, "CancelFailed");
        UtilsFunctions.createToast("${PaymentBillInfo} : CancelFailed");
        Common.logout();
        Navigator.pushAndRemoveUntil<dynamic>(
          context,
          MaterialPageRoute<dynamic>(
            builder: (BuildContext context) => Login(),
          ),
          (route) => false,
        );
      } else {
        insertIntoTransactionsDB(PaymentBillInfo, "CancelFailed");
        UtilsFunctions.createToast("CancelFailed");
        UtilsFunctions.createToast(statusCode.toString());
        Navigator.pushAndRemoveUntil<dynamic>(
          context,
          MaterialPageRoute<dynamic>(
            builder: (BuildContext context) => MainHome(false, ""),
          ),
          (route) => false,
        );
      }
    } catch (e) {
      insertIntoTransactionsDB(PaymentBillInfo, "CancelFailed");
      UtilsFunctions.createToast("CancelFailed");
      print("e" + e.toString());
      reversalCardEelectricity(context, PaymentBillInfo);
      // UtilsFunctions.createToast(Translations.of(context)!.errorPleaseTryAgain);
    }
  }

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
  ) async {
    try {
      print("paymentType : ${paymentType}");
      print("exceptionCase : ${exceptionCase}");

      var response = await DataBaseRepositry.getParameters(serviceID);
      if (response.isNotEmpty) {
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
                    serviceVersion)));
      } else {
        if (paymentType == 5) {
          if (exceptionCase == 2) {
//CardWater
            Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => ElectricityEnquiry(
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
          else if (exceptionCase == 3 || exceptionCase == 4) {
            Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => ElectricityEnquiry(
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
          } else {
            Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => ElectricityEnquiry(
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
                      serviceVersion)));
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
      }
    } catch (ex) {
      Progress.dismiss();
      UtilsFunctions.createToast(Translations.of(context)!.errorPleaseTryAgain);
    }
  }

  isFavouriteService(String serviceID, BuildContext context) async {
    try {
      print("Service id" + serviceID);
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
