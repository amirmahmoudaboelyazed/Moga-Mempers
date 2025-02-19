// import 'package:device_info/device_info.dart';
// import 'package:flutter/material.dart';
// import 'package:mogapayment/Model/Body/ServicesBody/PaymentBody.dart';
//
// import '../../../Ui/Utils/Progress.dart';
// import '../../../Utils/Common.dart';
//
// payServices(
//     BuildContext context,
//     String version,
//     PaymentBody paymentBody,
//     String serviceID,
//     String serviceName,
//     String cardType,
//     providerID,
//     providerName,
//     ) async {
//   if (paymentBody.cardData!.escfbtList.isNotEmpty) {
//     DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
//     AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
//     String type = androidInfo.brand;
//     var billingAcct = "";
//     await Common.platform
//         .invokeMethod('retry${cardType}' + type)
//         .then((value) async {
//       Progress.dismiss();
//       print(value["statusCode"]);
//       switch (value["statusCode"]) {
//         case 200:
//           billingAcct = value["billingAcct"];
//           if (paymentBody.cardData!.billingAcct != billingAcct) {
//             animatedShowCountDialog(
//                 context, "بيانات الكارت مختلفة \n تم ادخال كارت أخر 😡");
//           }
//           else {
//             Progress.show(context);
//             insertIntoTransactionsDB(paymentBody.paymentBillInfo, "Pending");
//             // UtilsFunctions.createToast("${paymentBody.paymentBillInfo} : Pending");
//
//             await payServicesApi(version, paymentBody).then((response) async {
//               print("Enter Pay Response${response.body.toString()}");
//               int statusCode = response.statusCode;
//               // Progress.dismiss();
//               PaymentResponse paymentResponse =
//               PaymentResponse.fromJson(json.decode(response.body));
//               print(paymentResponse.message);
//               if (statusCode == 200) {
//                 print("Enter Pay Response **** statusCode == 200");
//
//                 if (paymentResponse.code == 200) {
//                   print(
//                       "Enter Pay Response **** paymentResponse.code == 200");
//
//                   insertIntoTransactionsDB(
//                       paymentBody.paymentBillInfo, "PaySuccess");
//                   // UtilsFunctions.createToast("${paymentBody.paymentBillInfo } : PaySuccess");
//                   print(
//                       "Enter Pay Response **** ${paymentBody.paymentBillInfo} : PaySuccess");
//
//                   await Common.platform.invokeMethod('write${cardType}', [
//                     paymentResponse.data!.CardData ?? "",
//                     paymentResponse.data!.CardMetadata ?? ""
//                   ]).then((value) {
//                     print("Enter writeElectricity Response **** statusCode" +
//                         "${value["statusCode"]}");
//
//                     switch (value["statusCode"]) {
//                       case 100:
//                         insertIntoTransactionsDB(
//                             paymentBody.paymentBillInfo, "WriteSuccess");
//                         Progress.dismiss();
//                         print(
//                             "Enter writeElectricity Response **** ${paymentBody.paymentBillInfo} : WriteSuccess");
//                         Navigator.pushReplacement(
//                             context,
//                             MaterialPageRoute(
//                                 builder: (context) => PaymentDetails(
//                                     serviceID,
//                                     serviceName,
//                                     paymentResponse.data!,
//                                     paymentBody.cardData!.billingAcct)));
//                         break;
//
//                       default:
//                       //call cancel method
//                         insertIntoTransactionsDB(
//                             paymentBody.paymentBillInfo, "WriteFailed");
//                         // UtilsFunctions.createToast(
//                         //     "${paymentBody.paymentBillInfo} : WriteFailed");
//                         print(
//                             "Enter writeElectricity Response **** ${paymentBody.paymentBillInfo} : WriteFailed");
//
//                         // UtilsFunctions.createToast(
//                         //     "حدث خطأ اثناء كتابة الشحنة ,  جاري الغاء الشحنة");
//                         reversalCardEelectricity(
//                             context, paymentBody.paymentBillInfo);
//
//                         break;
//                     }
//                   });
//
//                 }else if (paymentResponse.code == 888) {
//                   getUpdateService(
//                     context,
//                     serviceID,
//                     providerID,
//                     providerName,
//                   );
//                 } else if (statusCode == 401) {
//                   print("Enter Pay Response **** statusCode == 401");
//
//                   Progress.dismiss();
//                   // Progress.dismiss();
//                   insertIntoTransactionsDB(
//                       paymentBody.paymentBillInfo, "PayFailed");
//                   print(
//                       "Enter Pay Response failed 2 **** ${paymentBody.paymentBillInfo} : PayFailed");
//                   // UtilsFunctions.createToast(
//                   //     "${paymentBody.paymentBillInfo} : PayFailed");
//                   Common.logout();
//                   Navigator.pushAndRemoveUntil<dynamic>(
//                     context,
//                     MaterialPageRoute<dynamic>(
//                       builder: (BuildContext context) => Login(),
//                     ),
//                         (route) => false,
//                   );
//                 }else if (paymentResponse.message == "رصيد غير كافى") {
//
//                   Progress.dismiss();
//                   insertIntoTransactionsDB(
//                       paymentBody.paymentBillInfo, "PayFailed");
//                   print(
//                       "Enter Pay Response failed 2 **** ${paymentBody.paymentBillInfo} : PayFailed");
//                   UtilsFunctions.createToast(paymentResponse.message!);
//
//
//                 } else {
//                   reversalCardEelectricity(context, paymentBody.paymentBillInfo);
//                   // insertIntoTransactionsDB(paymentBody.paymentBillInfo, "PayFailed");
//                   // UtilsFunctions.createToast(
//                   //     "${paymentBody.paymentBillInfo} : PayFailed");
//                   UtilsFunctions.createToast(paymentResponse.message!);
//                   print(
//                       "Enter Pay Response failed 3 **** ${paymentBody.paymentBillInfo} : PayFailed");
//
//                   Progress.dismiss();
//                 }
//               }
//             }).catchError((onError) {
//               Progress.dismiss();
//               print(
//                   "Enter Pay Response failed 1**** ${paymentBody.paymentBillInfo} : PayFailed");
//               print(
//                   "Enter Pay Response failed 1**** paymentResponse.message!");
//               // Progress.dismiss();
//               // UtilsFunctions.createToast(paymentResponse.message!);
//
//               UtilsFunctions.createToast(
//                   "لا يوجد اتصال بالانترنت برجاء المحاولة مره اخري");
//             });
//           }
//           break;
//         default:
//           animatedShowCountDialog(
//             // context, "الكارت غير موجود 😡");
//               context,
//               value["message"] + "😡");
//           // UtilsFunctions.createToast(value["message"]);
//
//           break;
//       }
//     });
//     // if (paymentBody.cardData!.clientIdentifier != billingAcct) {
//     // } else {
//     //   //  animatedShowCountDialog(context, "بيانات الكارت صحيحه");
//     // }
//   }
//   else {
//     try {
//       http.Response response = await payServicesApi(version, paymentBody);
//       int statusCode = response.statusCode;
//       Progress.dismiss();
//       print("Enter");
//       setPhoneInKeepNumbers();
//       PaymentResponse paymentResponse =
//       PaymentResponse.fromJson(json.decode(response.body));
//       if (statusCode == 200) {
//         if (paymentResponse.code == 200) {
//           Navigator.pushReplacement(
//               context,
//               MaterialPageRoute(
//                   builder: (context) => PaymentDetails(
//                       serviceID, serviceName, paymentResponse.data!, "")));
//         } else if (paymentResponse.code == 888) {
//           getUpdateService(
//             context,
//             serviceID,
//             providerID,
//             providerName,
//           );
//         } else {
//           UtilsFunctions.createToast(paymentResponse.message!);
//         }
//       } else if (statusCode == 401) {
//         Common.logout();
//         Navigator.push(
//             context, MaterialPageRoute(builder: (context) => Login()));
//       } else {
//         UtilsFunctions.createToast(statusCode.toString());
//       }
//     } catch (e) {
//       print("e" + e.toString());
//       Progress.dismiss();
//       UtilsFunctions.createToast(
//           Translations.of(context)!.errorPleaseTryAgain);
//     }
//   }
// }