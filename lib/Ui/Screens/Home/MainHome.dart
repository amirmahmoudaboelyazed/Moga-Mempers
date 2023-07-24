import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:permission_handler/permission_handler.dart';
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
  setPermissions() async {
    final Permission bluetoothPermission = Permission.bluetoothAdvertise;
    final Permission bluetooth = Permission.bluetoothConnect;
    final Permission bluetoothScan = Permission.bluetoothScan;
    await bluetoothPermission.request();
    await bluetooth.request();
    await bluetoothScan.request();
  }

  @override
  void initState() {
    super.initState();
    getAllTransactions();
    setPermissions();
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
              //   child: RoundedButton("writeElectricity", () async {
              //     var result = await Common.platform
              //         .invokeMethod('writeElectricityPAX')
              //         .then((value) {
              //       print(value["statusCode"]);
              //       switch (value["statusCode"]) {
              //         case 100:
              //           insertIntoTransactionsDB("hgjjkhgjkj=", "kmlnk");
              //           UtilsFunctions.createToast("WriteSuccess");
              //           UtilsFunctions.createToast("تمت العملية بنجاح");
              //           // Navigator.pushReplacement(
              //           // context,
              //           // MaterialPageRoute(
              //           // builder: (context) => PaymentDetails(
              //           // serviceID, serviceName, paymentResponse.data!)));
              //           break;
              //       }
              //     }).catchError((onError) {
              //       print(onError);
              //     });
              //
              //     // await Common.platform.invokeMethod('writeElectricity', ["الشحنة","رقم الكارت","بيانات الكارت"]);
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
      print(items.toString());

      items.forEach((element) {
        if (element["status"] == "PaySuccess" ||
            element["status"] == "Pending" ||
            element["status"] == "WriteFailed") {
          reversalCardEelectricity(element["transactionsId"]);
        } else {
          deleteFromTransactionsDB(element["ID"]);
        }
      });
      print(items.length);

      Progress.dismiss();
    });
  }

  reversalCardEelectricity(PaymentBillInfo) async {
    try {
      http.Response response =
          await reversalCardEelectricityApi(PaymentBillInfo);
      int statusCode = response.statusCode;

      if (statusCode == 200) {
        insertIntoTransactionsDB(PaymentBillInfo, "CancelSuccess");
        deleteFromTransactionsDB(PaymentBillInfo);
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
