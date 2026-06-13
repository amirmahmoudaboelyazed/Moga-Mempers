import 'dart:io';

// import 'package:clay_containers/constants.dart';
// import 'package:clay_containers/widgets/clay_container.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_neumorphic/flutter_neumorphic.dart';
import 'package:mogapayment/Cubit/AuthorizationCubit/AuthCubit.dart';
import 'package:mogapayment/Model/Body/AuthorizationBody/LoginBody.dart';
import 'package:mogapayment/Model/Response/HomeResponse/AppInfoResponse.dart';
import 'package:mogapayment/Ui/Utils/Progress.dart';
import 'package:mogapayment/Ui/Utils/RoundedButton.dart';
import 'package:mogapayment/Ui/Utils/RoundedPasswordField.dart';
import 'package:mogapayment/Ui/Utils/UtilsFunctions.dart';
import 'package:mogapayment/Utils/Colors/GeneralColor.dart';
import 'package:mogapayment/Utils/FontSizeFile.dart';
import 'package:mogapayment/Utils/Language/translation_strings.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:platform_device_id/platform_device_id.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../Utils/AppUrl.dart';
import '../../../Utils/Colors/HexColor.dart';
import '../../../Utils/Common.dart';
import '../../Utils/RoundInputFieldLogin.dart';
import '../SellersServices/Other/TechnicalSupport.dart';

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
  bool isCorrect = false;
  bool isOptionOpen = false;
  String phone = "";
  void _toggle() {
    setState(() {
      _obscureText = !_obscureText;
    });
  }
  bool _obscureText = true;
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
      body: SingleChildScrollView(
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color(0xffc8ebff),
                Color(0xffF7F7F7),
                Color(0xffF7F7F7),

              ],
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(
                    height: 50,
                  ),
                  Center(
                      child: Image.asset(
                        "assets/images/app_logo.png",
                        height: 140,
                        width: 180,
                        fit: BoxFit.fill,
                      )),

                  Column(
                    children: [
                      Container(
                        child: Padding(
                          padding: const EdgeInsets.only(left: 8.0,right: 8,bottom: 8,top: 10),
                          child: Column(
                            children: [

                              Padding(
                                padding: const EdgeInsets.only(left: 8.0,right: 8,bottom: 8),
                                child: Neumorphic(
                                    margin: EdgeInsets.only(left: 8, right: 8, top: 0, bottom: 4),
                                    style: NeumorphicStyle(
                                      color: HexColor("edf0f5"),
                                      depth: NeumorphicTheme.embossDepth(context),
                                      boxShape: NeumorphicBoxShape.roundRect(BorderRadius.all(Radius.circular(15))),
                                    ),
                                    padding: EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                                    child: Container(

                                      height: 50,
                                      child: TextField(

                                        keyboardType: TextInputType.text,
                                        controller:
                                        nameTextEditingController,
                                        onChanged: (v) {
                                          setState(() {
                                            (v.isNotEmpty &&
                                                passTextEditingController
                                                    .text.length >
                                                    5)
                                                ? isCorrect = true
                                                : isCorrect = false;
                                          });




                                        },
                                        decoration: InputDecoration(
                                          border: InputBorder.none,
                                          prefixIcon: Icon(Icons.person,
                                              size: 30,
                                              color: HexColor("#f96400")),
                                          hintText:
                                          Translations.of(context)!
                                              .phoneNum,
                                          hintStyle: TextStyle(
                                              color: HexColor("#707070"),
                                              fontSize:
                                              FontSizeFile.xs_size,
                                              fontWeight:
                                              FontWeight.normal),
                                          counterText: "",
                                        ),
                                      ),
                                    )
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(10.0),
                                child: Neumorphic(
                                    margin: EdgeInsets.only(left: 8, right: 8, top: 2, bottom: 4),
                                    style: NeumorphicStyle(
                                      color: HexColor("edf0f5"),
                                      depth: NeumorphicTheme.embossDepth(context),
                                      boxShape: NeumorphicBoxShape.roundRect(BorderRadius.all(Radius.circular(15))),
                                    ),
                                    padding: EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                                    child: Container(

                                      height: 50,
                                      child: TextField(
                                        obscuringCharacter: "*",
                                        keyboardType: TextInputType.text,
                                        obscureText: _obscureText,
                                        controller: passTextEditingController,
                                        onChanged: (v) {
                                          setState(() {
                                            (v.length > 5 &&
                                                nameTextEditingController.text.isNotEmpty)
                                                ? isCorrect = true
                                                : isCorrect = false;
                                          });
                                        },
                                        decoration: InputDecoration(
                                          border: InputBorder.none,
                                          prefixIcon: Icon(
                                              Icons.lock_open_outlined,
                                              size: 30,
                                              color: HexColor("#f96400")),
                                          suffixIcon: InkWell(
                                            onTap: () {
                                              _toggle();
                                            },
                                            child: Padding(
                                                padding:
                                                EdgeInsets.only(top: 1.0),
                                                child: Icon(
                                                  !_obscureText
                                                      ? Icons.visibility
                                                      : Icons.visibility_off,
                                                  color: HexColor("#9299aa"),
                                                )),
                                          ),
                                          hintText: Translations.of(context)!
                                              .password,
                                          hintStyle: TextStyle(
                                              color: HexColor("#707070"),
                                              fontSize: FontSizeFile.xs_size,
                                              fontWeight: FontWeight.normal),
                                          counterText: "",
                                        ),
                                      ),
                                    )
                                ),
                              ),

                              Container(
                                margin: const EdgeInsets.only(bottom: 8),
                                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
                                /* decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(14),
                                  border: Border.all(
                                    color: GeneralColor.appColor.withOpacity(.15),
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(.04),
                                      blurRadius: 10,
                                      offset: const Offset(0, 4),
                                    ),
                                  ],
                                ),*/
                                child: InkWell(
                                  borderRadius: BorderRadius.circular(14),
                                  onTap: () {
                                    setState(() {
                                      saveDate = !saveDate;
                                    });
                                  },
                                  child: Row(
                                    children: [
                                      AnimatedContainer(
                                        duration: const Duration(milliseconds: 200),
                                        height: 22,
                                        width: 22,
                                        decoration: BoxDecoration(
                                          color: saveDate
                                              ? GeneralColor.appColor
                                              : Colors.transparent,
                                          borderRadius: BorderRadius.circular(5),
                                          border: Border.all(
                                            color: GeneralColor.appColor,
                                            width: 2,
                                          ),
                                        ),
                                        child: saveDate
                                            ? const Icon(
                                          Icons.check,
                                          color: Colors.white,
                                          size: 16,
                                        )
                                            : null,
                                      ),

                                      const SizedBox(width: 12),

                                      Expanded(
                                        child: Text(
                                          Translations.of(context)!.saveData,
                                          style: TextStyle(
                                            color: Colors.black87,
                                            fontSize: FontSizeFile.s_size,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),

                              Padding(
                                padding: const EdgeInsets.all(10.0),
                                child: InkWell(
                                  onTap: (){
                                    validateFields();
                                  },
                                  child: Neumorphic(
                                      margin: EdgeInsets.only(left: 8, right: 8, top: 2, bottom: 4),
                                      style: NeumorphicStyle(
                                        color: HexColor("#f96400"),
                                        depth: NeumorphicTheme.embossDepth(context),
                                        boxShape: NeumorphicBoxShape.roundRect(BorderRadius.all(Radius.circular(15))),
                                      ),
                                      padding: EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                                      child: Container(

                                        height: 45,
                                        child:  Center(
                                          child: Text(
                                            "تسجيل دخول",
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 20,
                                              fontWeight: FontWeight.w900,
                                            ),
                                          ),
                                        ),
                                      )
                                  ),
                                ),
                              ),

                              // Padding(
                              //   padding: const EdgeInsets.symmetric(
                              //       horizontal: 15, vertical: 5),
                              //   child: GestureDetector(
                              //     onTap: (){
                              //       validateFields();
                              //     },
                              //     child: Row(
                              //       children: [
                              //         Expanded(
                              //           child:ClayContainer(
                              //             height: 55,
                              //             width: double.infinity,
                              //             color: const Color(0xffFF6A00),
                              //             parentColor: const Color(0xffF3F3F3),
                              //             borderRadius: 15,
                              //             curveType: CurveType.concave,
                              //             depth: 35,
                              //             spread: 3,
                              //
                              //             child: Center(
                              //               child: Text(
                              //                 "تسجيل دخول",
                              //                 style: TextStyle(
                              //                   color: Colors.white,
                              //                   fontSize: 20,
                              //                   fontWeight: FontWeight.w900,
                              //                 ),
                              //               ),
                              //             ),
                              //           )
                              //
                              //
                              //           // RoundedButton("تسجيل دخول",
                              //           //         () {
                              //           //           validateFields();
                              //           //     },
                              //           //     isCorrect
                              //           //         ? GeneralColor.appColor
                              //           //         : GeneralColor.greyText,
                              //           //     GeneralColor.white),
                              //         ),
                              //
                              //       ],
                              //     ),
                              //   ),
                              // ),

                              Text(
                                '${Common.version}${AppUrl.AppDomain.contains("test") ? " - Test" : ""}',
                                style: TextStyle(
                                    color: Colors.black,
                                    fontSize: FontSizeFile.m_size,
                                    fontWeight: FontWeight.w700),
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              SizedBox(height: 3,),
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
                                  color: GeneralColor.black,
                                  fontSize: FontSizeFile.l_size,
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
                              color: GeneralColor.black,
                              fontSize: FontSizeFile.m_size,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(height: 60,width: 2,color: HexColor("#cccdd1")),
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
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Container(

                                child: Padding(
                                  padding: const EdgeInsets.all(3.0),
                                  child: Row(
                                    children: [
                                      Text(
                                        Translations.of(context)!
                                            .TechnicalSupport,
                                        style: TextStyle(
                                          fontWeight: FontWeight.w700,
                                          color: GeneralColor.black,
                                          fontSize: FontSizeFile.l_size,
                                        ),
                                      ),
                                      SizedBox(
                                        width: 10,
                                      ),
                                      Icon(
                                        Icons.support_agent,
                                        color: GeneralColor.black,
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
                        padding: const EdgeInsets.symmetric(horizontal: 8.0,vertical: 5),
                        child: Text(
                          "جميع الحقوق محفوظة لشركة موجة لخدمات الدفع الالكترونى ",
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            color: GeneralColor.black,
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
                          color: GeneralColor.black,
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
      ),);
  }

  // return Scaffold(
  //   resizeToAvoidBottomInset: false,
  //   body: Stack(
  //     children: [
  //       /// 🔹 Background Image
  //       Positioned.fill(
  //         child: Image.asset(
  //           "assets/images/login_background.jpg", // غير المسار حسب الصورة
  //           fit: BoxFit.cover,
  //         ),
  //       ),
  //       Positioned.fill(
  //         child: Container(
  //           color: Colors.black.withOpacity(0.3), // شيلها لو مش محتاج
  //         ),
  //       ),
  //
  //       Center(
  //         child: Container(
  //           margin: EdgeInsets.only(top: screenHeight * .4),
  //           // color: GeneralColor.wGrey,
  //           width: screenWidth,
  //           height: screenHeight,
  //           child: Center(
  //             child: SingleChildScrollView(
  //               child: Column(
  //                 children: [
  //                   Container(
  //                     margin: const EdgeInsets.fromLTRB(20, 20, 20, 5),
  //                     child: Container(
  //                       padding: const EdgeInsets.fromLTRB(5, 0, 5, 10),
  //                       child: Column(
  //                         children: [
  //                           // Center(
  //                           //   child: Image.asset(
  //                           //     "assets/images/app_logo.png",
  //                           //     height: 120,
  //                           //     width: 250,
  //                           //   ),
  //                           // ),
  //                           Container(
  //                             // color: GeneralColor.white,
  //                             margin:
  //                                 const EdgeInsets.fromLTRB(10, 0, 10, 15),
  //                             child: RoundedInputFieldLogin(
  //                               icon: Icons.person,
  //                               hintText: Translations.of(context)!.userName,
  //                               onChanged: (value) {},
  //                               controller: nameTextEditingController,
  //                             ),
  //                           ),
  //                           Container(
  //                             margin: const EdgeInsets.fromLTRB(10, 0, 10, 0),
  //                             child: RoundedPasswordField(
  //                               onChanged: (value) {},
  //                               controller: passTextEditingController,
  //                             ),
  //                           ),
  //                           Container(
  //                             margin: const EdgeInsets.fromLTRB(0, 0, 0, 5),
  //                             child: Row(
  //                               children: [
  //                                 MediaQuery.removePadding(
  //                                   context: context,
  //                                   removeRight: true,
  //                                   removeLeft: true,
  //                                   child: Checkbox(
  //                                       checkColor: Colors.white,
  //                                       activeColor: GeneralColor.appColor,
  //                                       focusColor: Colors.white,
  //                                       side: BorderSide(
  //                                         color: GeneralColor.appColor,
  //                                         // border في الوضع العادي
  //                                         width: 2,
  //                                       ),
  //                                       value: saveDate,
  //                                       onChanged: (val) {
  //                                         setState(() {
  //                                           saveDate = val!;
  //                                           // saveRememberPass(val);
  //                                         });
  //                                       }),
  //                                 ),
  //                                 Text(
  //                                   Translations.of(context)!.saveData,
  //                                   style: TextStyle(
  //                                     color: GeneralColor.appColor,
  //                                     fontSize: FontSizeFile.s_size,
  //                                   ),
  //                                 ),
  //                               ],
  //                             ),
  //                           ),
  //
  //                           Container(
  //                             margin:
  //                                 const EdgeInsets.symmetric(horizontal: 10),
  //                             child: RoundedButton(
  //                                 Translations.of(context)!.login, () async {
  //                               var storageStatus =
  //                                   await storagePermission.status;
  //                               var mediaStatus =
  //                                   await mediaPermission.status;
  //                               if (storageStatus ==
  //                                   PermissionStatus.permanentlyDenied) {
  //                                 openAppSettings();
  //                               } else {
  //                                 if (storageStatus.isGranted) {
  //                                   validateFields();
  //                                   // Either the permission was already granted before or the user just granted it.
  //                                 } else if (mediaStatus.isGranted) {
  //                                   validateFields();
  //                                   // Either the permission was already granted before or the user just granted it.
  //                                 } else {
  //                                   UtilsFunctions.createToast(
  //                                       "برجاء تفعيل صلاحية التخزين");
  //
  //                                   openAppSettings();
  //                                 }
  //                               }
  //                             }, GeneralColor.appColor, GeneralColor.white),
  //                           ),
  //                           SizedBox(
  //                             height: 5,
  //                           ),
  //                           Center(
  //                             child: Text(
  //                               Common.version,
  //                               style: TextStyle(
  //                                 fontWeight: FontWeight.w700,
  //                                 color: GeneralColor.white,
  //                                 fontSize: FontSizeFile.m_size,
  //                               ),
  //                             ),
  //                           ),
  //                           // InkWell(
  //                           //     child: Container(
  //                           //       padding: const EdgeInsets.all(10),
  //                           //       child: Text(
  //                           //         Translations.of(context)!.createAcc,
  //                           //         style: TextStyle(
  //                           //             color: GeneralColor.black,
  //                           //             fontSize: FontSizeFile.xs_size,
  //                           //             fontWeight: FontWeight.bold),
  //                           //         textAlign: TextAlign.center,
  //                           //       ),
  //                           //     ),
  //                           //     onTap: () {
  //                           //       Navigator.push(
  //                           //           context,
  //                           //           MaterialPageRoute(
  //                           //               builder: (context) =>
  //                           //                   CreateNewAccount()));
  //                           //     }),
  //                         ],
  //                       ),
  //                     ),
  //                   ),
  //                   Row(
  //                     mainAxisAlignment: MainAxisAlignment.start,
  //                     children: [
  //                       Expanded(
  //                         child: Column(
  //                           children: [
  //                             Container(
  //                               margin: const EdgeInsets.fromLTRB(0, 0, 0, 5),
  //                               child: InkWell(
  //                                 onTap: () {
  //                                   _getId();
  //                                 },
  //                                 child: Center(
  //                                   child: Text(
  //                                     Translations.of(context)!.showAndroidID,
  //                                     style: TextStyle(
  //                                       fontWeight: FontWeight.w700,
  //                                       color: GeneralColor.appColor,
  //                                       fontSize: FontSizeFile.m_size,
  //                                     ),
  //                                   ),
  //                                 ),
  //                               ),
  //                             ),
  //                             Center(
  //                               child: SelectableText(
  //                                 deviceID,
  //                                 style: TextStyle(
  //                                   fontWeight: FontWeight.w700,
  //                                   color: GeneralColor.white,
  //                                   fontSize: FontSizeFile.m_size,
  //                                 ),
  //                               ),
  //                             ),
  //                           ],
  //                         ),
  //                       ),
  //                       Expanded(
  //                         child: Container(
  //                           margin: const EdgeInsets.fromLTRB(0, 0, 0, 5),
  //                           child: InkWell(
  //                             onTap: () {
  //                               Navigator.push(
  //                                   context,
  //                                   MaterialPageRoute(
  //                                       builder: (context) =>
  //                                           TechnicalSupport()));
  //                             },
  //                             child: Center(
  //                               child: Row(
  //                                 mainAxisAlignment: MainAxisAlignment.center,
  //                                 children: [
  //                                   Container(
  //                                     decoration: BoxDecoration(
  //                                       border: Border.all(
  //                                         width: 2,
  //                                         color: GeneralColor
  //                                             .appColor, // red as border color
  //                                       ),
  //                                     ),
  //                                     child: Padding(
  //                                       padding: const EdgeInsets.all(3.0),
  //                                       child: Row(
  //                                         children: [
  //                                           Text(
  //                                             Translations.of(context)!
  //                                                 .TechnicalSupport,
  //                                             style: TextStyle(
  //                                               fontWeight: FontWeight.w700,
  //                                               color: GeneralColor.white,
  //                                               fontSize: FontSizeFile.m_size,
  //                                             ),
  //                                           ),
  //                                           SizedBox(
  //                                             width: 10,
  //                                           ),
  //                                           Icon(
  //                                             Icons.info_outline_rounded,
  //                                             color: GeneralColor.appColor,
  //                                           )
  //                                         ],
  //                                       ),
  //                                     ),
  //                                   ),
  //                                 ],
  //                               ),
  //                             ),
  //                           ),
  //                         ),
  //                       ),
  //                     ],
  //                   ),
  //                   Row(
  //                     children: [
  //                       Expanded(
  //                         child: FittedBox(
  //                           fit: BoxFit.scaleDown,
  //                           child: Padding(
  //                             padding: const EdgeInsets.all(8.0),
  //                             child: Text(
  //                               "جميع الحقوق محفوظة لشركة موجة لخدمات الدفع الالكترونى ",
  //                               style: TextStyle(
  //                                 fontWeight: FontWeight.w700,
  //                                 color: GeneralColor.appColor,
  //                                 fontSize: FontSizeFile.m_size,
  //                               ),
  //                               textAlign: TextAlign.center,
  //                             ),
  //                           ),
  //                         ),
  //                       ),
  //                     ],
  //                   ),
  //                   Row(
  //                     children: [
  //                       Expanded(
  //                         child: FittedBox(
  //                           fit: BoxFit.scaleDown,
  //                           child: Text(
  //                             " Powered By Mogapayment",
  //                             style: TextStyle(
  //                               fontWeight: FontWeight.w700,
  //                               color: GeneralColor.appColor,
  //                               fontSize: FontSizeFile.m_size,
  //                             ),
  //                             textAlign: TextAlign.center,
  //                           ),
  //                         ),
  //                       ),
  //                     ],
  //                   ),
  //                 ],
  //               ),
  //             ),
  //           ),
  //         ),
  //       ),
  //     ],
  //   ),
  // );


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

  void _getId() async {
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
      Common.setMachineType(type);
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
  }

  getUserPassword() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    saveDate = prefs.getBool(Common.isSave) ?? false;
    if (saveDate == true) {
      nameTextEditingController.text = prefs.getString(Common.LoginName) ?? "";
      passTextEditingController.text = prefs.getString(Common.Password) ?? "";
      isCorrect = true;
    } else {
      nameTextEditingController.text = "";
      //  passTextEditingController.text = "";
    }
    setState(() {});
  }
}
