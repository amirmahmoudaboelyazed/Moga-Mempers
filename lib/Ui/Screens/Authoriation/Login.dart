import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mogapayment/Cubit/AuthorizationCubit/AuthCubit.dart';
import 'package:mogapayment/Model/Body/AuthorizationBody/LoginBody.dart';
import 'package:mogapayment/Model/Response/HomeResponse/AppInfoResponse.dart';
import 'package:mogapayment/Ui/Utils/Progress.dart';
import 'package:mogapayment/Ui/Utils/RoundedButton.dart';
import 'package:mogapayment/Ui/Utils/RoundedInputField.dart';
import 'package:mogapayment/Ui/Utils/RoundedPasswordField.dart';
import 'package:mogapayment/Ui/Utils/UtilsFunctions.dart';
import 'package:mogapayment/Utils/Colors/GeneralColor.dart';
import 'package:mogapayment/Utils/FontSizeFile.dart';
import 'package:mogapayment/Utils/Language/translation_strings.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:platform_device_id/platform_device_id.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:uuid/uuid.dart';

import '../../../Utils/Common.dart';
import '../../Utils/RoundInputFieldLogin.dart';
import '../SellersServices/Other/TechnicalSupport.dart';
import 'CreateNewAccount.dart';

class Login extends StatefulWidget {
  @override
  _Login createState() => _Login();
}

class _Login extends State<Login> {
  TextEditingController nameTextEditingController = TextEditingController();
  TextEditingController passTextEditingController = TextEditingController();
  bool isShow = false;
  late bool saveDate = false;
  late String loginName;
  late String loginPass;
  String deviceID = "";
  final Permission storagePermission = Permission.storage;
  final Permission mediaPermission = Permission.photos;

  setPermissions() async {
    final status = await storagePermission.status;
    DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
    AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
    String type = androidInfo.brand;
    int androidVersion = androidInfo.version.sdkInt;
    if (androidVersion < 31) {
      await storagePermission.request();
    } else {
      await mediaPermission.request();
    }
    if (!type.contains("Verifone") &&
        !type.contains("MobiWire") &&
        !type.contains("SUNMI")) {
      type = "Mobile";
    }
    print("deviceInfo: $type");
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getUserPassword();
    setPermissions();
    _getId();
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Stack(
        children: [
          /// 🔹 Background Image
          Positioned.fill(
            child: Image.asset(
              "assets/images/login_background.jpg", // غير المسار حسب الصورة
              fit: BoxFit.cover,
            ),
          ),
          Positioned.fill(
            child: Container(
              color: Colors.black.withOpacity(0.3), // شيلها لو مش محتاج
            ),
          ),

          Center(
            child: Container(
              margin: EdgeInsets.only(top: screenHeight * .4),
              // color: GeneralColor.wGrey,
              width: screenWidth,
              height: screenHeight,
              child: Center(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      Container(
                        margin: const EdgeInsets.fromLTRB(20, 20, 20, 5),
                        child: Container(
                          padding: const EdgeInsets.fromLTRB(5, 0, 5, 10),
                          child: Column(
                            children: [
                              // Center(
                              //   child: Image.asset(
                              //     "assets/images/app_logo.png",
                              //     height: 120,
                              //     width: 250,
                              //   ),
                              // ),
                              Container(
                                // color: GeneralColor.white,
                                margin:
                                    const EdgeInsets.fromLTRB(10, 0, 10, 15),
                                child: RoundedInputFieldLogin(
                                  icon: Icons.person,
                                  hintText: Translations.of(context)!.userName,
                                  onChanged: (value) {},
                                  controller: nameTextEditingController,
                                ),
                              ),
                              Container(
                                margin: const EdgeInsets.fromLTRB(10, 0, 10, 0),
                                child: RoundedPasswordField(
                                  onChanged: (value) {},
                                  controller: passTextEditingController,
                                ),
                              ),
                              Container(
                                margin: const EdgeInsets.fromLTRB(0, 0, 0, 5),
                                child: Row(
                                  children: [
                                    MediaQuery.removePadding(
                                      context: context,
                                      removeRight: true,
                                      removeLeft: true,
                                      child: Checkbox(
                                          checkColor: Colors.white,
                                          activeColor: GeneralColor.appColor,
                                          focusColor: Colors.white,
                                          side: BorderSide(
                                            color: GeneralColor.appColor,
                                            // border في الوضع العادي
                                            width: 2,
                                          ),
                                          value: saveDate,
                                          onChanged: (val) {
                                            setState(() {
                                              saveDate = val!;
                                              // saveRememberPass(val);
                                            });
                                          }),
                                    ),
                                    Text(
                                      Translations.of(context)!.saveData,
                                      style: TextStyle(
                                        color: GeneralColor.appColor,
                                        fontSize: FontSizeFile.s_size,
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              Container(
                                margin:
                                    const EdgeInsets.symmetric(horizontal: 10),
                                child: RoundedButton(
                                    Translations.of(context)!.login, () async {
                                  var storageStatus =
                                      await storagePermission.status;
                                  var mediaStatus =
                                      await mediaPermission.status;
                                  if (storageStatus ==
                                      PermissionStatus.permanentlyDenied) {
                                    openAppSettings();
                                  } else {
                                    if (storageStatus.isGranted) {
                                      validateFields();
                                      // Either the permission was already granted before or the user just granted it.
                                    } else if (mediaStatus.isGranted) {
                                      validateFields();
                                      // Either the permission was already granted before or the user just granted it.
                                    } else {
                                      UtilsFunctions.createToast(
                                          "برجاء تفعيل صلاحية التخزين");

                                      openAppSettings();
                                    }
                                  }
                                }, GeneralColor.appColor, GeneralColor.white),
                              ),
                              SizedBox(
                                height: 5,
                              ),
                              Center(
                                child: Text(
                                  Common.version,
                                  style: TextStyle(
                                    fontWeight: FontWeight.w700,
                                    color: GeneralColor.white,
                                    fontSize: FontSizeFile.m_size,
                                  ),
                                ),
                              ),
                              // InkWell(
                              //     child: Container(
                              //       padding: const EdgeInsets.all(10),
                              //       child: Text(
                              //         Translations.of(context)!.createAcc,
                              //         style: TextStyle(
                              //             color: GeneralColor.black,
                              //             fontSize: FontSizeFile.xs_size,
                              //             fontWeight: FontWeight.bold),
                              //         textAlign: TextAlign.center,
                              //       ),
                              //     ),
                              //     onTap: () {
                              //       Navigator.push(
                              //           context,
                              //           MaterialPageRoute(
                              //               builder: (context) =>
                              //                   CreateNewAccount()));
                              //     }),
                            ],
                          ),
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Column(
                              children: [
                                Container(
                                  margin: const EdgeInsets.fromLTRB(0, 0, 0, 5),
                                  child: InkWell(
                                    onTap: () {
                                      _getId();
                                    },
                                    child: Center(
                                      child: Text(
                                        Translations.of(context)!.showAndroidID,
                                        style: TextStyle(
                                          fontWeight: FontWeight.w700,
                                          color: GeneralColor.appColor,
                                          fontSize: FontSizeFile.m_size,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                Center(
                                  child: SelectableText(
                                    deviceID,
                                    style: TextStyle(
                                      fontWeight: FontWeight.w700,
                                      color: GeneralColor.white,
                                      fontSize: FontSizeFile.m_size,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Expanded(
                            child: Container(
                              margin: const EdgeInsets.fromLTRB(0, 0, 0, 5),
                              child: InkWell(
                                onTap: () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) =>
                                              TechnicalSupport()));
                                },
                                child: Center(
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Container(
                                        decoration: BoxDecoration(
                                          border: Border.all(
                                            width: 2,
                                            color: GeneralColor
                                                .appColor, // red as border color
                                          ),
                                        ),
                                        child: Padding(
                                          padding: const EdgeInsets.all(3.0),
                                          child: Row(
                                            children: [
                                              Text(
                                                Translations.of(context)!
                                                    .TechnicalSupport,
                                                style: TextStyle(
                                                  fontWeight: FontWeight.w700,
                                                  color: GeneralColor.white,
                                                  fontSize: FontSizeFile.m_size,
                                                ),
                                              ),
                                              SizedBox(
                                                width: 10,
                                              ),
                                              Icon(
                                                Icons.info_outline_rounded,
                                                color: GeneralColor.appColor,
                                              )
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                            child: FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Text(
                                  "جميع الحقوق محفوظة لشركة موجة لخدمات الدفع الالكترونى ",
                                  style: TextStyle(
                                    fontWeight: FontWeight.w700,
                                    color: GeneralColor.appColor,
                                    fontSize: FontSizeFile.m_size,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                            child: FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Text(
                                " Powered By Mogapayment",
                                style: TextStyle(
                                  fontWeight: FontWeight.w700,
                                  color: GeneralColor.appColor,
                                  fontSize: FontSizeFile.m_size,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  validateFields() async {
    SharedPreferences _prefs = await SharedPreferences.getInstance();
    String oldMessage = _prefs.getString(Common.OldMessage) ?? '';
    String userName = nameTextEditingController.text;
    String pass = passTextEditingController.text;
    if (userName.isEmpty || pass.isEmpty) {
      UtilsFunctions.createToast(Translations.of(context)!.fillAllData);
    } else {
      // _prefs.setString(Common.MachineSerial, deviceID);
      LoginBody loginBody = LoginBody(
          userName: userName,
          password: pass,
          rememberMe: saveDate,
          AppId: deviceID,
          IsConfirmationProcess: "0",
          AppType: "1",
          VersionID: Common.AppVersion,
          OldSmsCode: oldMessage);
      Progress.show(context);
      BlocProvider.of<AuthCubit>(context).login(loginBody, context);
    }
  }

  Widget technicalSupport(Data data) {
    return Container(
      alignment: Alignment.center,
      margin: const EdgeInsets.fromLTRB(20, 0, 20, 10),
      child: Column(
        children: [
          Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                data.whatsNumber != null
                    ? Row(
                        children: [
                          InkWell(
                            child: Image.asset(
                              'assets/images/whatsapp.png',
                              width: 40,
                              height: 40,
                            ),
                            onTap: () {
                              openWhatsapp(data.whatsNumber!);
                            },
                          ),
                          Container(
                            margin: const EdgeInsets.fromLTRB(10, 0, 10, 0),
                          ),
                        ],
                      )
                    : Container(),
                data.callNumber != null
                    ? Row(
                        children: [
                          InkWell(
                            child: Image.asset(
                              'assets/images/call.png',
                              width: 40,
                              height: 40,
                            ),
                            onTap: () {
                              launchUrl("tel:${data.callNumber!}" as Uri);
                            },
                          ),
                          Container(
                            margin: const EdgeInsets.fromLTRB(10, 0, 10, 0),
                          ),
                        ],
                      )
                    : Container(),
                data.telegramPage != null
                    ? Row(
                        children: [
                          InkWell(
                            child: Image.asset(
                              'assets/images/telegram.png',
                              width: 40,
                              height: 40,
                            ),
                            onTap: () {
                              openUrl(data.telegramPage!);
                            },
                          ),
                          Container(
                            margin: const EdgeInsets.fromLTRB(10, 0, 10, 0),
                          ),
                        ],
                      )
                    : Container(),
                data.facebookPage != null
                    ? Row(
                        children: [
                          InkWell(
                            child: Image.asset(
                              'assets/images/facebook.png',
                              width: 40,
                              height: 40,
                            ),
                            onTap: () {
                              openUrl(data.facebookPage!);
                            },
                          ),
                          Container(
                            margin: const EdgeInsets.fromLTRB(10, 0, 10, 0),
                          ),
                        ],
                      )
                    : Container(),
              ]),
          SizedBox(
            height: 10,
          ),
          Text(
            Translations.of(context)!.contactInformation,
            style: TextStyle(
                color: GeneralColor.black,
                fontSize: FontSizeFile.l_size,
                fontWeight: FontWeight.bold,
                fontFamily: "Cairo"),
          ),
        ],
      ),
    );
  }

  Future<void> openUrl(String urlApp) async {
    var url = urlApp;
    if (await launch(url)) {
      await canLaunch(url);
    } else {
      throw 'Could not launch $url';
    }
  }

  Future<void> openWhatsapp(String number) async {
    var url = 'https://api.whatsapp.com/send?phone=$number';
    if (await launch(url)) {
      await canLaunch(url);
    } else {
      throw 'Could not launch $url';
    }
  }
  Future<void> _getId() async {
    final deviceInfo = DeviceInfoPlugin();

    if (Platform.isIOS) {
      final iosDeviceInfo = await deviceInfo.iosInfo;
      deviceID = iosDeviceInfo.identifierForVendor ?? "";
    } else if (Platform.isAndroid) {
      final androidInfo = await deviceInfo.androidInfo;
      final int sdkInt = androidInfo.version.sdkInt;
      final String brand = androidInfo.brand ?? "";

      print("SDK: $sdkInt");
      print("Brand: $brand");

      // ✅ Android 11 أو أحدث → استخدم ANDROID_ID
      if (sdkInt >= 30) {
        deviceID = await getOrCreateDeviceId();
      } else {
        // ✅ Android أقل من 11 → نفّذ اللوجيك القديم بتاعك
        String? deviceId;

        if (brand.contains("SUNMI") ||
            brand.contains("Verifone") ||
            brand.contains("Ciontek") ||
            brand.contains("PAX") ||
            brand.contains("qcom")) {
          try {
            final value =
            await Common.platform.invokeMethod<String>('getSerial');

            if (value == null || value.toLowerCase() == "unknown") {
              deviceId = await PlatformDeviceId.getDeviceId;
              deviceID = deviceId ?? "";
            } else {
              deviceID = value;
            }
          } catch (e) {
            deviceId = await PlatformDeviceId.getDeviceId;
            deviceID = deviceId ?? "";
          }
        } else {
          deviceId = await PlatformDeviceId.getDeviceId;
          if (brand.contains("MobiWire")) {
            deviceID = "MP3$deviceId";
          } else {
            deviceID = deviceId ?? "";
          }
        }
      }
    }

    print('deviceID: $deviceID');
     Common.setMachineSerial(deviceID);

    if (mounted) {
      setState(() {});
    }
  }
  Future<String> getOrCreateDeviceId() async {

    final raw = const Uuid().v4();
    final shortId = raw.replaceAll('-', '').substring(0, 16);

     Common.setMachineSerial(shortId);

    return shortId;
  }



  /*void _getId() async {
    var deviceInfo = DeviceInfoPlugin();
    if (Platform.isIOS) {
      // import 'dart:io'
      var iosDeviceInfo = await deviceInfo.iosInfo;
      setState(() {
        deviceID = iosDeviceInfo.identifierForVendor.toString();
      });
    } else if (Platform.isAndroid) {
      DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
      AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
      String type = androidInfo.brand;
      String? deviceId;
      var androidDeviceInfo = await deviceInfo.androidInfo;
      print('type:: $type');
      if (type.contains("SUNMI") ||
          type.contains("Verifone") ||
          type.contains("Ciontek") ||
          type.contains("PAX") ||
          type.contains("qcom")) {
        await Common.platform.invokeMethod('getSerial').then((value) {
          setState(() async {
            if (value == "unknown") {
              var deviceInfo = DeviceInfoPlugin();
              if (Platform.isIOS) {
                // import 'dart:io'
                var iosDeviceInfo = await deviceInfo.iosInfo;
                setState(() {
                  deviceID = iosDeviceInfo.identifierForVendor.toString();
                });
              } else if (Platform.isAndroid) {
                String? deviceId = await PlatformDeviceId.getDeviceId;
                setState(() {
                  deviceID = deviceId!;
                });
              }
            } else {
              setState(() {
                deviceID = value.toString();
              });
            }
          });
        }).catchError((onError) {});
      } else {
        deviceId = await PlatformDeviceId.getDeviceId;
        setState(() {
          if (type.contains("MobiWire")) {
            deviceID = "MP3$deviceId";
          } else {
            deviceID = deviceId!;
          }

        });
      }
      print('deviceID: $deviceID');
      Common.setMachineSerial(deviceID);
    }
  }*/

  getUserPassword() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    saveDate = prefs.getBool(Common.isSave) ?? false;
    if (saveDate == true) {
      nameTextEditingController.text = prefs.getString(Common.LoginName) ?? "";
      passTextEditingController.text = prefs.getString(Common.Password) ?? "";
    } else {
      nameTextEditingController.text = "";
      //  passTextEditingController.text = "";
    }
    setState(() {});
  }
}
