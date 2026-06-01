import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;

// import 'package:bluetooth_thermal_printer/bluetooth_thermal_printer.dart';
import 'package:device_info_plus/device_info_plus.dart';

// import 'package:esc_pos_utils/esc_pos_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image/image.dart' as im;
import 'package:mogapayment/Model/General/DetailsPayModel.dart';
import 'package:mogapayment/Model/Response/ReportsResponse/PrintResponse.dart';
import 'package:mogapayment/Ui/Utils/AppBarCustom.dart';
import 'package:mogapayment/Ui/Utils/UtilsFunctions.dart';
import 'package:mogapayment/Ui/Widgets/Services/DetailsPayTile.dart';
import 'package:mogapayment/Utils/Colors/GeneralColor.dart';
import 'package:mogapayment/Utils/Common.dart';
import 'package:mogapayment/Utils/FontSizeFile.dart';
import 'package:mogapayment/Utils/Language/translation_strings.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:printerpay/printerpay.dart';
import 'package:screenshot/screenshot.dart';
import 'package:share_plus/share_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../Cubit/ServicesCubit/ServicesCubit.dart';
import '../../../../Model/Body/ReportsBody/PrintBody.dart';
import '../../../Utils/Progress.dart';
import '../../Home/MainHome.dart';
import '../../SellersServices/Tickets/AddTicket.dart';

class CreditMovementsReportDetails extends StatefulWidget {
  PrintResponseData data;
  final String title;

  CreditMovementsReportDetails(this.data, this.title);

  @override
  _CreditMovementsReportDetails createState() =>
      _CreditMovementsReportDetails(data);
}

class _CreditMovementsReportDetails
    extends State<CreditMovementsReportDetails> {
  PrintResponseData data;
  List? availableBluetoothDevices = [];
  ScreenshotController screenshotController = ScreenshotController();
  ScreenshotController screenshotShareController = ScreenshotController();
  Uint8List? _imageFile;
  bool connected = false;

  _CreditMovementsReportDetails(this.data);

  final GlobalKey _key = GlobalKey();
  PrinterPay printer = PrinterPay();
  Future<void> _printToBluetooth() async {

    List<List<String>> printCardList = [];
    List<String> printList = [];
    // SharedPreferences _prefs = await SharedPreferences.getInstance();
    // String mac = _prefs.getString("MacAddress") ?? "";
    //
    // print(mac);
    //
    // mac.isNotEmpty ? printList.add("/macAddress/" + mac.split("#")[1]) : null;

    ByteData data1 = await rootBundle.load("assets/images/blackLogo.png");
    List<int> bytes = data1.buffer.asUint8List();
    String base64Image = base64Encode(bytes);
    printList.add("/logoBase64/" + base64Image);

    List<DetailsPayModel> list = getListDetailsPay(true);

    printList.add("/header/" + data.serviceName!);
    printList
        .add("${Translations.of(context)!.serviceCode} : ${data.serviceId}");

    // printList.add("/line/");

    for (int i = 0; i < list.length; i++) {
      if (list[i].key == "كود الشحن") {
        printList.add(list[i].key!);
        printList.add("/chargeCard/" +
            " ${list[i].value!.replaceAllMapped(RegExp(r".{4}"), (match) => "${match.group(0)}-").endsWith("-") ? list[i].value!.replaceAllMapped(RegExp(r".{4}"), (match) => "${match.group(0)}-").substring(0, list[i].value!.replaceAllMapped(RegExp(r".{4}"), (match) => "${match.group(0)}-").length - 1) : list[i].value!.replaceAllMapped(RegExp(r".{4}"), (match) => "${match.group(0)}-")}");
      } else if (list[i].key == "العمولة") {
      } else if (list[i].value!.contains("الاسم")) {
        printList.add("${list[i].value}");
      } else if (list[i].key == "--") {
        printList.add("/line/");
      } else if (list[i].isSeperator == true) {
        // printList.add("/line/");
      } else {
        printList.add("${list[i].key} : ${list[i].value}");
      }
    }
    // data.refNumber!.isEmpty
    //     ? null
    //     : printList
    //         .add("${Translations.of(context)!.refNumber} : ${data.refNumber}");
    // printList.add("/line/");
    printList.add("/center/" + "عمليه دفع ناجحه");
    printList.add("/line/");

    // data.refNumber!.isEmpty ? null : printList.add("/line/");

    data.descriptionAr!.isEmpty ? null : printList.add(data.descriptionAr!);
    // printList.add("/line/");
    printList.add("/center/" + "Powered by " + data.poweredByAr!);
    printCardList.add(printList);


      printer.printByAndroid(printCardList);
  }



  Future<void> _printToPos() async {
    DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
    AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
    String s1 = "";
    String s2 = "";
    String type = androidInfo.brand;
    print(type);
    UtilsFunctions.createToast(type);
    List<DetailsPayModel> list = getListDetailsPay(true);
    List<List<String>> printCardList = [];
    List<String> printList = [];

    printList.add("/header/" + data.serviceName!);
    printList
        .add("${Translations.of(context)!.serviceCode} : ${data.serviceId}");

    // printList.add("/line/");

    for (int i = 0; i < list.length; i++) {
      if (list[i].key == "كود الشحن") {
        printList.add(list[i].key!);
        printList.add("/chargeCard/" +
            " ${list[i].value!.replaceAllMapped(RegExp(r".{4}"), (match) => "${match.group(0)}-").endsWith("-") ? list[i].value!.replaceAllMapped(RegExp(r".{4}"), (match) => "${match.group(0)}-").substring(0, list[i].value!.replaceAllMapped(RegExp(r".{4}"), (match) => "${match.group(0)}-").length - 1) : list[i].value!.replaceAllMapped(RegExp(r".{4}"), (match) => "${match.group(0)}-")}");
      } else if (list[i].key == "العمولة") {
      } else if (list[i].value!.contains("الاسم")) {
        printList.add("${list[i].value}");
      } else if (list[i].key == "--") {
        printList.add("/line/");
      } else if (list[i].isSeperator == true) {
        // printList.add("/line/");
      } else {
        printList.add("${list[i].key} : ${list[i].value}");
      }
    }
    // data.refNumber!.isEmpty
    //     ? null
    //     : printList
    //         .add("${Translations.of(context)!.refNumber} : ${data.refNumber}");
    // printList.add("/line/");
    printList.add("/center/" + "عمليه دفع ناجحه");
    printList.add("/line/");

    // data.refNumber!.isEmpty ? null : printList.add("/line/");

    data.descriptionAr!.isEmpty ? null : printList.add(data.descriptionAr!);
    // printList.add("/line/");
    printList.add("/center/" + "Powered by " + data.poweredByAr!);

    // data.QRCodeValue == null || data.QRCodeValue!.isEmpty
    //     ? null
    //     : await Common.toQrImageData(data.QRCodeValue.toString())
    //         .then((value) async {
    //         printList.add("/base64Qr/" + value);
    //       });

    printCardList.add(printList);

    // for (int i = 0; i < 2; i++) {
    //   printList=[];
    //   printList.add("/header/" + data.serviceName!);
    //
    //   for (int i = 0; i < list.length; i++) {
    //     if (list[i].key == "كود الشحن") {
    //       printList.add(list[i].key!);
    //       printList.add("/chargeCard/" +
    //           " ${list[i].value!.replaceAllMapped(RegExp(r".{4}"), (match) => "${match.group(0)}-").endsWith("-") ? list[i].value!.replaceAllMapped(RegExp(r".{4}"), (match) => "${match.group(0)}-").substring(0, list[i].value!.replaceAllMapped(RegExp(r".{4}"), (match) => "${match.group(0)}-").length - 1) : list[i].value!.replaceAllMapped(RegExp(r".{4}"), (match) => "${match.group(0)}-")}");
    //     } else if (list[i].key == "العمولة") {
    //     } else if (list[i].value!.contains("الاسم")) {
    //       printList.add("${list[i].value}");
    //     } else if (list[i].isSeperator == true) {
    //       printList.add("/line/");
    //     } else {
    //       printList.add("${list[i].key} : ${list[i].value}");
    //     }
    //   }
    //   printList.add(
    //     "${Translations.of(context)!.date} : ${data.date!}",
    //   );
    //   printList.add(
    //     "${Translations.of(context)!.time} : ${data.time!}",
    //   );
    //   printList.add("/line/");
    //   if (data.descriptionAr!.length <= 25) {
    //     printList.add("/center/" + data.descriptionAr!);
    //   } else {
    //     for (int x = 0; x < data.descriptionAr!.length; x++) {
    //       if (x >= 25 && data.descriptionAr!.substring(0, x).endsWith(" ")) {
    //         s1 = data.descriptionAr!.substring(0, x);
    //         s2 = data.descriptionAr!.substring(x);
    //         printList.add("/center/" + s1);
    //         printList.add("/center/" + s2);
    //         break;
    //       }
    //     }
    //   }
    //   s1.isEmpty ? printList.add("/center/" + data.descriptionAr!) : null;
    //   printList.add("/line/");
    //   printList.add("/center/" + "Powered by " + data.poweredByAr!);
    //   printCardList.add(printList);
    // }

    await Common.platform.invokeMethod(Common.Print + type, printCardList);
  }

  Future<void> _printToElecPos() async {
    DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
    AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
    String s1 = "";
    String s2 = "";
    String type = androidInfo.brand;
    print(type);
    UtilsFunctions.createToast(type);
    List<DetailsPayModel> list = getListDetailsPay(true);
    List<List<String>> printCardList = [];
    List<String> printList = [];

    printList.add("/header/" + data.serviceName!);
    printList.add("/line/");
    printList.add("${"رقم المرجعي"} :");
    printList.add(data.refNumber.toString());
    printList
        .add("${Translations.of(context)!.operNumber} : ${data.transactionId}");
    printList.add("${"رقم التاجر"} : ${data.userCode}");
    printList.add(
      "${"توقيت العملية"} : ${data.date!} ${data.time!}",
    );
    printList.add("/line/");
    printList.add("/center/" + "معلومات اضافية");
    if (data.printServiceDetailes != null &&
        data.printServiceDetailes!.isNotEmpty) {
      for (int i = 0; i < data.printServiceDetailes!.length; i++) {
        if (!data.printServiceDetailes!.elementAt(i).isSeperator!) {
          if (data.printServiceDetailes!
                  .elementAt(i)
                  .key!
                  .contains("اقل قيمة") ||
              data.printServiceDetailes!
                  .elementAt(i)
                  .key!
                  .contains("اقصى قيمة")) {
          } else {
            printList.add(
                "${data.printServiceDetailes!.elementAt(i).key} : ${data.printServiceDetailes!.elementAt(i).value}");
          }
        }
      }
    }
    printList.add("${"مبلغ الفاتورة"} : ${data.amount!}");
    printList.add("${"مصاريف الخدمة"} : ${data.serviceCost!}");
    printList.add("${"صافي الشحن"} : ${data.amount!}");
    printList.add("${"المبلغ الكلي"} : ${data.amount! + data.serviceCost!}");
    printList.add("/line/");
    if (data.descriptionAr!.length <= 25) {
      // printList.add("/center/" + data.descriptionAr!);
    } else {
      for (int x = 0; x < data.descriptionAr!.length; x++) {
        if (x >= 25 && data.descriptionAr!.substring(0, x).endsWith(" ")) {
          s1 = data.descriptionAr!.substring(0, x);
          s2 = data.descriptionAr!.substring(x);
          printList.add("/center/" + s1);
          printList.add("/center/" + s2);
          break;
        }
      }
    }
    s1.isEmpty ? printList.add("/center/" + data.descriptionAr!) : null;

    printList.add("/line/");
    printList.add("/center/" + "Powered by " + data.poweredByAr!);
    printCardList.add(printList);
    data.qrCodeValue == null || data.qrCodeValue!.isEmpty
        ? null
        : await Common.toQrImageData(data.qrCodeValue.toString())
            .then((value) async {
            printList.add("/base64Qr/" + value);
          });
    await Common.platform.invokeMethod(Common.Print + type, printCardList);
  }

  Future<void> _printToGasPos() async {
    DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
    AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
    String s1 = "";
    String s2 = "";
    String discounts = "";
    String pensions = "";
    String payment = "";
    double chargeNetValue = 0;
    String type = androidInfo.brand;
    print(type);
    List<List<String>> printCardList = [];
    List<String> printList = [];
    printList.add("/center/" + "كود التاجر: ${data.userCode}");
    printList.add("/line/");
    printList.add("/center/" + "عملية ناحجة");
    printList.add("نوع العملية: " + "${data.serviceName}");
    printList.add("/line/");
    printList.add("/center/" + "بيانات اضافية");
    if (data.printServiceDetailes != null &&
        data.printServiceDetailes!.isNotEmpty) {
      for (int i = 0; i < data.printServiceDetailes!.length; i++) {
        if (!data.printServiceDetailes!.elementAt(i).isSeperator!) {
          printList.add(
              "${data.printServiceDetailes!.elementAt(i).key} : ${data.printServiceDetailes!.elementAt(i).value}");
          if (data.printServiceDetailes!
              .elementAt(i)
              .key!
              .contains("الخصومات")) {
            discounts = data.printServiceDetailes!.elementAt(i).value!;
          } else {
            discounts = "0.0";
          }
          if (data.printServiceDetailes!
              .elementAt(i)
              .key!
              .contains("الدفعات")) {
            payment = data.printServiceDetailes!.elementAt(i).value!;
          } else {
            payment = "0.0";
          }
          if (data.printServiceDetailes!
              .elementAt(i)
              .key!
              .contains("الغرامات")) {
            pensions = data.printServiceDetailes!.elementAt(i).value!;
          } else {
            pensions = "0.0";
          }
        }
      }
    }

    chargeNetValue = data.amount! -
        double.parse(discounts) -
        double.parse(pensions) +
        double.parse(payment);
    printList.add("/line/");
    printList.add(
        "${Translations.of(context)!.refNumber} : ${data.refNumber.toString()}");
    printList.add(
      "${"التوقيت"} : ${data.date!} ${data.time!}",
    );
    printList.add("/line/");
    printList
        .add("${Translations.of(context)!.operNumber} : ${data.transactionId}");
    printList.add("${"صافي رصيد الكارت"} : ${chargeNetValue}");

    printList.add("/line/");
    printList.add("${"قيمة الشحن"} : ${data.amount!}");
    printList.add("${"تكلفة الخدمة"} : ${data.serviceCost!}");
    printList.add("${"المبلغ الكلي"} : ${data.amount! + data.serviceCost!}");

    /* printList.add("/line/");
    if (data.descriptionAr!.length <= 25) {
      printList.add("/center/" + data.descriptionAr!);
    } else {
      for (int x = 0; x < data.descriptionAr!.length; x++) {
        if (x >= 25 &&
            data.descriptionAr!.substring(0, x).endsWith(" ")) {
          s1 = data.descriptionAr!.substring(0, x);
          s2 = data.descriptionAr!.substring(x);
          printList.add("/center/" + s1);
          printList.add("/center/" + s2);
          break;
        }
      }
    }
    s1.isEmpty
        ? printList.add("/center/" + data.descriptionAr!)
        : null;*/

    if (data.descriptionAr!.isNotEmpty) {
      printList.add("/line/");
      printList.add("/center/" + data.descriptionAr!);
    }
    printList.add("/line/");
    printList.add(
        "/Network/" + "عند البطء في الشبكات قد يستغرق تنفيذ العملية 24 ساعة");

    printList.add("/center/" + "Powered by " + data.poweredByAr!);

    /* data.QRCodeValue == null ||  data.QRCodeValue!.isEmpty
        ? null
        : await Common.toQrImageData(
        data.QRCodeValue.toString())
        .then((value) async {
      printList.add("/base64Qr/" + value);
    });*/

    printCardList.add(printList);
    await Common.platform.invokeMethod(Common.Print + type, printCardList);
  }

  Future<bool> isMobile() async {
    var type = await Common.getMachineType();

    if (type.contains("Verifone") ||
        type.contains("SUNMI") ||
        type.contains("PAX") ||
        type.contains("qcom") ||
        type.contains("MobiWire") ||
        type.contains("Ciontek")) {
      return false;
    } else {
      return true;
    }
  }

  @override
  Widget build(BuildContext context) {
    List<DetailsPayModel> listPrint = getListDetailsPay(true);
    MediaQueryData mediaQuery = MediaQuery.of(context);
    double marginTop = mediaQuery.padding.top;
    double screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: GeneralColor.white,
      body: Column(
        children: [
          Container(
            margin: EdgeInsets.fromLTRB(0, marginTop, 0, 10),
            child: AppBarCustom(
              widget.title,
              () {
                // Navigator.push(context,
                //     MaterialPageRoute(builder: (context) => BillsReports()));
                Navigator.pop(context);
              },
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              physics: const ClampingScrollPhysics(),
              child: Column(
                children: [
                  Image.asset(
                    'assets/images/app_logo.png',
                    height: 100,
                    width: 200,
                  ),
                  Container(
                    margin: const EdgeInsets.fromLTRB(15, 0, 15, 15),
                    child: showDetails(),
                  ),
                  Text(
                    "Powered by ${data.poweredByAr!}",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        color: GeneralColor.black,
                        fontWeight: FontWeight.w700,
                        fontSize: FontSizeFile.s_size),
                  ),
                  !data.isReprintDisabled!
                      ? Container(
                          margin: const EdgeInsets.fromLTRB(15, 10, 15, 0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              InkWell(
                                child: Container(
                                  height: 45,
                                  width: (screenWidth / 3) - 30,
                                  decoration: BoxDecoration(
                                    color: GeneralColor.appColor,
                                    borderRadius: BorderRadius.circular(10.0),
                                  ),
                                  child: Material(
                                    color: Colors.transparent,
                                    child: InkWell(
                                      onTap: () async {
                                        if (data.isReprintDisabled!) {
                                          UtilsFunctions.createToast(
                                              'غير مسموح بطباعة هذه العملية');
                                        } else {
                                          var type =
                                              await Common.getMachineType();
                                          if (type.contains('MobiWire')) {
                                            _printToPos();
                                          } else {
                                            bool mobile = await isMobile();
                                            if (mobile) {
                                              _printToBluetooth();
                                            } else {
                                              _getPrintDetails(
                                                  data.transactionId!);
                                            }
                                          }
                                          // _getPrintDetails(data.transactionId!);
                                        }

                                        //   getPrinterType().then((value) {
                                        //     value == "bluetooth"
                                        //         ? getBluetooth()
                                        //         : data.serviceName!
                                        //                 .contains("كهرباء")
                                        //             ? _printToElecPos()
                                        //             : data.serviceName!
                                        //                         .contains(
                                        //                             "كروت غاز") ||
                                        //                     data.serviceId! ==
                                        //                         "752" ||
                                        //                     data.serviceId! ==
                                        //                         "753" ||
                                        //                     data.serviceId! ==
                                        //                         "754" ||
                                        //                     data.serviceId! ==
                                        //                         "2559" ||
                                        //                     data.serviceId! ==
                                        //                         "2560"
                                        //                 ? _printToGasPos()
                                        //                 : _printToPos();
                                        //   });
                                        // }
                                      },
                                      child: Center(
                                        child: Text(
                                            Translations.of(context)!.print,
                                            style: TextStyle(
                                              color: GeneralColor.white,
                                              fontSize: FontSizeFile.xs_size,
                                              fontWeight: FontWeight.w700,
                                            )),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              InkWell(
                                child: Container(
                                  height: 45,
                                  width: (screenWidth / 3) - 30,
                                  decoration: BoxDecoration(
                                    color: GeneralColor.blue,
                                    borderRadius: BorderRadius.circular(10.0),
                                  ),
                                  child: Material(
                                    color: Colors.transparent,
                                    child: InkWell(
                                      onTap: () {
                                        saveAndShare();
                                      },
                                      child: Center(
                                        child: Text(
                                            Translations.of(context)!.share,
                                            style: TextStyle(
                                              color: GeneralColor.white,
                                              fontSize: FontSizeFile.xs_size,
                                              fontWeight: FontWeight.w700,
                                            )),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              InkWell(
                                child: Container(
                                  height: 45,
                                  width: (screenWidth / 3) - 30,
                                  decoration: BoxDecoration(
                                    color: Colors.red,
                                    borderRadius: BorderRadius.circular(10.0),
                                  ),
                                  child: Material(
                                    color: Colors.transparent,
                                    child: InkWell(
                                      onTap: () {
                                        Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                                builder: (context) =>
                                                    AddTicket()));
                                      },
                                      child: Center(
                                        child: Text(
                                            Translations.of(context)!
                                                .addComplaint,
                                            style: TextStyle(
                                              color: GeneralColor.white,
                                              fontSize: FontSizeFile.xs_size,
                                              fontWeight: FontWeight.w700,
                                            )),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        )
                      : SizedBox(),
                  printLayout(listPrint),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget printLayout(List<DetailsPayModel> list) {
    return Stack(children: [
      RepaintBoundary(
        key: _key,
        child: Screenshot(
          controller: screenshotController,
          child: Container(
            color: GeneralColor.white,
            child: Padding(
              padding:
                  const EdgeInsets.symmetric(vertical: 5.0, horizontal: 15),
              child: Container(
                color: Colors.white,
                child: Column(
                  children: [
                    Image.asset(
                      'assets/images/app_logo.png',
                      width: 200,
                      height: 100,
                    ),

                    SizedBox(
                      height: 25,
                      child: Text(
                        data.serviceName!,
                        style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            color: GeneralColor.black),
                      ),
                    ),
                    // isCard
                    //     ? SizedBox(
                    //     width: 150,
                    //     child: Column(
                    //       children: [
                    //         SizedBox(
                    //           width: 150,
                    //           child: Text(
                    //             Translations.of(context)!.chargeCode,
                    //             style: TextStyle(
                    //                 color: GeneralColor.black,
                    //                 fontWeight: FontWeight.bold,
                    //                 fontSize: 10),
                    //           ),
                    //         ),
                    //         Container(
                    //           child: Text(
                    //             data.cardVM!.code! ?? "",
                    //             textAlign: TextAlign.center,
                    //             style: TextStyle(
                    //                 color: GeneralColor.black,
                    //                 fontWeight: FontWeight.bold,
                    //                 fontSize: 14),
                    //           ),
                    //         ),
                    //         // Text(
                    //         //   "${Translations.of(context)!.serial} : ${data.cardVM!.serial! ?? ""}",
                    //         //   style: TextStyle(
                    //         //       fontSize: 10,
                    //         //       fontWeight: FontWeight.bold,
                    //         //       color: GeneralColor.black),
                    //         // )
                    //       ],
                    //     ))
                    //     : const SizedBox(
                    //   width: 150,
                    // ),
                    SizedBox(
                      width: 150,
                      child: MediaQuery.removePadding(
                        context: context,
                        removeTop: true,
                        child: ListView.builder(
                          shrinkWrap: true,
                          itemCount: list.length,
                          itemBuilder: (context, index) {
                            return SizedBox(
                              width: 150,
                              child: list.elementAt(index).isSeperator!
                                  ? Container(
                                      margin:
                                          const EdgeInsets.fromLTRB(0, 3, 0, 3),
                                      child: Divider(
                                        height: 10,
                                        color: GeneralColor.black,
                                      ),
                                    )
                                  : Text(
                                      "${list.elementAt(index).key!} : ${list.elementAt(index).value!}",
                                      style: TextStyle(
                                          fontSize: 10,
                                          fontWeight: FontWeight.bold,
                                          color: GeneralColor.black),
                                    ),
                            );
                          },
                        ),
                      ),
                    ),
                    SizedBox(
                        width: 150,
                        child: Text(
                          "${Translations.of(context)!.date} : ${data.date!}",
                          style: TextStyle(
                              fontSize: 9,
                              fontWeight: FontWeight.bold,
                              color: GeneralColor.black),
                        )),
                    SizedBox(
                        width: 150,
                        child: Text(
                          "${Translations.of(context)!.time} : ${data.time!}",
                          style: TextStyle(
                              fontSize: 9,
                              fontWeight: FontWeight.bold,
                              color: GeneralColor.black),
                        )),
                    SizedBox(
                      width: 150,
                      child: Divider(
                        height: 10,
                        color: GeneralColor.black,
                      ),
                    ),
                    SizedBox(
                      width: 150,
                      child: Column(
                        children: [
                          data.descriptionAr!.isEmpty
                              ? Container()
                              : Column(
                                  children: [
                                    Container(
                                      alignment: Alignment.center,
                                      margin:
                                          const EdgeInsets.fromLTRB(0, 0, 0, 5),
                                      child: Text(
                                        data.descriptionAr!,
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                            color: GeneralColor.black,
                                            fontWeight: FontWeight.bold,
                                            fontSize: 10),
                                      ),
                                    ),
                                    Divider(
                                      height: 10,
                                      color: GeneralColor.black,
                                    ),
                                  ],
                                ),
                          Text(
                            "Powered by ${data.poweredByAr!}",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                                color: GeneralColor.black,
                                fontWeight: FontWeight.bold,
                                fontSize: 10),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
      Positioned.fill(child: Container(color: Colors.white)),
    ]);
  }

  Widget showDetails() {
    List<DetailsPayModel> list = getListDetailsPay(false);

    return Card(
      child: Container(
        padding: const EdgeInsets.fromLTRB(15, 15, 15, 15),
        child: MediaQuery.removePadding(
          context: context,
          removeTop: true,
          child: ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: list.length,
            itemBuilder: (context, index) => DetailsPayTile(list[index]),
          ),
        ),
      ),
    );
  }

  List<DetailsPayModel> getListDetailsPay(bool isPrint) {
    List<DetailsPayModel> list = [];

    if (!isPrint) {
      DetailsPayModel detailsPayModel = DetailsPayModel(
          key: Translations.of(context)!.serviceName,
          value: data.serviceName.toString(),
          isSeperator: false);
      list.add(detailsPayModel);
    }

    if (isPrint) {
      // detailsPayModel = DetailsPayModel(key: "", value: "", isSeperator: true);
      // list.add(detailsPayModel);

      DetailsPayModel detailsPayModel = DetailsPayModel(
          key: Translations.of(context)!.centerNumber,
          value: "${data.userCode}",
          isSeperator: false);
      list.add(detailsPayModel);
      detailsPayModel = DetailsPayModel(
          key: Translations.of(context)!.centerName,
          value: "${data.fullName}",
          isSeperator: false);

      list.add(detailsPayModel);

      detailsPayModel = DetailsPayModel(
          key: Translations.of(context)!.date,
          value: data.date.toString(),
          isSeperator: false);
      list.add(detailsPayModel);
      detailsPayModel = DetailsPayModel(
          key: Translations.of(context)!.time,
          value: data.time.toString(),
          isSeperator: false);
      list.add(detailsPayModel);
      detailsPayModel = DetailsPayModel(
          key: Translations.of(context)!.operNumber,
          value: data.transactionId.toString(),
          isSeperator: false);
      list.add(detailsPayModel);

      detailsPayModel = DetailsPayModel(
          key: Translations.of(context)!.refNumber,
          value: data.refNumber.toString(),
          isSeperator: false);
      list.add(detailsPayModel);

      detailsPayModel =
          DetailsPayModel(key: "--", value: "", isSeperator: true);
      list.add(detailsPayModel);
    }

    if (data.printServiceDetailes != null &&
        data.printServiceDetailes!.isNotEmpty) {
      for (int i = 0; i < data.printServiceDetailes!.length; i++) {
        if (!data.printServiceDetailes!.elementAt(i).isSeperator!) {
          DetailsPayModel detailsPayModel = DetailsPayModel(
              key: data.printServiceDetailes!.elementAt(i).key,
              value: data.printServiceDetailes!.elementAt(i).value,
              isSeperator: data.printServiceDetailes!.elementAt(i).isSeperator);
          list.add(detailsPayModel);
        }
      }
    }

    double total = data.amount! + data.serviceCost!;
    String inString = total.toStringAsFixed(2); // '2.35'
    double inDoubleTotal = double.parse(inString);
    DetailsPayModel detailsPayModel =
        DetailsPayModel(key: "", value: "", isSeperator: true);
    list.add(detailsPayModel);

    detailsPayModel = DetailsPayModel(
        key: Translations.of(context)!.amount,
        value: data.amount.toString(),
        isSeperator: false);
    list.add(detailsPayModel);
    detailsPayModel = DetailsPayModel(
        key: Translations.of(context)!.serviceCost,
        value: data.serviceCost.toString(),
        isSeperator: false);
    list.add(detailsPayModel);
    // detailsPayModel = DetailsPayModel(
    //     key: Translations.of(context)!.commission,
    //     value: data.commission.toString(),
    //     isSeperator: false);
    // list.add(detailsPayModel);
    detailsPayModel = DetailsPayModel(
        key: Translations.of(context)!.totalAmount,
        value: inString,
        isSeperator: false);
    list.add(detailsPayModel);
    detailsPayModel =
        DetailsPayModel(key: "true", value: "", isSeperator: true);
    list.add(detailsPayModel);
    if (!isPrint) {
      detailsPayModel = DetailsPayModel(
          key: Translations.of(context)!.status,
          value: data.transactionStatus.toString(),
          isSeperator: false);
      list.add(detailsPayModel);

      detailsPayModel = DetailsPayModel(
          key: Translations.of(context)!.operNumber,
          value: data.transactionId.toString(),
          isSeperator: false);
      list.add(detailsPayModel);

      detailsPayModel = DetailsPayModel(
          key: Translations.of(context)!.operTime,
          value: "${data.time}",
          isSeperator: false);
      list.add(detailsPayModel);

      detailsPayModel = DetailsPayModel(
          key: Translations.of(context)!.operDate,
          value: "${data.date}",
          isSeperator: false);
      list.add(detailsPayModel);

      detailsPayModel = DetailsPayModel(
          key: Translations.of(context)!.refNumber,
          value: data.refNumber.toString(),
          isSeperator: false);
      list.add(detailsPayModel);
    }
    // (data.refNumber == null || data.refNumber == "")
    //     ? null
    //     : detailsPayModel = DetailsPayModel(
    //         key: Translations.of(context)!.refNumber,
    //         value: data.refNumber ?? "",
    //         isSeperator: false);
    //
    // (data.refNumber == null || data.refNumber == "")
    //     ? null
    //     : list.add(detailsPayModel);

    return list;
  }

  getPrinterType() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString(Common.PrinterType) ?? "mobiwire";
  }

  Future<void> getBluetooth() async {
    // final List? bluetooths = await BluetoothThermalPrinter.getBluetooths;
    // print("Print $bluetooths");
    // setState(() {
    //   availableBluetoothDevices = bluetooths;
    // });
    // _showDevicesDialog();
  }

  Future<void> setConnect(String mac) async {
    // final String? result = await BluetoothThermalPrinter.connect(mac);
    // if (result == "true") {
    //   setState(() {
    //     connected = true;
    //   });
    // }
  }

  _showDevicesDialog() {
    double screenWidth = MediaQuery.of(context).size.width;
    showDialog(
        context: context,
        builder: (BuildContext context) {
          return Dialog(
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20.0)), //this right here
            child: Directionality(
              textDirection: TextDirection.rtl,
              child: ListView.builder(
                itemCount: availableBluetoothDevices!.length > 0
                    ? availableBluetoothDevices!.length
                    : 0,
                itemBuilder: (context, index) {
                  return ListTile(
                    onTap: () {
                      String select = availableBluetoothDevices![index];
                      List list = select.split("#");
                      // String name = list[0];
                      String mac = list[1];
                      this.setConnect(mac);

                      screenshotController.capture().then((Uint8List? image) {
                        setState(() {
                          // String dir =
                          // ( getApplicationDocumentsDirectory()).path;
                          // File file = File("$dir/" +
                          // DateTime.now().millisecondsSinceEpoch.toString() +
                          // ".png");
                          // await file.writeAsBytes(image);
                          //

                          // if (image != null) {
                          _imageFile = image;
                        });
                      }).catchError((onError) {
                        print("** err");
                        print(onError);
                      });
                      Future.delayed(Duration(milliseconds: 250), () {
                        printTicket();
                      });
                      refresh();

                      // Navigator.pop(context);
                    },
                    title: Text('${availableBluetoothDevices![index]}'),
                    subtitle: Text("Click to connect"),
                  );
                },
              ),
            ),
          );
        });
  }

  Future<void> printTicket() async {
    // String? isConnected = await BluetoothThermalPrinter.connectionStatus;
    // if (isConnected == "true") {
    //   List<int> bytes = await getTicket();
    //   final result = await BluetoothThermalPrinter.writeBytes(bytes);
    //   Navigator.of(context, rootNavigator: true).pop();
    //
    //   Navigator.pushAndRemoveUntil<dynamic>(
    //     context,
    //     MaterialPageRoute<dynamic>(
    //       builder: (BuildContext context) => MainHome(),
    //     ),
    //     (route) => false,
    //   );
    //   print("Print $result");
    // } else {
    //   print("Print Error");
    // }
  }

  Future<List<int>> getTicket() async {
    // CapabilityProfile profile = await CapabilityProfile.load();
    // final generator = Generator(PaperSize.mm80, profile);
    List<int> bytes = [];
    //Print Image//
    final im.Image? image = im.decodeImage(_imageFile!);
    //////////////////////
    // bytes += generator.image(image!);
    // bytes += generator.feed(5);
    return bytes;
  }

  refresh() {
    setState(() {});
  }

  _showMainPage() {
    return Container(
      alignment: Alignment.center,
      color: GeneralColor.white,
      child: const Text(
        "",
        textAlign: TextAlign.center,
        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
      ),
    );
  }

  saveAndShare() async {
    await Permission.storage.request();
    await Permission.accessMediaLocation.request();
    // await Permission.manageExternalStorage.request();

    RenderRepaintBoundary bound =
        _key.currentContext!.findRenderObject() as RenderRepaintBoundary;

    ui.Image image = await bound.toImage(pixelRatio: 4.0);
    ByteData? byteData = await image.toByteData(format: ui.ImageByteFormat.png);
    Uint8List pngBytes = byteData!.buffer.asUint8List();
    // final bytes =
    //     await screenshotController.captureFromWidget(showDetails());
    // if (bytes == null) return;

    var directory = '/storage/emulated/0/Download';
    File imagePath = File('$directory/${data.serviceName!}.png');
    print(imagePath);
    imagePath.writeAsBytes(pngBytes);

    await Share.shareFiles([imagePath.path]);
  }

  _getPrintDetails(int transactionId) {
    PrintBody body = PrintBody(transactionNumber: transactionId);
    Progress.show(context);
    BlocProvider.of<ServicesCubit>(context).mainPrint(
      context,
      body,
    );
  }
// Future<bool> _hasAcceptedPermissions() async {
//   if (Platform.isAndroid) {
//     if (await _requestPermission(Permission.storage) &&
//         // access media location needed for android 10/Q
//         await _requestPermission(Permission.accessMediaLocation) &&
//         // manage external storage needed for android 11/R
//         await _requestPermission(Permission.manageExternalStorage)) {
//       return true;
//     } else {
//       return false;
//     }
//   }
//   if (Platform.isIOS) {
//     if (await _requestPermission(Permission.photos)) {
//       return true;
//     } else {
//       return false;
//     }
//   } else {
//     // not android or ios
//     return false;
//   }}
}
