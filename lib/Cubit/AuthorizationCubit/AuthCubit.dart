import 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'dart:isolate';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;
import 'package:mogapayment/Model/Body/AuthorizationBody/LoginBody.dart';
import 'package:mogapayment/Model/Response/AuthorizationResponse/AddressResponse.dart'
    as c3;
import 'package:mogapayment/Model/Response/AuthorizationResponse/LoginResponse.dart'
    as c1;
import 'package:mogapayment/Model/Response/HomeResponse/AccountInfoResponse.dart'
    as c4;
import 'package:mogapayment/Model/Response/ServicesResponse/ServicesListResponse.dart'
    as c2;

import 'package:mogapayment/Model/Response/HomeResponse/BalanceResponse.dart'
as c5;
import 'package:mogapayment/Repositry/AuthorizationRepositry.dart';
import 'package:mogapayment/Repositry/ServicesRepositry.dart';
import 'package:mogapayment/Ui/Screens/Authoriation/DownloadServices.dart';
import 'package:mogapayment/Ui/Screens/Authoriation/Login.dart';
import 'package:mogapayment/Ui/Utils/Progress.dart';
import 'package:mogapayment/Ui/Utils/UtilsFunctions.dart';
import 'package:mogapayment/Utils/Colors/GeneralColor.dart';
import 'package:mogapayment/Utils/Common.dart';
import 'package:mogapayment/Utils/Language/translation_strings.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../Datebase/DatebaseRepositry2.dart';
import '../../Model/Body/AuthorizationBody/CreateNewAccountBody.dart';
import '../../Model/Response/AuthorizationResponse/AddressResponse.dart';
import '../../Model/Response/AuthorizationResponse/AttachmentsResponse.dart';
import '../../Model/Response/AuthorizationResponse/CreateNewAccountResponse.dart';
import '../../Repositry/HomeRepositry.dart';
import '../../Ui/Screens/Authoriation/ConfimCode.dart';
import '../../Ui/Screens/Home/MainHome.dart';

part 'AuthState.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(InitialAuthState());

  static AuthCubit get(context) => BlocProvider.of(context);

  login(LoginBody loginBody, BuildContext context) async {
    SharedPreferences _prefs = await SharedPreferences.getInstance();

    try {
      var response = await loginApi(loginBody);
      if (response.code == 200) {
        Progress.dismiss();
        _prefs.setString(Common.OldMessage, loginBody.OldSmsCode!);
        saveUserPassword(
            loginBody.rememberMe, loginBody.userName, loginBody.password);
        checkDatebase(context, response.data!);
      } else if (response.code == 555) {
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => ConfirmCode(
                      name: loginBody.userName!,
                      password: loginBody.password!,
                      deviceID: loginBody.AppId!,
                    )));
      } else if (response.code == 666) {
        Progress.dismiss();
        UtilsFunctions.createToast(response.message!);
        DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
        AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
        String type = androidInfo.brand;
        if(!type.contains("Verifone") && !type.contains("MobiWire")&& !type.contains("SUNMI")&& !type.contains("PAX")){
          type="Mobile";
        }
        if(!type.contains("SUNMI")){
          // final networkHelper = NetworkHelper();
          // if (await networkHelper.isWifiConnected()) {
            await Common.platform.invokeMethod('update' + type, []);
          // } else {
          //   UtilsFunctions.createToast(
          //     "يجب تشغيل الواي فاي لتحديث التطبيق",
          //   );
          // }

        }else{
          UtilsFunctions.createToast("يجب تحديث التطبيق من الاستور");
        }
      } else {
        Progress.dismiss();
        UtilsFunctions.createToast(response.message!);
        if (response.message!.contains("اسم مستخدم او كلمه مرور خطأ")) {
          Common.speak("account_data_invalid");
        } else if (response.message!
            .contains("ليس لديك صلاحيات للدخول من هنا")) {
          Common.speak("no_access");
          // }else if (response.message!.contains("حدث خطأ حاول مرة اخري")) {
          //   Common.speak("internet_connection_not_avail");
        } else if (response.message!.contains("جهاز غير مسجل")) {
          Common.speak("device_not_registered");
        }
      }
    } catch (e) {
      log(e.toString());
      Progress.dismiss();
      // UtilsFunctions.createToast(Translations.of(context)!.userNotFound);
      UtilsFunctions.createToast(Translations.of(context)!.errorPleaseTryAgain);
      Common.speak("internet_connection_not_avail");
    }
  }

  // getAccountInfo(BuildContext context) async {
  //   try {
  //     http.Response response = await getAccountInfoApi();
  //     int statusCode = response.statusCode;
  //     c4.AccountInfoResponse accountInfoResponse =
  //         c4.AccountInfoResponse.fromJson(json.decode(response.body));
  //     if (statusCode == 200) {
  //       SharedPreferences prefs = await SharedPreferences.getInstance();
  //       var ImageDownloaded = prefs.getString(Common.ImageDownloaded) ?? "";
  //       prefs.setString(
  //           Common.UserCode, accountInfoResponse.data!.userCode.toString());
  //       print(accountInfoResponse.data!.userCode.toString());
  //       Progress.dismiss();
  //       Common.speak("welcome");
  //       // ServicesProgress.dismiss();
  //       // Common.speak("update_done");
  //       // Navigator.pushAndRemoveUntil<dynamic>(
  //       //   context,
  //       //   MaterialPageRoute<dynamic>(
  //       //     builder: (BuildContext context) => MainHome(),
  //       //   ),
  //       //       (route) => false,
  //       // );
  //
  //
  //
  //       // ImageDownloaded == "ImageDownloaded"
  //       //     ?
  //
  //       Navigator.pushAndRemoveUntil<dynamic>(
  //         context,
  //         MaterialPageRoute<dynamic>(
  //           builder: (BuildContext context) => MainHome(),
  //         ),
  //             (route) => false, //if you want to disable back feature set to false
  //       );
  //
  //
  //       //     : Navigator.pushAndRemoveUntil<dynamic>(
  //       //   context,
  //       //   MaterialPageRoute<dynamic>(
  //       //     builder: (BuildContext context) => DownloadPhotos(),
  //       //   ),
  //       //       (route) => false, //if you want to disable back feature set to false
  //       // );
  //
  //
  //       // Navigator.pushAndRemoveUntil<dynamic>(
  //       //   context,
  //       //   MaterialPageRoute<dynamic>(
  //       //     builder: (BuildContext context) => MainHome(),
  //       //   ),
  //       //   (route) => false,
  //       // );
  //     } else if (statusCode == 666) {
  //       Progress.dismiss();
  //       UtilsFunctions.createToast("يجب تحديث التطبيق");
  //       DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
  //       AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
  //       String type = androidInfo.brand;
  //       if(!type.contains("Verifone") && !type.contains("MobiWire")&& !type.contains("SUNMI")){
  //         type="Mobile";
  //       }
  //       print(type);
  //       if(!type.contains("SUNMI")){
  //         await Common.platform.invokeMethod('update' + type, []);
  //       }else{
  //         UtilsFunctions.createToast("يجب تحديث التطبيق من الاستور");
  //       }
  //     } else if (statusCode == 401) {
  //       Common.logout();
  //       Navigator.pushAndRemoveUntil<dynamic>(
  //         context,
  //         MaterialPageRoute<dynamic>(
  //           builder: (BuildContext context) => Login(),
  //         ),
  //         (route) => false,
  //       );
  //     } else {
  //       Progress.dismiss();
  //       UtilsFunctions.createToast(accountInfoResponse.message!);
  //     }
  //   } catch (ex) {
  //     Progress.dismiss();
  //     // UtilsFunctions.createToast(Translations.of(context)!.userNotFound);
  //     UtilsFunctions.createToast(Translations.of(context)!.errorPleaseTryAgain);
  //   }
  // }

  resendCode(LoginBody loginBody, BuildContext context) async {
    try {
      var response = await resendCodeApi(loginBody);
      print("hereee" + response.message!);
      Progress.dismiss();
      if (response.code == 200) {
        UtilsFunctions.createToast(response.message!);
      } else if (response.code == 401) {
        UtilsFunctions.createToast(response.message!);
      } else {
        UtilsFunctions.createToast(response.message!);
      }
    } catch (e) {
      Progress.dismiss();
      // UtilsFunctions.createToast(Translations.of(context)!.userNotFound);
      UtilsFunctions.createToast(Translations.of(context)!.errorPleaseTryAgain);
    }
  }

  saveUserPassword(isSave, name, password) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setBool(Common.isSave, isSave!);
    if (isSave == true) {
      prefs.setString(Common.LoginName, name!);
      prefs.setString(Common.Password, password!);
    } else {
      prefs.setString(Common.LoginName, "");
      prefs.setString(Common.Password, "");
    }
  }

  getServices(BuildContext context, c1.Data loginData) async {
    try {
      var response = await getServicesListApi();
      print('response.code:: ${response.code}');
      print('response.data:: ${response.data}');
      if (response.code == 200) {
        updateServices(context, loginData, response.data!);
      } else if (response.code == 401) {
        Progress.dismiss();
        UtilsFunctions.createToast(Translations.of(context)!.userNotFound);
      } else {
        Progress.dismiss();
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
      UtilsFunctions.createToast(e.toString());

      Progress.dismiss();
      UtilsFunctions.createToast(Translations.of(context)!.errorPleaseTryAgain);
    }
  }

  checkDatebase(BuildContext context, c1.Data loginData) async {
    var response = await DataBaseRepositry2.getCategories();
    print('checkDatebase:: $response');

    if (response.isEmpty) {

      // updateApp(context, loginData);
      Navigator.pushAndRemoveUntil<dynamic>(
        context,
        MaterialPageRoute<dynamic>(
          builder: (BuildContext context) => DownloadServices(loginData: loginData,),
        ),
            (route) => false,
      );



    } else {
      saveUserData(context, loginData);
    }
  }

  updateApp(BuildContext context, c1.Data loginData) async {
    bool isDeleted = await removeAllData(context);
    if (isDeleted) {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      prefs.setString(Common.AccessToken, loginData.accessToken!);
      getServices(context, loginData);
    } else {
      errorMessage(context);
    }
  }
//   Future<void> runIsolate(List<Providers> providers) async {
//     if (providers.isEmpty) {
//       //debugPrint("⚠️ No providers to process");
//       return;
//     }
//
//     final receivePort = ReceivePort();
//     final errorPort = ReceivePort(); // Additional port for error handling
//
//     try {
//       // Convert to JSON safely
//       final providersJson = providers.map((p) => p.toJson()).toList();
//
//       // Spawn isolate with proper error handling
//       await Isolate.spawn(
//         _storeIconsIsolate,
//         _IsolateData(
//           sendPort: receivePort.sendPort,
//           errorPort: errorPort.sendPort,
//           providersJson: providersJson,
//         ),
//         onError: errorPort.sendPort, // Handle isolate errors
//         onExit: receivePort.sendPort, // Handle isolate exit
//       );
//
//       // Listen to messages
//       receivePort.listen((message) {
//         if (message == 'done') {
//           //debugPrint("✅ تم الانتهاء من حفظ الصور بنجاح");
//           receivePort.close();
//           errorPort.close();
//         }
//       });
//
//       // Handle errors from isolate
//       errorPort.listen((error) {
//         //debugPrint("❌ خطأ في العزلة: $error");
//         receivePort.close();
//         errorPort.close();
//         // You might want to add error handling logic here
//       });
//
//       // Add timeout for safety
//       await receivePort.first.timeout(const Duration(seconds: 30), onTimeout: () {
//         receivePort.close();
//         errorPort.close();
//         throw TimeoutException("Isolate operation timed out after 30 seconds");
//       });
//     } catch (e) {
//       receivePort.close();
//       errorPort.close();
//       //debugPrint("❌ فشل تشغيل العزلة: $e");
//       rethrow;
//     }
//   }
//
//
// // The isolate function
//   void _storeIconsIsolate(_IsolateData data) async {
//   try {
//   // Convert JSON back to models
//   final providers = data.providersJson
//       .map((json) => Providers.fromJson(json))
//       .toList();
//
//   // Process data
//   await DataBaseRepositry.updateProviderIcon(providers);
//
//   // Send success message
//   data.sendPort.send("done");
//   } catch (e, stackTrace) {
//   // Send error details to main isolate
//   data.errorPort.send({
//   'error': e.toString(),
//   'stackTrace': stackTrace.toString(),
//   });
//   } finally {
//   // Ensure ports are closed
//   Isolate.exit(data.sendPort);
//   }
//   }

  // Future<void> runIsolate(List<Providers> providers) async {
  //   // showLoadingDialog(context); // ديالوج الانتظار
  //
  //   final receivePort = ReceivePort();
  //
  //   // حوّل List<Providers> إلى List<Map<String, dynamic>>
  //   final providersJson = providers.map((p) => p.toJson()).toList();
  //
  //   // شغّل isolate وابعث الـ JSON
  //   await Isolate.spawn(_storeIconsIsolate, [receivePort.sendPort, providersJson]);
  //
  //   receivePort.listen((message) {
  //     if (message == 'done') {
  //       // Navigator.pop(context); // اغلق الديالوج
  //       print("✅ تم الانتهاء من حفظ الصور");
  //       receivePort.close();
  //     }
  //   });
  // }
  //
  // void _storeIconsIsolate(List<dynamic> args) async {
  //   final SendPort sendPort = args[0];
  //   final List<Map<String, dynamic>> providersJson = List<Map<String, dynamic>>.from(args[1]);
  //
  //   // حوّل الـ json لموديلات
  //   List<Providers> providers = providersJson.map((json) => Providers.fromJson(json)).toList();
  //
  //   await DataBaseRepositry.updateProviderIcon(providers);
  //
  //   sendPort.send("done");
  // }



  // Future<void> runIsolate(c2.Data serviceData) async {
  //   // showLoadingDialog(context); // عرض الديالوج
  //   await Future.delayed(Duration(seconds: 1));
  //   print("In Isolate Method Start Api");
  //   // Create a ReceivePort to get data from the isolate
  //   ReceivePort receivePort = ReceivePort();
  //
  //   // Spawn the isolate
  //     await Isolate.spawn(storeIcons(serviceData), receivePort.sendPort);
  //   // Navigator.pop(context); // إغلاق الديالوج
  //
  //   // Listen for the data from the isolate
  //   receivePort.listen((data) {
  //     print('The result is $data');
  //     receivePort.close();
  //   });
  // }

  // storeIcons(c2.Data data) async {
  //   await DataBaseRepositry.updateServiceAndProviderData(
  //       data.item!.providers!);
  // }

  Future<bool> removeAllData(BuildContext context) async {
    try {
      return  await DataBaseRepositry2.clearAllDatabase();
    } catch (e) {
      errorMessage(context);
      return false;
    }
  }

  // updateServices(
  //     BuildContext context, c1.Data loginData, c2.Data servicesData) async {
  //   try {
  //     await DataBaseRepositry.storeData(servicesData, context);
  //     SharedPreferences prefs = await SharedPreferences.getInstance();
  //     prefs.setString(Common.Version, servicesData.version!.api!);
  //     prefs.setInt(Common.LastServiceID, servicesData.lastServiceID!);
  //     prefs.setInt(Common.ServiceListVersion, servicesData.serviceListVersion!);
  //     print("servicesData.lastServiceID!: ${servicesData.lastServiceID!}");
  //     runIsolate(servicesData);
  //     saveUserData(context, loginData);
  //   } catch (e) {
  //     print("updateServicesException : " + e.toString());
  //     errorMessage(context);
  //   }
  // }
  updateServices(BuildContext context,c1.Data loginData, c2.Data servicesData) async {
    try {
      await DataBaseRepositry2.storeData(servicesData, context);
      SharedPreferences prefs = await SharedPreferences.getInstance();
      prefs.setString(Common.Version, servicesData.version?.api ?? "");
      prefs.setBool(Common.isNewServices, false);
      saveUserData(context, loginData);
      if(servicesData.lastServiceID !=null){
        prefs.setInt(Common.LastServiceID, servicesData.lastServiceID!);
      }
      if (servicesData.serviceListVersion != null) {
        prefs.setInt(Common.ServiceListVersion, servicesData.serviceListVersion! );
      }


    } catch (e) {
      errorMessage(context);
    }
  }
  errorMessage(BuildContext context) {
    Progress.dismiss();
    UtilsFunctions.createToast(Translations.of(context)!.errUpdate);
  }

  saveUserData(BuildContext context, c1.Data data) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setString(Common.AccessToken, data.accessToken!);
    prefs.setString(Common.RefreshToken, data.refreshToken!);
    prefs.setBool(Common.isLogin, true);


    var ImageDownloaded = prefs.getString(Common.ImageDownloaded) ?? "";
    prefs.setString(
        Common.UserCode, data.UserCode.toString());
    print(data.UserCode.toString());


    try {
      final response = await getBalanceApi();
      final statusCode = response.statusCode;
      if (statusCode == 200) {
        final localMap = Map<String, dynamic>.from(response.data);
        final balanceResponse = c5.BalanceResponse.fromJson(localMap);

        // Common.IsGomlaCashMerchant =
        //     balanceResponse.data!.IsGomlaCashMerchant ?? false;

        SharedPreferences prefs = await SharedPreferences.getInstance();
        prefs.setBool("IsGomlaCashMerchant", balanceResponse.data!.IsGomlaCashMerchant ?? false);


        Common.speak("welcome");



        // ImageDownloaded == "ImageDownloaded"
        //     ?
        Navigator.pushAndRemoveUntil<dynamic>(
          context,
          MaterialPageRoute<dynamic>(
            builder: (BuildContext context) => MainHome(),
          ),
              (route) => false,
        );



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

      }
    } catch (ex) {

    }















    // Progress.dismiss();

    //     : Navigator.pushAndRemoveUntil<dynamic>(
    //   context,
    //   MaterialPageRoute<dynamic>(
    //     builder: (BuildContext context) => DownloadPhotos(),
    //   ),
    //       (route) => false,
    // );

    // prefs.setBool(Common.isDataSaved, true);
    // getAccountInfo(context);
  }

  createNewAccount(BuildContext context, CreateNewAccountBody body) async {
    try {
      http.Response response = await createNewAccountApi(body);
      int statusCode = response.statusCode;
      Progress.dismiss();
      if (statusCode == 200) {
        CreateNewAccountResponse res =
            CreateNewAccountResponse.fromJson(json.decode(response.body));
        if (res.code == 200) {
          UtilsFunctions.createToast(res.message!);
          Navigator.push(
              context, MaterialPageRoute(builder: (context) => Login()));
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

  getAddress(BuildContext context) async {
    try {
      emit(AddressLoadState());
      AddressResponse response = await getAddressApi();
      int statusCode = response.code!;
      if (statusCode == 200) {
        emit(AddressSuccessState(response.data!));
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
        emit(AddressErrorState(Translations.of(context)!.errorPleaseTryAgain));
      }
    } catch (ex) {
      emit(AddressErrorState(ex.toString()));
    }
  }

  addAttachments(List<String> listImages,
      CreateNewAccountBody createNewAccountBody, BuildContext context) async {
    try {
      var response = await addAttachmentsApi(listImages);
      String body = await response.stream.bytesToString();
      print("res" + body.toString());

      AttachmentsResponse attachmentsResponse =
          AttachmentsResponse.fromJson(json.decode(body));
      if (attachmentsResponse.code == 200) {
        createNewAccountBody.attachmentsIds = attachmentsResponse.data!;
        createNewAccount(context, createNewAccountBody);
        print("success");
      } else {
        Progress.dismiss();
        UtilsFunctions.createToast(attachmentsResponse.message!);
      }
    } catch (e) {
      Progress.dismiss();
      UtilsFunctions.createToast(Translations.of(context)!.errorPleaseTryAgain);
    }
  }

  void showLoadingDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) =>  AlertDialog(
        content: Row(
          children: [
            CircularProgressIndicator(color: GeneralColor.appColor),
            SizedBox(width: 20),
            Expanded(child: Text("برجاء الانتظار جاري تحميل الخدمات...")),
          ],
        ),
      ),
    );
  }
}
class _IsolateData {
  final SendPort sendPort;
  final SendPort errorPort;
  final List<Map<String, dynamic>> providersJson;

  _IsolateData({
    required this.sendPort,
    required this.errorPort,
    required this.providersJson,
  });
}
