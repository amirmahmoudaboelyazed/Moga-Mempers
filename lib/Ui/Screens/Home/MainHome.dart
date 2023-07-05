import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:skycash/Datebase/TransactionsDio.dart';
import 'package:skycash/Model/General/MainCategory.dart';
import 'package:skycash/Ui/Utils/RoundedButton.dart';
import 'package:sqflite/sqflite.dart';
import 'package:http/http.dart' as http;
import '../../../Model/Response/ServicesResponse/PaymentResponse.dart';
import '../../../Repositry/ServicesRepositry.dart';
import '../../../Utils/Colors/GeneralColor.dart';
import '../../../Utils/Common.dart';
import '../../../Utils/Language/translation_strings.dart';
import '../../Utils/MainHeader.dart';
import '../../Utils/Progress.dart';
import '../../Utils/UtilsFunctions.dart';
import '../../Widgets/Home/MainCategoryTile.dart';
import '../Authoriation/Login.dart';

class MainHome extends StatefulWidget {
  @override
  _MainHome createState() => _MainHome();
}

class _MainHome extends State<MainHome> {
  @override
  void initState() {
    super.initState();
    getAllTransactions();
  }

  @override
  Widget build(BuildContext context) {
    double aspectRatio = 1.2;
    if (MediaQuery.of(context).size.height < 500) {
      aspectRatio = 1.0;
    }
    List<MainCategory> data = getMainCategories();

    return WillPopScope(
      onWillPop: () => _onWillPop(),
      child: Scaffold(
        backgroundColor: GeneralColor.white,
        body: Container(
          color: GeneralColor.white,
          child: Column(
            children: [
              MainHeader(),
              Container(
                margin: const EdgeInsets.fromLTRB(10, 0, 10, 0),
                child: MediaQuery.removePadding(
                  context: context,
                  removeTop: true,
                  child: GridView.builder(
                    physics: const NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemCount: data.length,
                    itemBuilder: (context, index) =>
                        MainCategoryTile(data[index]),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2, childAspectRatio: aspectRatio),
                  ),
                ),
              ),
              // Container(
              //   width: 250,
              //   child: RoundedButton("readElectricity", () async {
              //     var result = await Common.platform
              //         .invokeMethod('readElectricity')
              //         .then((value) {
              //       print(value["statusCode"]);
              //       print(value["cardId"]);
              //       print(value["cardData"]);
              //       print("message : " + value["message"]);
              //       switch (value["statusCode"]) {
              //         case 200:
              //           cardId = value["cardId"];
              //           cardData = value["cardData"];
              //           break;
              //
              //         default:
              //           UtilsFunctions.createToast(
              //               "message : " + value["message"]);
              //
              //           break;
              //       }
              //     }).catchError((onError) {
              //       print(onError);
              //     });
              //
              //     // await Common.platform.invokeMethod('writeElectricity', ["الشحنة","رقم الكارت","بيانات الكارت"]);
              //   }, GeneralColor.appColor, GeneralColor.white),
              // ),
              // SizedBox(
              //   height: 20,
              // ),
              // Container(
              //   width: 250,
              //   child: RoundedButton("writeElectricity", () async {
              //     // var result =
              //     await Common.platform.invokeMethod('writeElectricity',
              //         ["الشحنة", cardId, cardData]).then((value) {
              //       switch (value["statusCode"]) {
              //         case 100:
              //           UtilsFunctions.createToast("تمت العملية بنجاح");
              //           //handle print card
              //           break;
              //
              //         default:
              //           //call cancel method
              //           UtilsFunctions.createToast(
              //               "حدث خطأ اثناء كتابة الشحنة");
              //
              //           break;
              //       }
              //     }).catchError((onError) {
              //       print(onError);
              //     });
              //
              //     // await Common.platform.invokeMethod('writeElectricity', ["الشحنة","رقم الكارت","بيانات الكارت"]);
              //   }, GeneralColor.appColor, GeneralColor.white),
              // ),
              // Container(
              //   width: 250,
              //   child: RoundedButton("DataBase", () async {
              //     var database = await openDatabase('db.db');
              //     var items =
              //         await database.rawQuery('SELECT * FROM transactions');
              //     print(items);
              //    // insertIntoTransactionsDB("qw2e4re4", "dffdsf");
              //      deleteFromTransactionsDB("2");
              //   }, GeneralColor.appColor, GeneralColor.white),
              // ),
            ],
          ),
        ),
      ),
    );
  }

  List<MainCategory> getMainCategories() {
    List<MainCategory> list = [];
    list.add(MainCategory(
        name: Translations.of(context)!.services,
        img: "assets/images/creditcard.png"));
    list.add(MainCategory(
        name: Translations.of(context)!.reports,
        img: "assets/images/statistics.png"));
    list.add(MainCategory(
        name: Translations.of(context)!.sellersServices,
        img: "assets/images/users.png"));
    list.add(MainCategory(
        name: Translations.of(context)!.logout,
        img: "assets/images/logout.png"));
    return list;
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
              "هل انت متأكد من المغادرة",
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
            onPressed: () =>
                Platform.isAndroid ? SystemNavigator.pop() : exit(0),
            child: Text("نعم"),
          ),
        ],
      ),
    ));
  }

  getAllTransactions() async {
    Future.delayed(const Duration(milliseconds: 500), () async {
      Progress.show(context);
      var database = await openDatabase('db.db');
      var items = await database.rawQuery('SELECT * FROM transactions');
      print(items);
      items.forEach((element) {
        if (element["status"] == "PaySuccess" ||
            element["status"] == "Pending" ||
            element["status"] == "WriteFailed") {
          reversalCardEelectricity(element["transactionsId"]);
        } else {
          deleteFromTransactionsDB(element["ID"]);
        }
      });

      Progress.dismiss();
    });
  }

  reversalCardEelectricity(PaymentBillInfo) async {
    try {
      http.Response response =
          await reversalCardEelectricityApi(PaymentBillInfo);
      int statusCode = response.statusCode;

      if (statusCode == 200) {
        PaymentResponse paymentResponse =
            PaymentResponse.fromJson(json.decode(response.body));
        if (paymentResponse.code == 200) {
          insertIntoTransactionsDB(PaymentBillInfo, "CancelSuccess");
          deleteFromTransactionsDB(PaymentBillInfo);
        } else {
          insertIntoTransactionsDB(PaymentBillInfo, "CancelFailed");
          UtilsFunctions.createToast(paymentResponse.message!);
        }
      } else if (statusCode == 401) {
        insertIntoTransactionsDB(PaymentBillInfo, "CancelFailed");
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
        UtilsFunctions.createToast(statusCode.toString());
      }
    } catch (e) {
      insertIntoTransactionsDB(PaymentBillInfo, "CancelFailed");
      print("e" + e.toString());
      reversalCardEelectricity(PaymentBillInfo);
      // UtilsFunctions.createToast(Translations.of(context)!.errorPleaseTryAgain);
    }
  }
}
