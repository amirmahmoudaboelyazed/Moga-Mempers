import 'dart:convert';
import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';

// import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;
import 'package:marquee/marquee.dart';
import 'package:mogapayment/Datebase/TransactionsDio.dart';
import 'package:mogapayment/Model/General/MainCategory.dart';
import 'package:mogapayment/Ui/Screens/Home/PersonalProfile.dart';
import 'package:mogapayment/Ui/Screens/Settings/PrinterSettings.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite/sqflite.dart';
import 'dart:ui' as ui;
import '../../../Cubit/HomeCubit/HomeCubit.dart';
import '../../../Model/Body/AuthorizationBody/SpriteData.dart';
import '../../../Repositry/ServicesRepositry.dart';
import '../../../Utils/AppUrl.dart';
import '../../../Utils/Colors/GeneralColor.dart';
import '../../../Utils/Common.dart';
import '../../../Utils/FontSizeFile.dart';
import '../../../Utils/Language/translation_strings.dart';
import '../../Utils/MainHeader.dart';
import '../../Utils/ServicesProgress.dart';
import '../../Utils/UtilsFunctions.dart';
import '../../Widgets/Home/MainCategoryTile.dart';
import '../Authoriation/Login.dart';
import '../SellersServices/GoldenPoints/GoldenPoints.dart';
import 'Offers/OfferResponse.dart';
import 'Offers/OffersRepositry.dart';

class MainHome extends StatefulWidget {
  MainHome();

  @override
  _MainHome createState() => _MainHome();
}

class _MainHome extends State<MainHome> {
  OffersResponse? offersResponse;

  _MainHome();

  getOffersList() {
    getOffersApi().then((value) {
      setState(() {
        if (!mounted) return;
        offersResponse = value;
        images.clear();
        offersResponse!.data!.forEach((element) {
          element.imageFile!.forEach((e) {
            images.add(e.path!);
          });
        });
      });
    }).catchError((onError) {
      // getOffersList();
      // //print("onError: $onError");
    });
  }

  updateServiceList(context) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    // print('lastServiceListVersion:: ${prefs.getInt(Common.ServiceListVersion)}');
    isUpdate = prefs.getBool(Common.isNewServices) == null
        ? false
        : prefs.getBool(Common.isNewServices)!;
    Future.delayed(Duration(seconds: 1), () {
      if (!mounted) return;
      if (isUpdate) {
        int lastServiceId = prefs.getInt(Common.LastServiceID)!;
        Common.speak("services_update_wait");
        ServicesProgress.show(context);
        BlocProvider.of<HomeCubit>(context)
            .getPartialServices(context, lastServiceId.toString(), true);
      }
    });
  }

  Future<void> setPermissions() async {
    List<Permission> permissions = [
      Permission.bluetoothAdvertise,
      Permission.bluetoothConnect,
      Permission.bluetoothScan,
      Permission.audio,
    ];

    List<Permission> toRequest = [];

    for (var permission in permissions) {
      if (!await permission.isGranted) {
        toRequest.add(permission);
      }
    }

    if (toRequest.isNotEmpty) {
      await toRequest.request();
    }
  }

  int _current = 0;
  List<String> images = [];
  bool isUpdate = false;

  @override
  void initState() {
    super.initState();
    getIsGomlaCashMerchant();
    getPath();
    getAllTransactions();
    getOffersList();
    setPermissions();

    updateServiceList(context);
  }

  getPath() async {
    final appDir = await getApplicationDocumentsDirectory();
    setState(() {
      Common.path = appDir.path;
    });
  }

  void getIsGomlaCashMerchant() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      Common.IsGomlaCashMerchant = prefs.getBool("IsGomlaCashMerchant") ?? false;
    });



  }

  @override
  Widget build(BuildContext context) {
    // Common.mainHomeContext == null ? Common.mainHomeContext = context : null;
    // print(MediaQuery.of(context).textScaleFactor);
    double screenHeight = MediaQuery.of(context).size.height;
    double aspectRatio = .9;
    int itemsCount = 3;
    if (MediaQuery.of(context).size.height < 500) {
      aspectRatio = 1.2;
      itemsCount = 2;
    }
    List<MainCategory> data = getMainCategories();

    return WillPopScope(
      onWillPop: () => _onWillPop(),
      child: Scaffold(
        // backgroundColor: GeneralColor.wGrey,
        body: Container(
          // color: GeneralColor.white,
          child: Column(
            children: [
              MainHeader(isUpdate),
              SizedBox(
                height: 10,
              ),
              offersResponse == null
                  ? Padding(
                      padding: const EdgeInsets.only(bottom: 20),
                      child: Center(
                        child: CircularProgressIndicator(
                          color: GeneralColor.secondColor,
                        ),
                      ),
                    )
                  : offersResponse!.data!.isEmpty
                      ? SizedBox()
                      : SizedBox(
                          height: 30, child: ScrollingBanner(offersResponse!)),

              Expanded(
                child: Stack(
                  children: [
                    Positioned.fill(
                      child: Image.asset(
                        "assets/images/ttt.png",
                        fit: BoxFit.fill,
                      ),
                    ),
                    Positioned.fill(
                      child: Container(
                        color: Colors.white.withOpacity(0.9),
                      ),
                    ),
                    SingleChildScrollView(
                      child: Column(
                        children: [
                          Container(
                            child: Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 20),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  InkWell(
                                    onTap: () {
                                      Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                              builder: (context) =>
                                                  PersonalProfile()));
                                    },
                                    child: Image.asset(
                                      'assets/images/my_account.png',
                                      width: MediaQuery.of(context).size.width *
                                          .15,
                                      height:
                                          MediaQuery.of(context).size.height *
                                              .17,
                                    ),
                                  ),
                                  InkWell(
                                    onTap: () {
                                      moveToPrinterSettings();
                                    },
                                    child: Image.asset(
                                      'assets/images/app_settings.png',
                                      width: MediaQuery.of(context).size.width *
                                          .15,
                                      height:
                                          MediaQuery.of(context).size.height *
                                              .17,
                                    ),
                                  ),
                                  InkWell(
                                    onTap: () {
                                      Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                              builder: (context) =>
                                                  GoldenPoints()));
                                    },
                                    child: Image.asset(
                                      'assets/images/my_points.png',
                                      width: MediaQuery.of(context).size.width *
                                          .15,
                                      height:
                                          MediaQuery.of(context).size.height *
                                              .17,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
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
                                gridDelegate:
                                    SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: itemsCount,
                                  childAspectRatio: aspectRatio,
                                  mainAxisSpacing: 5,
                                  crossAxisSpacing: 5,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 5,
                          ),
                          Center(
                            child: Text(
                              Common.version,
                              style: TextStyle(
                                fontWeight: FontWeight.w700,
                                color: GeneralColor.secondColor,
                                fontSize: FontSizeFile.m_size,
                              ),
                            ),
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: FittedBox(
                                  fit: BoxFit.scaleDown,
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 8.0, horizontal: 10),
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
                    )
                  ],
                ),
              )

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
        name: Translations.of(context)!.favourite,
        img: "assets/images/favorite_services.png"));
    list.add(MainCategory(
        name: 'دفع بالكود', img: "assets/images/pay_with_code.png"));
    list.add(MainCategory(
        name: Translations.of(context)!.services,
        img: "assets/images/service_list.png"));

    list.add(MainCategory(
        name: Translations.of(context)!.sellersServices,
        img: "assets/images/my_services.png"));
    list.add(MainCategory(
        name: Translations.of(context)!.transferBalance,
        img: "assets/images/my_transactions.png"));
    list.add(
        MainCategory(name: 'تقاريري', img: "assets/images/my_reports.png"));
    return list;
  }

  moveToPrinterSettings() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String printer = prefs.getString(Common.PrinterType) ?? "mobiwire";
    Navigator.push(context,
        MaterialPageRoute(builder: (context) => PrinterSettings(printer)));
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
            onPressed: () {
              Common.speak("thanks").then((value) {
                Future.delayed(Duration(seconds: 2), () {
                  Platform.isAndroid ? SystemNavigator.pop() : exit(0);
                });
              });
            },
            child: Text("نعم"),
          ),
        ],
      ),
    ));
  }

  Future<void> getAllTransactions() async {
    await Future.delayed(const Duration(milliseconds: 500));

    final database = await openDatabase('db.db');
    final items = await database.rawQuery('SELECT * FROM transactions');

    for (var element in items) {
      final transactionId = element["transactionsId"];
      final type = element["type"];
      final status = element["status"];

      if (type == Common.Khales) {
        if ([
          "PaySuccess",
          "CancelFailed",
          "Pending",
          "PayFailed",
          "WriteFailed"
        ].contains(status)) {
          await reversalCardElectricity(transactionId);
        } else {
          await deleteFromTransactionsDB(transactionId);
        }
        // } else if (type == Common.Damen) {
        //   if (status == "WriteSuccess") {
        //     await reversalDamenCard(transactionId, true);
        //   } else if (status != "CancelSuccess") {
        //     await reversalDamenCard(transactionId, false);
        //   }
        //   await deleteFromTransactionsDB(transactionId);
      } else if (type == Common.Fawry) {
        if (["CancelFailed", "Pending", "PayFailed", "TimeOut", "WriteFailed"]
            .contains(status)) {
          await reversalCardElectricityFawry(transactionId);
        } else {
          await deleteFromTransactionsDB(transactionId);
        }
      }
    }
  }

  reversalCardElectricity(PaymentBillInfo) async {
    try {
      http.Response response =
          await reversalCardEelectricityApi(PaymentBillInfo);
      int statusCode = response.statusCode;

      if (statusCode == 200) {
        // Common.speak("retrieved_process");
        insertIntoTransactionsDB(
            PaymentBillInfo, "CancelSuccess", Common.Khales);
        // deleteFromTransactionsDB(PaymentBillInfo);
      } else if (statusCode == 401) {
        insertIntoTransactionsDB(
            PaymentBillInfo, "CancelFailed", Common.Khales);
        Common.logout();
        Navigator.pushAndRemoveUntil<dynamic>(
          context,
          MaterialPageRoute<dynamic>(
            builder: (BuildContext context) => Login(),
          ),
          (route) => false,
        );
      } else {
        insertIntoTransactionsDB(
            PaymentBillInfo, "CancelFailed", Common.Khales);
        UtilsFunctions.createToast(statusCode.toString());
      }
    } catch (e) {
      insertIntoTransactionsDB(PaymentBillInfo, "CancelFailed", Common.Khales);
    }
  }

  reversalDamenCard(PaymentBillInfo, bool chargeStatus) async {
    try {
      http.Response response =
          await reversalDamenCardApi(PaymentBillInfo, chargeStatus);
      int statusCode = response.statusCode;
      if (statusCode == 200) {
        // Common.speak("retrieved_process");
        deleteFromTransactionsDB(PaymentBillInfo);
        if (chargeStatus) {
          UtilsFunctions.createToast("تم كتابة الشحنة بنجاح");
        } else {}
      } else if (statusCode == 401) {
        // insertIntoTransactionsDB(PaymentBillInfo, "CancelFailed", "Gas");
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
        // insertIntoTransactionsDB(PaymentBillInfo, "CancelFailed", "Gas");
        UtilsFunctions.createToast("CancelFailed");
        UtilsFunctions.createToast(statusCode.toString());
        // Navigator.pushAndRemoveUntil<dynamic>(
        //   context,
        //   MaterialPageRoute<dynamic>(
        //     builder: (BuildContext context) => MainHome(),
        //   ),
        //   (route) => false,
        // );
      }
    } catch (e) {
      // insertIntoTransactionsDB(PaymentBillInfo, "CancelFailed", "Gas");
      UtilsFunctions.createToast("CancelFailed");
      // reversalDamenCard(PaymentBillInfo,chargeStatus);
      // UtilsFunctions.createToast(Translations.of(context)!.errorPleaseTryAgain);
    }
  }

  reversalCardElectricityFawry(PaymentBillInfo) async {
    try {
      http.Response response =
          await reversalCardElectricityFawryApi(PaymentBillInfo);
      int statusCode = response.statusCode;

      if (statusCode == 200) {
        // Common.speak("retrieved_process");
        insertIntoTransactionsDB(
            PaymentBillInfo, "CancelSuccess", Common.Fawry);
        // deleteFromTransactionsDB(PaymentBillInfo);
      } else if (statusCode == 401) {
        insertIntoTransactionsDB(PaymentBillInfo, "CancelFailed", Common.Fawry);
        Common.logout();
        Navigator.pushAndRemoveUntil<dynamic>(
          context,
          MaterialPageRoute<dynamic>(
            builder: (BuildContext context) => Login(),
          ),
          (route) => false,
        );
      } else {
        insertIntoTransactionsDB(PaymentBillInfo, "CancelFailed", Common.Fawry);
        UtilsFunctions.createToast(statusCode.toString());
      }
    } catch (e) {
      insertIntoTransactionsDB(PaymentBillInfo, "CancelFailed", Common.Fawry);
      // reversalCardElectricityFawry( PaymentBillInfo);
    }
  }
}

class ScrollingBanner extends StatelessWidget {
  final OffersResponse data;

  ScrollingBanner(this.data);

  @override
  Widget build(BuildContext context) {
    return Marquee(
      text: data.data![0].description ?? "",
      style: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w700,
        color: GeneralColor.secondColor,
      ),
      scrollAxis: Axis.horizontal,
      crossAxisAlignment: CrossAxisAlignment.center,

      /// المسافة الفاضية بين كل لفة
      blankSpace: 50.0,

      /// السرعة (كل ما قل الرقم = أنعم)
      velocity: 70.0,

      /// padding البداية
      startPadding: 20.0,

      /// بدون تسارع أو تباطؤ (أفضل سلاسة)
      accelerationDuration: Duration.zero,
      decelerationDuration: Duration.zero,

      /// منحنى خطي ثابت
      accelerationCurve: Curves.linear,
      decelerationCurve: Curves.linear,

      /// توقف بسيط بين كل لفة (اختياري)
      pauseAfterRound: Duration(milliseconds: 500),
    );
  }
}

class SpriteManager {
  static Future<void> init() async {
    await Future.wait([
      _loadSprites(),
      _loadJson(),
    ]);
  }

  static Future<void> _loadSprites() async {
    final spriteFiles = [
      'sprite_sheet_1.webp',
      'sprite_sheet_2.webp',
      'sprite_sheet_3.webp',
      'sprite_sheet_4.webp',
      'sprite_sheet_5.webp',
      'sprite_sheet_6.webp',
    ];

    for (final file in spriteFiles) {
      Common.sprites[file] = await _loadUiImage(
        'assets/images/$file',
      );
    }
  }

  static Future<void> _loadJson() async {
    final jsonString = await rootBundle.loadString(
      'assets/images/services_data.json',
    );

    final List data = json.decode(jsonString);

    Common.spriteMap = {
      for (final item in data) item['ServiceName']: SpriteData.fromJson(item),
    };
  }

  static Future<ui.Image> _loadUiImage(
    String path,
  ) async {
    final data = await rootBundle.load(path);

    final codec = await ui.instantiateImageCodec(
      data.buffer.asUint8List(),
    );

    final frame = await codec.getNextFrame();

    return frame.image;
  }
}
