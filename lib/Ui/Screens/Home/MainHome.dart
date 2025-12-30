import 'dart:io';

import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;
import 'package:marquee/marquee.dart';
import 'package:mogapayment/Datebase/TransactionsDio.dart';
import 'package:mogapayment/Model/General/MainCategory.dart';
import 'package:mogapayment/Ui/Screens/Home/PersonalProfile.dart';
import 'package:mogapayment/Ui/Screens/Settings/PrinterSettings.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite/sqflite.dart';

import '../../../Cubit/HomeCubit/HomeCubit.dart';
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
        offersResponse = value;
        offersResponse!.data!.forEach((element) {
          element.imageFile!.forEach((e) {
            images.add(e.path!);
          });
        });
      });
    }).catchError((onError) {
      // getOffersList();
      print("onError: $onError");
    });
  }

  updateServiceList(context) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    print('lastServiceListVersion:: ${prefs.getInt(Common.ServiceListVersion)}');
    isUpdate=prefs.getBool(Common.isNewServices) == null ? false : prefs.getBool(Common.isNewServices)!;
    Future.delayed(Duration(seconds: 1), ()  {

      if (isUpdate) {
        int lastServiceId=prefs.getInt(Common.LastServiceID)! ;
        Common.speak("services_update_wait");
        ServicesProgress.show(context);
        BlocProvider.of<HomeCubit>(context).getPartialServices(
            context, lastServiceId.toString(), true);
      }
    });

  }

  setPermissions() async {
    final Permission bluetoothPermission = Permission.bluetoothAdvertise;
    final Permission bluetooth = Permission.bluetoothConnect;
    final Permission bluetoothScan = Permission.bluetoothScan;
    final Permission audio = Permission.audio;
    await bluetoothPermission.request();
    await bluetooth.request();
    await bluetoothScan.request();
    await audio.request();
  }

  int _current = 0;
  List<String> images = [];
  CarouselController controller = CarouselController();
  bool isUpdate=false;

  Widget _imageView(String image) {
    return Padding(
      padding: const EdgeInsets.only(left: 10, right: 10),
      child: ClipRRect(
        clipBehavior: Clip.antiAlias,
        borderRadius: BorderRadius.circular(8),
        child: Image.network("https://${AppUrl.AppDomain}${image}",
            fit: BoxFit.fill),
      ),
    );
  }

  // Function to run isolate and receive data

  @override
  void initState() {
    super.initState();
    getAllTransactions();
    getOffersList();
    setPermissions();
    getSerial();
    updateServiceList(context);

  }

  void getSerial()async
  {
    var machineSerial=await Common.getMachineSerial();
    print('machineSerial:: $machineSerial');
  }

  @override
  Widget build(BuildContext context) {
    // Common.mainHomeContext == null ? Common.mainHomeContext = context : null;

    double screenHeight = MediaQuery.of(context).size.height;
    double aspectRatio =.9;
    int itemsCount=3;
    if (MediaQuery.of(context).size.height < 500) {
      aspectRatio = 1.2;
      itemsCount=2;
    }
    List<MainCategory> data = getMainCategories();

    return WillPopScope(
      onWillPop: () => _onWillPop(),
      child: Scaffold(
        // backgroundColor: GeneralColor.wGrey,
        body: Container(
          // color: GeneralColor.white,
          child: SingleChildScrollView(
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
                    height:30,
                    child: ScrollingBanner(offersResponse!)),

                /*   Padding(
                            padding: const EdgeInsets.only(bottom: 20),
                            child: Column(
                              children: [
                                CarouselSlider(
                                  carouselController: controller,
                                  options: CarouselOptions(
                                      height: 100.0,
                                      autoPlay: true,
                                      aspectRatio: 16 / 9,
                                      viewportFraction: 0.9,
                                      initialPage: 0,
                                      enableInfiniteScroll: true,
                                      reverse: false,
                                      autoPlayInterval: Duration(seconds: 4),
                                      autoPlayAnimationDuration:
                                          Duration(milliseconds: 4000),
                                      autoPlayCurve: Curves.fastOutSlowIn,
                                      enlargeCenterPage: true,
                                      enlargeFactor: 0.3,
                                      scrollDirection: Axis.horizontal,
                                      onPageChanged: (val, _) {
                                        setState(() {
                                          _current = val;
                                        });
                                      }),
                                  items: images.map((i) {
                                    return Builder(
                                      builder: (BuildContext context) {
                                        return Container(
                                            width: MediaQuery.of(context)
                                                .size
                                                .width,
                                            child: _imageView(i));
                                      },
                                    );
                                  }).toList(),
                                ),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: images.map(
                                    (image) {
                                      int index = images.indexOf(image);
                                      return Container(
                                        width: _current == index ? 10.0 : 8.0,
                                        height: _current == index ? 10.0 : 8.0,
                                        margin: EdgeInsets.symmetric(
                                            vertical: 10.0, horizontal: 2.0),
                                        decoration: BoxDecoration(
                                            shape: BoxShape.circle,
                                            color: _current == index
                                                ? GeneralColor.appColor
                                                : Color.fromRGBO(0, 0, 0, 0.3)),
                                      );
                                    },
                                  ).toList(), // this was the part the I had to add
                                ),
                              ],
                            ),
                          ),*/

               Stack(
                 children: [
                   Positioned.fill(
                     child: Image.asset(
                       "assets/images/login_background.jpg", // غير المسار حسب الصورة
                       fit: BoxFit.cover,
                     ),
                   ),
                   Positioned.fill(
                     child: Container(
                       color: Colors.white.withOpacity(0.9), // شيلها لو مش محتاج
                     ),
                   ),
                   Column(
                     children: [
                       Container(

                         child: Padding(
                           padding: const EdgeInsets.symmetric(horizontal: 20),
                           child: Row(
                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
                             children: [

                               InkWell(
                                 onTap: (){
                                   Navigator.push(context,
                                       MaterialPageRoute(builder: (context) => PersonalProfile()));

                                 },
                                 child: Image.asset(
                                   'assets/images/my_account.png',
                                   width: MediaQuery.of(context).size.width*.15,
                                   height: MediaQuery.of(context).size.height*.17,
                                 ),
                               ),

                               InkWell(
                                 onTap: (){
                                   moveToPrinterSettings();

                                 },
                                 child: Image.asset(
                                   'assets/images/app_settings.png',
                                   width: MediaQuery.of(context).size.width*.15,
                                   height: MediaQuery.of(context).size.height*.17,
                                 ),
                               ),

                               InkWell(
                                 onTap: (){
                                   Navigator.push(context,
                                       MaterialPageRoute(builder: (context) => GoldenPoints()));
                                 },
                                 child: Image.asset(
                                   'assets/images/my_points.png',
                                   width: MediaQuery.of(context).size.width*.15,
                                   height: MediaQuery.of(context).size.height*.17,
                                 ),
                               ),

                             ],),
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
                             gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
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
                   )


                   /* InkWell(
                    child: Container(
                        width: MediaQuery.of(context).size.width / 2 + 10,
                        decoration: BoxDecoration(
                          color: Colors.green,
                          border: Border.all(width: 2, color: Colors.green),
                          borderRadius: BorderRadius.circular(15.0),
                        ),
                        margin: const EdgeInsets.fromLTRB(5, 0, 5, 5),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 5),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Container(
                                  margin: const EdgeInsets.fromLTRB(5, 0, 5, 5),
                                  child: Text(
                                    Translations.of(context)!.updateApp,
                                    textAlign: TextAlign.center,
                                    overflow: TextOverflow.visible,
                                    style: TextStyle(
                                        color: Colors.white,
                                        fontSize: FontSizeFile.xs_size,
                                        fontWeight: FontWeight.w700),
                                  ),
                                ),
                              ),
                              Container(
                                margin:
                                    const EdgeInsets.symmetric(horizontal: 10),
                                child: Center(
                                  child: Image.asset(
                                    "assets/images/update.png",
                                    height: 40.0,
                                    width: 40.0,
                                    fit: BoxFit.fill,
                                    // color: Colors.red,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        )),
                    onTap: () async {
                      // DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
                      // AndroidDeviceInfo androidInfo =
                      //     await deviceInfo.androidInfo;
                      // String type = androidInfo.brand;
                      // print(type);
                      // await Common.platform.invokeMethod('update' + type, []);
                      Navigator.pushReplacement(
                          context,MaterialPageRoute(
                          builder: (context) => RadioButtonListExample()));
                    }),
                SizedBox(
                  height: 10,
                ),*/
                   /*InkWell(
                    child: Container(
                        width: MediaQuery.of(context).size.width/2 ,
                        decoration: BoxDecoration(
                          border: Border.all(
                              width: 2, color: GeneralColor.red),
                          borderRadius: BorderRadius.circular(15.0),
                        ),
                        margin: const EdgeInsets.fromLTRB(5, 0, 5, 5),
                        child: Container(
                          padding: const EdgeInsets.fromLTRB(0, 5, 0, 5),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Container(
                                  margin: const EdgeInsets.fromLTRB(5, 0, 5, 5),
                                  child: Text(
                                    Translations.of(context)!.logout,
                                    textAlign: TextAlign.center,
                                    overflow: TextOverflow.visible,
                                    style: TextStyle(
                                        color: Colors.red,
                                        fontSize: FontSizeFile.xs_size,
                                        fontWeight: FontWeight.w700),
                                  ),
                                ),
                              ),
                              Container(
                                margin: const EdgeInsets.fromLTRB(5, 10, 0, 5),
                                child: Center(
                                  child: Image.asset(
                                    "assets/images/logout_icon.png",
                                    height: 30.0,
                                    width: 30.0,
                                    fit: BoxFit.fill,
                                    // color: Colors.red,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        )),
                    onTap: () {
                      Common.speak("thanks");
                      Common.logout();
                      Navigator.pushAndRemoveUntil<dynamic>(
                        context,
                        MaterialPageRoute<dynamic>(
                          builder: (BuildContext context) => Login(),
                        ),
                        (route) =>
                            false, //if you want to disable back feature set to false
                      );
                    }),*/


                 ],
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
      ),
    );
  }

  List<MainCategory> getMainCategories() {
    List<MainCategory> list = [];
    list.add(MainCategory(
        name: Translations.of(context)!.favourite,
        img: "assets/images/favorite_services.png"));
    list.add(MainCategory(
        name: 'دفع بالكود',
        img: "assets/images/pay_with_code.png"));
    list.add(MainCategory(
        name: Translations.of(context)!.services,
        img: "assets/images/service_list.png"));

    list.add(MainCategory(
        name: Translations.of(context)!.sellersServices,
        img: "assets/images/my_services.png"));
    list.add(MainCategory(
        name: Translations.of(context)!.transferBalance,
        img: "assets/images/my_transactions.png"));
    list.add(MainCategory(
        name: 'تقاريري',
        img: "assets/images/my_reports.png"));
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

  getAllTransactions() async {
    Future.delayed(const Duration(milliseconds: 500), () async {
      // Progress.show(context);
      var database = await openDatabase('db.db');
      var items = await database.rawQuery('SELECT * FROM transactions');
      items.forEach((element) {
        if (element["type"] == Common.Khales) {
          if (element["status"] == "PaySuccess" ||
              element["status"] == "CancelFailed" ||
              element["status"] == "Pending" ||
              element["status"] == "PayFailed" ||
              element["status"] == "WriteFailed") {
            reversalCardElectricity(element["transactionsId"]);
          } else {
            deleteFromTransactionsDB(element["transactionsId"]);
          }
        } else if (element["type"] == Common.Damen){
          if (element["status"] == "WriteSuccess") {
            reversalDamenCard(element["transactionsId"], true);
          } else if (element["status"] != "CancelSuccess") {
            reversalDamenCard(element["transactionsId"], false);
          }
          deleteFromTransactionsDB(element["transactionsId"]);
        }else if (element["type"] == Common.Fawry){
          // element["status"] == "PaySuccess" ||
          // element["status"] == "PayFailed" ||
          // element["status"] == "TimeOut" ||
          if (
              element["status"] == "CancelFailed" ||
              element["status"] == "Pending" ||
              element["status"] == "PayFailed" ||
              element["status"] == "TimeOut" ||
              element["status"] == "WriteFailed") {
            reversalCardElectricityFawry(element["transactionsId"]);
          } else {
            deleteFromTransactionsDB(element["transactionsId"]);
          }
        }
      });

    });
  }

  reversalCardElectricity(PaymentBillInfo) async {
    try {

      http.Response response =
          await reversalCardEelectricityApi(PaymentBillInfo);
      int statusCode = response.statusCode;

      if (statusCode == 200) {
        Common.speak("retrieved_process");
        insertIntoTransactionsDB(PaymentBillInfo, "CancelSuccess", Common.Khales);
        // deleteFromTransactionsDB(PaymentBillInfo);
      } else if (statusCode == 401) {
        insertIntoTransactionsDB(PaymentBillInfo, "CancelFailed", Common.Khales);
        Common.logout();
        Navigator.pushAndRemoveUntil<dynamic>(
          context,
          MaterialPageRoute<dynamic>(
            builder: (BuildContext context) => Login(),
          ),
          (route) => false,
        );
      } else {
        insertIntoTransactionsDB(PaymentBillInfo, "CancelFailed", Common.Khales);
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
        Common.speak("retrieved_process");
        deleteFromTransactionsDB(PaymentBillInfo);
        if (chargeStatus) {
          UtilsFunctions.createToast("تم كتابة الشحنة بنجاح");
        } else {
        }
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
      reversalDamenCard(PaymentBillInfo,chargeStatus);
      // UtilsFunctions.createToast(Translations.of(context)!.errorPleaseTryAgain);
    }
  }

  reversalCardElectricityFawry(PaymentBillInfo) async {
    try {

      http.Response response =
      await reversalCardElectricityFawryApi(PaymentBillInfo);
      int statusCode = response.statusCode;

      if (statusCode == 200) {
        Common.speak("retrieved_process");
        insertIntoTransactionsDB(PaymentBillInfo, "CancelSuccess", Common.Fawry);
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
      reversalCardElectricityFawry( PaymentBillInfo);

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