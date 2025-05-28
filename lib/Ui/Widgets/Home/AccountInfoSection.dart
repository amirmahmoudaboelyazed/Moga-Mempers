import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mogapayment/Model/Response/HomeResponse/AccountInfoResponse.dart';
import 'package:mogapayment/Ui/Screens/Authoriation/Login.dart';
import 'package:mogapayment/Ui/Screens/Settings/ChangePassword.dart';
import 'package:mogapayment/Utils/Colors/GeneralColor.dart';
import 'package:mogapayment/Utils/Common.dart';
import 'package:mogapayment/Utils/FontSizeFile.dart';
import 'package:mogapayment/Utils/Language/translation_strings.dart';

import '../../Utils/RoundedButton.dart';

class AccountInfoSection extends StatefulWidget {
  Data data;

  AccountInfoSection(this.data);

  @override
  _AccountInfoSection createState() => _AccountInfoSection(data);
}

class _AccountInfoSection extends State<AccountInfoSection> {
  Data data;

  _AccountInfoSection(this.data);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(15, 0, 15, 0),
      child: Column(
        children: [
          Card(
            margin: const EdgeInsets.fromLTRB(0, 10, 0, 5),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15.0),
            ),
            child: Container(
              padding: const EdgeInsets.fromLTRB(15, 15, 15, 15),
              child: Column(
                children: [
                   Container(
                    margin: const EdgeInsets.all(5),
                     padding: const EdgeInsets.symmetric(vertical: 5,horizontal: 15),
                     decoration: BoxDecoration(
                       color: GeneralColor.appColor,
                       border: Border.all(
                           width: 1.5, color: GeneralColor.secondColor),
                       borderRadius: BorderRadius.circular(15.0),
                     ),
                    child: Text(
                      'بياناتي',
                      textAlign: TextAlign.start,
                      style: TextStyle(
                          color: GeneralColor.white,
                          fontWeight: FontWeight.w700,
                          fontSize: FontSizeFile.m_size),
                    ),
                  ),
                  Text(
                    "${data.firstName!} ${data.lastName!}",
                    style: TextStyle(
                      color: GeneralColor.black,
                      fontSize: FontSizeFile.m_size,
                      fontWeight: FontWeight.w700,
                    ),
                  ),

                  Container(
                    margin: const EdgeInsets.fromLTRB(0, 15, 0, 0),
                  ),

                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        margin: const EdgeInsets.fromLTRB(0, 0, 0, 0),
                        child: Image.asset(
                          'assets/images/email.png',
                          width: 25,
                          height: 25,
                          color: GeneralColor.appColor,
                        ),
                      ),
                      Container(
                        margin: const EdgeInsets.fromLTRB(10, 0, 10, 0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              Translations.of(context)!.email,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  color: GeneralColor.appColor,
                                  fontWeight: FontWeight.w500,
                                  fontSize: FontSizeFile.s_size),
                            ),
                            Text(
                              data.email!,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  color: GeneralColor.black,
                                  fontWeight: FontWeight.w700,
                                  fontSize: FontSizeFile.s_size),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                  Container(
                    margin: const EdgeInsets.fromLTRB(0, 10, 0, 10),
                    child: Divider(
                      height: 1.2,
                      color: GeneralColor.wGrey,
                    ),
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        margin: const EdgeInsets.fromLTRB(0, 0, 0, 0),
                        child: Image.asset(
                          'assets/images/mobile.png',
                          width: 25,
                          height: 25,
                          color: GeneralColor.appColor,
                        ),
                      ),
                      Container(
                        margin: const EdgeInsets.fromLTRB(10, 0, 10, 0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              Translations.of(context)!.phoneNum,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  color: GeneralColor.appColor,
                                  fontWeight: FontWeight.w500,
                                  fontSize: FontSizeFile.s_size),
                            ),
                            Text(
                              data.phoneNumber!,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  color: GeneralColor.black,
                                  fontWeight: FontWeight.w700,
                                  fontSize: FontSizeFile.s_size),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                  Container(
                    margin: const EdgeInsets.fromLTRB(0, 10, 0, 10),
                    child: Divider(
                      height: 1,
                      color: GeneralColor.wGrey,
                    ),
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        margin: const EdgeInsets.fromLTRB(0, 0, 0, 0),
                        child: Image.asset(
                          'assets/images/id.png',
                          width: 25,
                          height: 25,
                          color: GeneralColor.appColor,
                        ),
                      ),
                      Container(
                        margin: const EdgeInsets.fromLTRB(10, 0, 10, 0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              Translations.of(context)!.userCode,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  color: GeneralColor.appColor,
                                  fontWeight: FontWeight.w500,
                                  fontSize: FontSizeFile.s_size),
                            ),
                            Text(
                              data.userCode.toString(),
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  color: GeneralColor.black,
                                  fontWeight: FontWeight.w700,
                                  fontSize: FontSizeFile.s_size),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                  Container(
                    margin: const EdgeInsets.fromLTRB(0, 10, 0, 10),
                    child: Divider(
                      height: 1,
                      color: GeneralColor.wGrey,
                    ),
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        margin: const EdgeInsets.fromLTRB(0, 0, 0, 0),
                        child: Image.asset(
                          'assets/images/creditservices.png',
                          width: 25,
                          height: 25,
                          color: GeneralColor.appColor,
                        ),
                      ),
                      Container(
                        margin: const EdgeInsets.fromLTRB(10, 0, 10, 0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              Translations.of(context)!.airTimeCredit,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  color: GeneralColor.appColor,
                                  fontWeight: FontWeight.w500,
                                  fontSize: FontSizeFile.s_size),
                            ),
                            Text(
                              data.airTimeCredit.toString(),
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  color: GeneralColor.black,
                                  fontWeight: FontWeight.w700,
                                  fontSize: FontSizeFile.s_size),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                  Container(
                    margin: const EdgeInsets.fromLTRB(0, 10, 0, 10),
                    child: Divider(
                      height: 1,
                      color: GeneralColor.wGrey,
                    ),
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        margin: const EdgeInsets.fromLTRB(0, 0, 0, 0),
                        child: Image.asset(
                          'assets/images/creditservices.png',
                          width: 25,
                          height: 25,
                          color: GeneralColor.appColor,
                        ),
                      ),
                      Container(
                        margin: const EdgeInsets.fromLTRB(10, 0, 10, 0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              Translations.of(context)!.serviceCredit,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  color: GeneralColor.appColor,
                                  fontWeight: FontWeight.w500,
                                  fontSize: FontSizeFile.s_size),
                            ),
                            Text(
                              data.serviceCredit.toString(),
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  color: GeneralColor.black,
                                  fontWeight: FontWeight.w700,
                                  fontSize: FontSizeFile.s_size),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                  Container(
                    margin: const EdgeInsets.fromLTRB(0, 10, 0, 10),
                    child: Divider(
                      height: 1,
                      color: GeneralColor.wGrey,
                    ),
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        margin: const EdgeInsets.fromLTRB(0, 0, 0, 0),
                        child: Image.asset(
                          'assets/images/creditcash.png',
                          width: 25,
                          height: 25,
                          color: GeneralColor.appColor,
                        ),
                      ),
                      Container(
                        margin: const EdgeInsets.fromLTRB(10, 0, 10, 0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              Translations.of(context)!.cashCredit,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  color: GeneralColor.appColor,
                                  fontWeight: FontWeight.w500,
                                  fontSize: FontSizeFile.s_size),
                            ),
                            Text(
                              data.cashCredit.toString(),
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  color: GeneralColor.black,
                                  fontWeight: FontWeight.w700,
                                  fontSize: FontSizeFile.s_size),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                  Container(
                    margin: const EdgeInsets.all(5),
                    padding: const EdgeInsets.symmetric(vertical: 5,horizontal: 15),
                    decoration: BoxDecoration(
                      color: GeneralColor.appColor,
                      border: Border.all(
                          width: 1.5, color: GeneralColor.secondColor),
                      borderRadius: BorderRadius.circular(15.0),
                    ),
                    child: Text(
                      'بيانات مندوبي',
                      textAlign: TextAlign.start,
                      style: TextStyle(
                          color: GeneralColor.white,
                          fontWeight: FontWeight.w700,
                          fontSize: FontSizeFile.m_size),
                    ),
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        margin: const EdgeInsets.fromLTRB(10, 0, 10, 0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'اسم المندوب',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  color: GeneralColor.appColor,
                                  fontWeight: FontWeight.w500,
                                  fontSize: FontSizeFile.s_size),
                            ),
                            Text(
                              data.agentName.toString(),
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  color: GeneralColor.black,
                                  fontWeight: FontWeight.w700,
                                  fontSize: FontSizeFile.s_size),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                  Container(
                    margin: const EdgeInsets.fromLTRB(0, 10, 0, 10),
                    child: Divider(
                      height: 1,
                      color: GeneralColor.wGrey,
                    ),
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        margin: const EdgeInsets.fromLTRB(0, 0, 0, 0),
                        child: Image.asset(
                          'assets/images/id.png',
                          width: 25,
                          height: 25,
                          color: GeneralColor.appColor,
                        ),
                      ),
                      Container(
                        margin: const EdgeInsets.fromLTRB(10, 0, 10, 0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'كود المندوب',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  color: GeneralColor.appColor,
                                  fontWeight: FontWeight.w500,
                                  fontSize: FontSizeFile.s_size),
                            ),
                            Text(
                              data.agentCode.toString(),
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  color: GeneralColor.black,
                                  fontWeight: FontWeight.w700,
                                  fontSize: FontSizeFile.s_size),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                  Container(
                    margin: const EdgeInsets.fromLTRB(0, 10, 0, 10),
                    child: Divider(
                      height: 1,
                      color: GeneralColor.wGrey,
                    ),
                  ),

                  Container(
                    margin: const EdgeInsets.fromLTRB(0, 5, 0, 0),
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          margin: const EdgeInsets.fromLTRB(0, 20, 0, 10),
                          child: RoundedButton(
                            Translations.of(context)!.changePass,
                                () {
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) =>  ChangePassword()));
                            },
                            Colors.green,
                            GeneralColor.white,
                          ),
                        ),
                      ),
                      const SizedBox(
                        width: 20,
                      ),
                      Expanded(
                        child: Container(
                          margin: const EdgeInsets.fromLTRB(
                              0, 20, 0, 10),
                          child: RoundedButton(
                            Translations.of(context)!.logout,
                                () {

                                  _onWillPop();
                            }, Colors.red,
                            GeneralColor.white,
                          ),
                        ),
                      )


                    ],
                  ),
                ],
              ),
            ),
          ),


        ],
      ),
    );
  }
  Future<bool> _onWillPop() async {
    return (await showDialog(
      context: context,
      builder: (context) => new AlertDialog(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "خروج",
              style: TextStyle(color: Colors.red),
            ),
          ],
        ),
        content: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(
                child: Text(
                  "هل انت متأكد من تسجيل الخروج",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      color: Colors.black,
                      fontFamily: "Cairo",
                      fontWeight: FontWeight.bold),
                )),
          ],
        ),
        actions: <Widget>[
          new TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text("لا"),
          ),
          new TextButton(
            onPressed: () {
              Navigator.pop(context);
              Common.speak("thanks").then((value) {
                Future.delayed(Duration(seconds: 2), () {
                  logout();
                });
              });
            },
            child: Text("نعم"),
          ),
        ],
      ),
    ));
  }
  logout(){
    Common.logout();
    Navigator.pushAndRemoveUntil<dynamic>(
      context,
      MaterialPageRoute<dynamic>(
        builder: (BuildContext context) => Login(),
      ),
          (route) =>
      false, //if you want to disable back feature set to false
    );
  }
}
