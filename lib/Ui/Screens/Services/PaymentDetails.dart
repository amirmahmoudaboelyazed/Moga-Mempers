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
import 'package:mogapayment/Cubit/ServicesCubit/ServicesCubit.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:printerpay/printerpay.dart';
import 'package:screenshot/screenshot.dart';
import 'package:share_files_and_screenshot_widgets_plus/share_files_and_screenshot_widgets_plus.dart';
// import 'package:share_plus/share_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:mogapayment/Utils/Common.dart';
import '../../../Model/Body/ReportsBody/PrintBody.dart';
import '../../../Model/General/DetailsPayModel.dart';
import '../../../Model/Response/ServicesResponse/PaymentResponse.dart';
import '../../../Utils/Colors/GeneralColor.dart';
import '../../../Utils/FontSizeFile.dart';
import '../../../Utils/Language/translation_strings.dart';
import '../../Utils/AppBarCustom.dart';
import '../../Utils/Progress.dart';
import '../../Widgets/Services/DetailsPrintTile.dart';
import '../Home/MainHome.dart';

class PaymentDetails extends StatefulWidget {
  String serviceID;
  String serviceName;
  String CardID;
  Data data;

  PaymentDetails(this.serviceID, this.serviceName, this.CardID, this.data);

  @override
  _PaymentDetails createState() =>
      _PaymentDetails(serviceID, serviceName, data);
}

class _PaymentDetails extends State<PaymentDetails> {
  String serviceID;
  String serviceName;
  Data data;
  bool isCard = false;
  List? availableBluetoothDevices = [];
  ScreenshotController screenshotController = ScreenshotController();
  ScreenshotController screenshotShareController = ScreenshotController();
  Uint8List? _imageFile;
  bool connected = false;

  _PaymentDetails(this.serviceID, this.serviceName, this.data);

  final GlobalKey _key = GlobalKey();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    if (data.cardVM == null) {
      isCard = false;
    } else {
      isCard = true;
    }
  }

  PrinterPay printer = PrinterPay();
  Future<void> _printToBluetooth() async {

    List<List<String>> printCardList = [];
    List<String> printList = [];
    List<DetailsPayModel> list = getListDetailsPay(true, data);

    ByteData data1 = await rootBundle.load("assets/images/blackLogo.png");
    List<int> bytes = data1.buffer.asUint8List();
    String base64Image = base64Encode(bytes);
    printList.add("/logoBase64/" + base64Image);
    printList.add("/header/" + serviceName);

    // printList.add("${Translations.of(context)!.serviceCode} : ${serviceID}");
    // printList.add("/line/");
    if ( isCard) {
      for (var element in list) {
        if (element.isSeperator == true && element.key == "--" && isCard) {
          printList.add("/line/");
          isCard
              ? printList.add("${Translations.of(context)!.chargeCode} ")
              : null;

          isCard
              ? printList.add("/chargeCard/" +
              " ${data.cardVM!.code!.replaceAllMapped(RegExp(r".{4}"), (match) => "${match.group(0)}-").endsWith("-") ? data.cardVM!.code!.replaceAllMapped(RegExp(r".{4}"), (match) => "${match.group(0)}-").substring(0, data.cardVM!.code!.replaceAllMapped(RegExp(r".{4}"), (match) => "${match.group(0)}-").length - 1) : data.cardVM!.code!.replaceAllMapped(RegExp(r".{4}"), (match) => "${match.group(0)}-")}")
              : null;

          isCard
              ? printList.add(
              "${Translations.of(context)!.serial} : ${data.cardVM!.serial!}")
              : null;
          // printList.add("/line/");
        } else if (element.isSeperator == true && element.key == "--") {
          printList.add("/line/");
        } else if (element.key! == "اسم المركز") {
        } else if (element.key! == "رقم الحساب") {
        } else if (element.key! == "القيمة") {
        } else if (element.key! == "تكلفة الخدمة") {
        } else if (element.key! == "الاجمالي") {
        } else if (element.isSeperator == true) {
        } else {
          printList.add("${element.key!} : ${element.value!}");
        }
      }
      // data.refTransactionNumber!.isEmpty
      //     ? null
      //     : printList.add(
      //     "${Translations.of(context)!.refNumber} : ${data.refTransactionNumber}");

      // printList.add("/line/");
      // printList.add("/center/" + "عمليه دفع ناجحه");
      // printList.add("/line/");
      //
      // // data.refTransactionNumber!.isEmpty ? null : printList.add("/line/");
      //
      printList.add("/line/");
      data.printBill!.descriptionAr!.isEmpty
          ? null
          : printList.add(data.printBill!.descriptionAr!);
      //
      // printList.add("/line/");
      // printList.add(
      //     "/Network/" + "عند البطء في الشبكات قد يستغرق تنفيذ العملية 24 ساعة");
      //
      // printList.add("/center/" + "Powered by " + data.printBill!.poweredByAr!);

      /* data.printBill!.QRCodeValue == null || data.printBill!.QRCodeValue!.isEmpty
        ? null
        : await Common.toQrImageData(data.printBill!.QRCodeValue.toString())
        .then((value) async {
      printList.add("/base64Qr/" + value);
    });*/

      printCardList.add(printList);
    }
    else{
      for (var element in list) {
        if (element.isSeperator == true && element.key == "--") {
          printList.add("/line/");
        } else if (element.key! == "اسم المركز") {
        } else if (element.isSeperator == true) {
        } else {
          printList.add("${element.key!} : ${element.value!}");
        }
      }
      // data.refTransactionNumber!.isEmpty
      //     ? null
      //     : printList.add(
      //     "${Translations.of(context)!.refNumber} : ${data.refTransactionNumber}");

      // printList.add("/line/");
      printList.add("/center/" + "عمليه دفع ناجحه");
      printList.add("/line/");

      // data.refTransactionNumber!.isEmpty ? null : printList.add("/line/");

      data.printBill!.descriptionAr!.isEmpty
          ? null
          : printList.add(data.printBill!.descriptionAr!);

      printList.add("/line/");
      printList.add(
          "/Network/" + "عند البطء في الشبكات قد يستغرق تنفيذ العملية 24 ساعة");

      printList.add("/center/" + "Powered by " + data.printBill!.poweredByAr!);

      /* data.printBill!.QRCodeValue == null || data.printBill!.QRCodeValue!.isEmpty
        ? null
        : await Common.toQrImageData(data.printBill!.QRCodeValue.toString())
        .then((value) async {
      printList.add("/base64Qr/" + value);
    });*/

      printCardList.add(printList);
    }

/////////////////////////////
    if (data.cardList != null || data.cardList!.isNotEmpty) {
      for (int i = 0; i < data.cardList!.length; i++) {
        var e = data.cardList![i];
        List<DetailsPayModel> list = getListDetailsPay(true, e);

        printList = [];
        printList.add("/logoBase64/" + base64Image);
        printList.add("/header/" + serviceName);

        // printList.add("${Translations.of(context)!.serviceCode} : ${serviceID}");
        // printList.add("/line/");

        for (var element in list) {
          if (element.isSeperator == true && element.key == "--" && isCard) {
            printList.add("/line/");
            isCard
                ? printList.add("${Translations.of(context)!.chargeCode} ")
                : null;

            isCard
                ? printList.add("/chargeCard/" +
                " ${e.cardVM!.code!.replaceAllMapped(RegExp(r".{4}"), (match) => "${match.group(0)}-").endsWith("-") ? e.cardVM!.code!.replaceAllMapped(RegExp(r".{4}"), (match) => "${match.group(0)}-").substring(0, e.cardVM!.code!.replaceAllMapped(RegExp(r".{4}"), (match) => "${match.group(0)}-").length - 1) : e.cardVM!.code!.replaceAllMapped(RegExp(r".{4}"), (match) => "${match.group(0)}-")}")
                : null;

            isCard
                ? printList.add(
                "${Translations.of(context)!.serial} : ${e.cardVM!.serial!}")
                : null;
            // printList.add("/line/");
          } else if (element.isSeperator == true && element.key == "--") {
            printList.add("/line/");
          } else if (element.key! == "اسم المركز") {
          } else if (element.key! == "رقم الحساب") {
          } else if (element.key! == "القيمة") {
          } else if (element.key! == "تكلفة الخدمة") {
          } else if (element.key! == "الاجمالي") {
          } else if (element.isSeperator == true) {
          } else {
            printList.add("${element.key!} : ${element.value!}");
          }
        }
        // e.refTransactionNumber!.isEmpty
        //     ? null
        //     : printList.add(
        //         "${Translations.of(context)!.refNumber} : ${e.refTransactionNumber}");
        // printList.add("/line/");
        // printList.add("/center/" + "عمليه دفع ناجحه");
        printList.add("/line/");

        // e.refTransactionNumber!.isEmpty ? null : printList.add("/line/");

        data.printBill!.descriptionAr!.isEmpty
            ? null
            : printList.add(data.printBill!.descriptionAr!);
        // printList.add("/line/");
        // printList.add("/Network/" +
        //     "عند البطء في الشبكات قد يستغرق تنفيذ العملية 24 ساعة");
        //
        // printList.add("/center/" + "Powered by " + data.printBill!.poweredByAr!);

        /*  e.printBill!.QRCodeValue == null ||
            e.printBill!.QRCodeValue!.isEmpty
            ? null
            : await Common.toQrImageData(
            e.printBill!.QRCodeValue.toString())
            .then((value) async {
          printList.add("/base64Qr/" + value);
        });*/

        printCardList.add(printList);
      }
    } else {}


    printer.printByAndroid(printCardList);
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

  Future<void> _printToPos() async {
    DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
    AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
    String type = androidInfo.brand;
    // UtilsFunctions.createToast(type);
    List<DetailsPayModel> list = getListDetailsPay(true, data);
    List<List<String>> printCardList = [];
    List<String> printList = [];
    String s1 = "";
    String s2 = "";
    printList.add("/header/" + serviceName);

    // printList.add("${Translations.of(context)!.serviceCode} : ${serviceID}");
    // printList.add("/line/");
    if ( isCard) {
      for (var element in list) {
        if (element.isSeperator == true && element.key == "--" && isCard) {
          printList.add("/line/");
          isCard
              ? printList.add("${Translations.of(context)!.chargeCode} ")
              : null;

          isCard
              ? printList.add("/chargeCard/" +
              " ${data.cardVM!.code!.replaceAllMapped(RegExp(r".{4}"), (match) => "${match.group(0)}-").endsWith("-") ? data.cardVM!.code!.replaceAllMapped(RegExp(r".{4}"), (match) => "${match.group(0)}-").substring(0, data.cardVM!.code!.replaceAllMapped(RegExp(r".{4}"), (match) => "${match.group(0)}-").length - 1) : data.cardVM!.code!.replaceAllMapped(RegExp(r".{4}"), (match) => "${match.group(0)}-")}")
              : null;

          isCard
              ? printList.add(
              "${Translations.of(context)!.serial} : ${data.cardVM!.serial!}")
              : null;
          // printList.add("/line/");
        } else if (element.isSeperator == true && element.key == "--") {
          printList.add("/line/");
        } else if (element.key! == "اسم المركز") {
        } else if (element.key! == "رقم الحساب") {
        } else if (element.key! == "القيمة") {
        } else if (element.key! == "تكلفة الخدمة") {
        } else if (element.key! == "الاجمالي") {
        } else if (element.isSeperator == true) {
        } else {
          printList.add("${element.key!} : ${element.value!}");
        }
      }
      // data.refTransactionNumber!.isEmpty
      //     ? null
      //     : printList.add(
      //     "${Translations.of(context)!.refNumber} : ${data.refTransactionNumber}");

      // printList.add("/line/");
      // printList.add("/center/" + "عمليه دفع ناجحه");
      // printList.add("/line/");
      //
      // // data.refTransactionNumber!.isEmpty ? null : printList.add("/line/");
      //
      printList.add("/line/");
      data.printBill!.descriptionAr!.isEmpty
          ? null
          : printList.add(data.printBill!.descriptionAr!);
      //
      // printList.add("/line/");
      // printList.add(
      //     "/Network/" + "عند البطء في الشبكات قد يستغرق تنفيذ العملية 24 ساعة");
      //
      // printList.add("/center/" + "Powered by " + data.printBill!.poweredByAr!);

      /* data.printBill!.QRCodeValue == null || data.printBill!.QRCodeValue!.isEmpty
        ? null
        : await Common.toQrImageData(data.printBill!.QRCodeValue.toString())
        .then((value) async {
      printList.add("/base64Qr/" + value);
    });*/

      printCardList.add(printList);
    }
    else{
      for (var element in list) {
        if (element.isSeperator == true && element.key == "--") {
          printList.add("/line/");
        } else if (element.key! == "اسم المركز") {
        } else if (element.isSeperator == true) {
        } else {
          printList.add("${element.key!} : ${element.value!}");
        }
      }
      // data.refTransactionNumber!.isEmpty
      //     ? null
      //     : printList.add(
      //     "${Translations.of(context)!.refNumber} : ${data.refTransactionNumber}");

      // printList.add("/line/");
      printList.add("/center/" + "عمليه دفع ناجحه");
      printList.add("/line/");

      // data.refTransactionNumber!.isEmpty ? null : printList.add("/line/");

      data.printBill!.descriptionAr!.isEmpty
          ? null
          : printList.add(data.printBill!.descriptionAr!);

      printList.add("/line/");
      printList.add(
          "/Network/" + "عند البطء في الشبكات قد يستغرق تنفيذ العملية 24 ساعة");

      printList.add("/center/" + "Powered by " + data.printBill!.poweredByAr!);

      /* data.printBill!.QRCodeValue == null || data.printBill!.QRCodeValue!.isEmpty
        ? null
        : await Common.toQrImageData(data.printBill!.QRCodeValue.toString())
        .then((value) async {
      printList.add("/base64Qr/" + value);
    });*/

      printCardList.add(printList);
    }

/////////////////////////////
    if (data.cardList != null || data.cardList!.isNotEmpty) {
      for (int i = 0; i < data.cardList!.length; i++) {
        var e = data.cardList![i];
        List<DetailsPayModel> list = getListDetailsPay(true, e);

        printList = [];
        printList.add("/header/" + serviceName);

        // printList.add("${Translations.of(context)!.serviceCode} : ${serviceID}");
        // printList.add("/line/");

        for (var element in list) {
          if (element.isSeperator == true && element.key == "--" && isCard) {
            printList.add("/line/");
            isCard
                ? printList.add("${Translations.of(context)!.chargeCode} ")
                : null;

            isCard
                ? printList.add("/chargeCard/" +
                    " ${e.cardVM!.code!.replaceAllMapped(RegExp(r".{4}"), (match) => "${match.group(0)}-").endsWith("-") ? e.cardVM!.code!.replaceAllMapped(RegExp(r".{4}"), (match) => "${match.group(0)}-").substring(0, e.cardVM!.code!.replaceAllMapped(RegExp(r".{4}"), (match) => "${match.group(0)}-").length - 1) : e.cardVM!.code!.replaceAllMapped(RegExp(r".{4}"), (match) => "${match.group(0)}-")}")
                : null;

            isCard
                ? printList.add(
                    "${Translations.of(context)!.serial} : ${e.cardVM!.serial!}")
                : null;
            // printList.add("/line/");
          } else if (element.isSeperator == true && element.key == "--") {
            printList.add("/line/");
          } else if (element.key! == "اسم المركز") {
          } else if (element.key! == "رقم الحساب") {
          } else if (element.key! == "القيمة") {
          } else if (element.key! == "تكلفة الخدمة") {
          } else if (element.key! == "الاجمالي") {
          } else if (element.isSeperator == true) {
          } else {
            printList.add("${element.key!} : ${element.value!}");
          }
        }
        // e.refTransactionNumber!.isEmpty
        //     ? null
        //     : printList.add(
        //         "${Translations.of(context)!.refNumber} : ${e.refTransactionNumber}");
        // printList.add("/line/");
        // printList.add("/center/" + "عمليه دفع ناجحه");
        printList.add("/line/");

        // e.refTransactionNumber!.isEmpty ? null : printList.add("/line/");

        data.printBill!.descriptionAr!.isEmpty
            ? null
            : printList.add(data.printBill!.descriptionAr!);
        // printList.add("/line/");
        // printList.add("/Network/" +
        //     "عند البطء في الشبكات قد يستغرق تنفيذ العملية 24 ساعة");
        //
        // printList.add("/center/" + "Powered by " + data.printBill!.poweredByAr!);

        /*  e.printBill!.QRCodeValue == null ||
            e.printBill!.QRCodeValue!.isEmpty
            ? null
            : await Common.toQrImageData(
            e.printBill!.QRCodeValue.toString())
            .then((value) async {
          printList.add("/base64Qr/" + value);
        });*/

        printCardList.add(printList);
      }
    } else {}

    await Common.platform.invokeMethod(Common.Print + type, printCardList);
  }

  Future<void> _printToElecPos() async {
    DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
    AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
    String s1 = "";
    String s2 = "";
    double chargeNetValue = 0;
    String type = androidInfo.brand;
    print(type);
    // UtilsFunctions.createToast(type);
    List<List<String>> printCardList = [];
    List<String> printList = [];

    printList.add("/header/" + serviceName);
    printList.add("/line/");
    printList.add(
        "${Translations.of(context)!.refNumber} : ${data.printBill!.refNumber.toString()}");
    // printList.add(data.printBill!.refNumber.toString());
    printList.add(
        "${Translations.of(context)!.operNumber} : ${data.printBill!.transactionId}");
    printList.add("${"رقم التاجر"} : ${data.printBill!.userCode}");
    printList.add(
      "${"التوقيت"} : ${data.date!} ${data.time!}",
    );
    printList.add("/line/");
    printList.add("/center/" + "معلومات اضافية");
    if (data.printBill!.printServiceDetailes != null &&
        data.printBill!.printServiceDetailes!.isNotEmpty) {
      for (int i = 0; i < data.printBill!.printServiceDetailes!.length; i++) {
        if (!data.printBill!.printServiceDetailes!.elementAt(i).isSeperator!) {
          if (data.printBill!.printServiceDetailes!
                  .elementAt(i)
                  .key!
                  .contains("اقل قيمة") ||
              data.printBill!.printServiceDetailes!
                  .elementAt(i)
                  .key!
                  .contains("اقصى قيمة")) {
          } else {
            printList.add(
                "${data.printBill!.printServiceDetailes!.elementAt(i).key} : ${data.printBill!.printServiceDetailes!.elementAt(i).value}");
          }
        }
      }
    }
    chargeNetValue =  data.amount! + data.serviceCost!;
    printList.add("${"رقم الكارت"} : ${widget.CardID}");
    printList.add("${"مبلغ الفاتورة"} : ${data.amount!}");
    printList.add("${"مصاريف الخدمة"} : ${data.serviceCost!}");
    printList.add("${"صافي الشحن"} : ${data.amount!}");
    printList.add("${"المبلغ الكلي"} : ${chargeNetValue.toStringAsFixed(3)}");
    /* printList.add("/line/");
    if (data.printBill!.descriptionAr!.length <= 25) {
      printList.add("/center/" + data.printBill!.descriptionAr!);
    } else {
      for (int x = 0; x < data.printBill!.descriptionAr!.length; x++) {
        if (x >= 25 &&
            data.printBill!.descriptionAr!.substring(0, x).endsWith(" ")) {
          s1 = data.printBill!.descriptionAr!.substring(0, x);
          s2 = data.printBill!.descriptionAr!.substring(x);
          printList.add("/center/" + s1);
          printList.add("/center/" + s2);
          break;
        }
      }
    }
    s1.isEmpty
        ? printList.add("/center/" + data.printBill!.descriptionAr!)
        : null;*/

    if (data.printBill!.descriptionAr!.isNotEmpty) {
      printList.add("/line/");
      printList.add("/center/" + data.printBill!.descriptionAr!);
    }
    printList.add("/line/");
    printList.add(
        "/Network/" + "عند البطء في الشبكات قد يستغرق تنفيذ العملية 24 ساعة");

    printList.add("/center/" + "Powered by " + data.printBill!.poweredByAr!);

    /* data.printBill!.QRCodeValue == null ||  data.printBill!.QRCodeValue!.isEmpty
        ? null
        : await Common.toQrImageData(
        data.printBill!.QRCodeValue.toString())
        .then((value) async {
      printList.add("/base64Qr/" + value);
    });*/
    printCardList.add(printList);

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

    // UtilsFunctions.createToast(type);
    List<List<String>> printCardList = [];
    List<String> printList = [];
    printList.add("/center/" + "كود التاجر: ${data.printBill!.userCode}");
    printList.add("/line/");
    printList.add("/center/" + "عملية ناحجة");
    printList.add("نوع العملية: " + serviceName);
    printList.add("/line/");
    printList.add("/center/" + "بيانات اضافية");
    if (data.printBill!.printServiceDetailes != null &&
        data.printBill!.printServiceDetailes!.isNotEmpty) {
      for (int i = 0; i < data.printBill!.printServiceDetailes!.length; i++) {
        if (!data.printBill!.printServiceDetailes!.elementAt(i).isSeperator!) {
          //    else {
          printList.add(
              "${data.printBill!.printServiceDetailes!.elementAt(i).key} : ${data.printBill!.printServiceDetailes!.elementAt(i).value}");
          if (data.printBill!.printServiceDetailes!.elementAt(i).key!.contains("الخصومات") ){
            discounts=data.printBill!.printServiceDetailes!.elementAt(i).value!;

          }else {
            discounts="0.0";
          }
          if(data.printBill!.printServiceDetailes!.elementAt(i).key!.contains("الدفعات")){
            payment=data.printBill!.printServiceDetailes!.elementAt(i).value!;


          }else {
            payment="0.0";
          }
          if(data.printBill!.printServiceDetailes!.elementAt(i).key!.contains("الغرامات")){
            pensions=data.printBill!.printServiceDetailes!.elementAt(i).value!;

          }else {
            pensions="0.0";
          }
        }

      }
    }
    chargeNetValue = data.amount! - double.parse(discounts) - double.parse(pensions) + double.parse(payment);
    printList.add("/line/");
    printList.add(
        "${Translations.of(context)!.refNumber} : ${data.printBill!.refNumber.toString()}");
    // printList.add(data.printBill!.refNumber.toString());
    printList.add(
      "${"التوقيت"} : ${data.date!} ${data.time!}",
    );
    printList.add("/line/");
    printList.add(
        "${Translations.of(context)!.operNumber} : ${data.printBill!.transactionId}");
    printList
        .add("${"صافي رصيد الكارت"} : ${chargeNetValue.toStringAsFixed(3)}");

    printList.add("/line/");

    // printList.add("${"رقم الكارت"} : ${widget.CardID}");
    printList.add("${"قيمة الشحن"} : ${data.amount!}");
    // printList.add("${"الغرامات"} :  ${data.damenPensions!}");
    // printList.add("${"الخصومات"} :  ${data.damenDiscounts!}");
    // printList.add("${"الدفعة"} :  ${data.damenUserPayments!}");
    printList.add("${"تكلفة الخدمة"} : ${data.serviceCost!}");
    printList.add("${"المبلغ الكلي"} : ${data.amount! + data.serviceCost!}");
    /* printList.add("/line/");
    if (data.printBill!.descriptionAr!.length <= 25) {
      printList.add("/center/" + data.printBill!.descriptionAr!);
    } else {
      for (int x = 0; x < data.printBill!.descriptionAr!.length; x++) {
        if (x >= 25 &&
            data.printBill!.descriptionAr!.substring(0, x).endsWith(" ")) {
          s1 = data.printBill!.descriptionAr!.substring(0, x);
          s2 = data.printBill!.descriptionAr!.substring(x);
          printList.add("/center/" + s1);
          printList.add("/center/" + s2);
          break;
        }
      }
    }
    s1.isEmpty
        ? printList.add("/center/" + data.printBill!.descriptionAr!)
        : null;*/

    if (data.printBill!.descriptionAr!.isNotEmpty) {
      printList.add("/line/");
      printList.add("/center/" + data.printBill!.descriptionAr!);
    }
    printList.add("/line/");
    printList.add(
        "/Network/" + "عند البطء في الشبكات قد يستغرق تنفيذ العملية 24 ساعة");

    printList.add("/center/" + "Powered by " + data.printBill!.poweredByAr!);

    /* data.printBill!.QRCodeValue == null ||  data.printBill!.QRCodeValue!.isEmpty
        ? null
        : await Common.toQrImageData(
        data.printBill!.QRCodeValue.toString())
        .then((value) async {
      printList.add("/base64Qr/" + value);
    });*/
    printCardList.add(printList);
    print("Calling Printer");
    await Common.platform.invokeMethod(Common.Print + type, printCardList);
  }

  @override
  Widget build(BuildContext context) {
    List<DetailsPayModel> listPrint = getListDetailsPay(true, data);
    MediaQueryData mediaQuery = MediaQuery.of(context);
    double marginTop = mediaQuery.padding.top;
    double screenWidth = MediaQuery.of(context).size.width;
    return WillPopScope(
      onWillPop: () async {
        // Return false to disable the back button
        return false;
      },
      child: Screenshot(
        controller: screenshotShareController,
        child: Scaffold(
          backgroundColor: GeneralColor.white,
          body: Column(
            children: [
              Container(
                margin: EdgeInsets.fromLTRB(0, marginTop, 0, 10),
                child: AppBarCustom(
                  serviceName,
                  () {
                    // Navigator.push(
                    //     context, MaterialPageRoute(builder: (context) => Home()));
                    Navigator.pop(context);
                    // Navigator.pop(context);
                  },
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  physics: const ClampingScrollPhysics(),
                  child: Container(
                    padding: const EdgeInsets.fromLTRB(20, 5, 20, 15),
                    child: Column(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        showDetails(),
                        printLayout(listPrint),
                      ],
                    ),
                  ),
                ),
              ),
              Container(
                margin: const EdgeInsets.fromLTRB(5, 10, 5, 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    InkWell(
                      child: Container(
                        height: 45,
                        width: (screenWidth / 3) - 25,
                        decoration: BoxDecoration(
                          color: GeneralColor.appColor,
                          borderRadius: BorderRadius.circular(10.0),
                        ),
                        child: Material(
                          color: Colors.transparent,
                          child: InkWell(
                            onTap: () async {

                              var type =await Common.getMachineType();
                              if(type.contains('MobiWire')){
                                _printToPos();
                              }else{
                                bool mobile = await isMobile();
                                if (mobile) {
                                  _printToBluetooth();

                                } else {

                                _getPrintDetails(int.parse(data.transactionNumber!));
                              }}
                              // getPrinterType().then((value) async {
                              //   value == "bluetooth"
                              //       ? getBluetooth()
                              //       :
                              //
                              //   // await Common.platform.invokeMethod('print' + 'PrintBody', '');
                              //   // serviceName.contains("كهرباء")
                              //   //         ? _printToElecPos()
                              //   //         : serviceName.contains("كروت غاز") ||
                              //   //                 serviceID == "752"||
                              //   //                 serviceID == "753"||
                              //   //                 serviceID == "754"||
                              //   //                 serviceID == "2559"||
                              //   //                 serviceID == "2560"
                              //   //             ? _printToGasPos()
                              //   //             : _printToPos();
                              // });
                            },
                            child: Center(
                              child: Text(Translations.of(context)!.print,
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
                        width: (screenWidth / 3) - 25,
                        decoration: BoxDecoration(
                          color: GeneralColor.wGrey,
                          borderRadius: BorderRadius.circular(10.0),
                        ),
                        child: Material(
                          color: Colors.transparent,
                          child: InkWell(
                            onTap: () {
                              // Navigator.pushAndRemoveUntil<dynamic>(
                              //   context,
                              //   MaterialPageRoute<dynamic>(
                              //     builder: (BuildContext context) =>
                              //         Home(),
                              //   ),
                              //   (route) =>
                              //       false,
                              // );
                              saveAndShare();
                            },
                            child: Center(
                              child: Text(Translations.of(context)!.share,
                                  style: TextStyle(
                                    color: GeneralColor.appColor,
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
                        width: (screenWidth / 3) - 25,
                        decoration: BoxDecoration(
                          color: Colors.red,
                          borderRadius: BorderRadius.circular(10.0),
                        ),
                        child: Material(
                          color: Colors.transparent,
                          child: InkWell(
                            onTap: () {
                              Navigator.pop(context);
                              // Navigator.pop(context);
                            },
                            child: Center(
                              child: Text("خروج",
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
            ],
          ),
        ),
      ),
    );
  }

  Widget printLayout(List<DetailsPayModel> list) {
    return Stack(children: [
      RepaintBoundary(
        key: _key,
        child: Screenshot(
          controller: screenshotController,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 5.0, horizontal: 15),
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
                      serviceName,
                      style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          color: GeneralColor.black),
                    ),
                  ),
                  isCard
                      ? SizedBox(
                          width: 150,
                          child: Column(
                            children: [
                              SizedBox(
                                width: 150,
                                child: Text(
                                  Translations.of(context)!.chargeCode,
                                  style: TextStyle(
                                      color: GeneralColor.black,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 10),
                                ),
                              ),
                              Container(
                                child: Text(
                                  data.cardVM!.code ?? "",
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                      color: GeneralColor.black,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 14),
                                ),
                              ),
                            ],
                          ))
                      : const SizedBox(
                          width: 150,
                        ),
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
                        "${Translations.of(context)!.date} : ${data.printBill!.date}",
                        style: TextStyle(
                            fontSize: 9,
                            fontWeight: FontWeight.bold,
                            color: GeneralColor.black),
                      )),
                  SizedBox(
                      width: 150,
                      child: Text(
                        "${Translations.of(context)!.time} : ${data.printBill!.time} ",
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
                        data.printBill!.descriptionAr!.isEmpty
                            ? Container()
                            : Column(
                                children: [
                                  Container(
                                    alignment: Alignment.center,
                                    margin:
                                        const EdgeInsets.fromLTRB(0, 0, 0, 5),
                                    child: Text(
                                      data.printBill!.descriptionAr!,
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
                          "Powered by " + data.printBill!.poweredByAr!,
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
      Positioned.fill(child: Container(color: Colors.white)),
    ]);
  }

  Widget showDetails() {
    MediaQueryData mediaQuery = MediaQuery.of(context);
    double screenWidth = MediaQuery.of(context).size.width;
    List<DetailsPayModel> list = getListDetailsPay(false, data);

    return isCard
        ? MediaQuery.removePadding(
            context: context,
            removeTop: true,
            child: Column(
              children: [
                Column(
                  children: [
                    Column(
                      children: [
                        Center(
                          child: Image.asset(
                            "assets/images/app_logo.png",
                            height: 100,
                            width: 200,
                          ),
                        ),
                        // Container(
                        //   margin: const EdgeInsets.fromLTRB(0, 0, 0, 0),
                        //   child: Text(
                        //     Translations.of(context)!.appName,
                        //     textAlign: TextAlign.center,
                        //     style: TextStyle(
                        //       color: Colors.black,
                        //       fontSize: FontSizeFile.m_size,
                        //       fontWeight: FontWeight.w700,
                        //     ),
                        //   ),
                        // ),
                        Container(
                          margin: const EdgeInsets.fromLTRB(0, 0, 0, 5),
                          child: Text(
                            serviceName,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: FontSizeFile.m_size,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        Container(
                          margin: const EdgeInsets.fromLTRB(0, 5, 0, 0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                Translations.of(context)!.operDate,
                                style: TextStyle(
                                    color: GeneralColor.black,
                                    fontWeight: FontWeight.w700,
                                    fontSize: FontSizeFile.xs_size),
                              ),
                              Text(
                                data.date!,
                                style: TextStyle(
                                    color: GeneralColor.black,
                                    fontWeight: FontWeight.w700,
                                    fontSize: FontSizeFile.xs_size),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          margin: const EdgeInsets.fromLTRB(0, 0, 0, 5),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                Translations.of(context)!.operTime,
                                style: TextStyle(
                                    color: GeneralColor.black,
                                    fontWeight: FontWeight.w700,
                                    fontSize: FontSizeFile.xs_size),
                              ),
                              Text(
                                data.time!,
                                style: TextStyle(
                                    color: GeneralColor.black,
                                    fontWeight: FontWeight.w700,
                                    fontSize: FontSizeFile.xs_size),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          margin: const EdgeInsets.fromLTRB(0, 0, 0, 5),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                Translations.of(context)!.serviceCode,
                                style: TextStyle(
                                    color: GeneralColor.black,
                                    fontWeight: FontWeight.w700,
                                    fontSize: FontSizeFile.xs_size),
                              ),
                              Text(
                                serviceID,
                                style: TextStyle(
                                    color: GeneralColor.black,
                                    fontWeight: FontWeight.w700,
                                    fontSize: FontSizeFile.xs_size),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          margin: const EdgeInsets.fromLTRB(0, 0, 0, 5),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                Translations.of(context)!.accNumber,
                                style: TextStyle(
                                    color: GeneralColor.black,
                                    fontWeight: FontWeight.w700,
                                    fontSize: FontSizeFile.xs_size),
                              ),
                              Text(
                                data.printBill!.userCode!.toString(),
                                style: TextStyle(
                                    color: GeneralColor.black,
                                    fontWeight: FontWeight.w700,
                                    fontSize: FontSizeFile.xs_size),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          margin: const EdgeInsets.fromLTRB(0, 0, 0, 5),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                Translations.of(context)!.operNumber,
                                style: TextStyle(
                                    color: GeneralColor.black,
                                    fontWeight: FontWeight.w700,
                                    fontSize: FontSizeFile.xs_size),
                              ),
                              Text(
                                data.printBill!.transactionId.toString(),
                                style: TextStyle(
                                    color: GeneralColor.black,
                                    fontWeight: FontWeight.w700,
                                    fontSize: FontSizeFile.xs_size),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          margin: const EdgeInsets.fromLTRB(0, 0, 0, 5),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                Translations.of(context)!.refNumber,
                                style: TextStyle(
                                    color: GeneralColor.black,
                                    fontWeight: FontWeight.w700,
                                    fontSize: FontSizeFile.xs_size),
                              ),
                              Text(
                                data.printBill!.refNumber.toString(),
                                style: TextStyle(
                                    color: GeneralColor.black,
                                    fontWeight: FontWeight.w700,
                                    fontSize: FontSizeFile.xs_size),
                              ),
                            ],
                          ),
                        ),

                        Container(
                          margin: const EdgeInsets.fromLTRB(0, 0, 0, 5),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                Translations.of(context)!.successProcess,
                                style: TextStyle(
                                    color: GeneralColor.black,
                                    fontWeight: FontWeight.w700,
                                    fontSize: FontSizeFile.s_size),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    isCard
                        ? Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                width: screenWidth,
                                child: Text(
                                  Translations.of(context)!.chargeCode,
                                  style: TextStyle(
                                      color: GeneralColor.black,
                                      fontWeight: FontWeight.w700,
                                      fontSize: FontSizeFile.xs_size),
                                ),
                              ),
                              Container(
                                child: Text(
                                  data.cardVM!.code ?? "",
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                      color: GeneralColor.black,
                                      fontWeight: FontWeight.w700,
                                      fontSize: FontSizeFile.l_size),
                                ),
                              ),
                              // Container(
                              //   margin: const EdgeInsets.fromLTRB(5, 5, 5, 5),
                              //   child: Text(
                              //     Translations.of(context)!.serial,
                              //     style: TextStyle(
                              //         color: GeneralColor.black,
                              //         fontWeight: FontWeight.w700,
                              //         fontSize: FontSizeFile.xs_size),
                              //   ),
                              // ),
                              // Container(
                              //   margin: const EdgeInsets.fromLTRB(5, 5, 5, 5),
                              //   child: Text(
                              //     data.cardVM!.serial! ?? "",
                              //     textAlign: TextAlign.center,
                              //     style: TextStyle(
                              //         color: GeneralColor.black,
                              //         fontWeight: FontWeight.w700,
                              //         fontSize: FontSizeFile.m_size),
                              //   ),
                              // ),
                            ],
                          )
                        : Container(),
                    MediaQuery.removePadding(
                      context: context,
                      removeTop: true,
                      child: ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: list.length,
                        itemBuilder: (context, index) =>
                            DetailsPrintTile(list[index]),
                      ),
                    ),
                    Column(
                      children: [
                        data.printBill!.descriptionAr!.isEmpty
                            ? Container()
                            : Column(
                                children: [
                                  Container(
                                    alignment: Alignment.center,
                                    width: screenWidth,
                                    margin:
                                        const EdgeInsets.fromLTRB(0, 0, 0, 5),
                                    child: Text(
                                      data.printBill!.descriptionAr!,
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                          color: GeneralColor.black,
                                          fontWeight: FontWeight.w700,
                                          fontSize: FontSizeFile.s_size),
                                    ),
                                  ),
                                  Divider(
                                    height: 8,
                                    color: GeneralColor.black,
                                  ),
                                ],
                              ),
                        Text(
                          "Powered by " + data.printBill!.poweredByAr!,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              color: GeneralColor.black,
                              fontWeight: FontWeight.w700,
                              fontSize: FontSizeFile.s_size),
                        ),
                        // Divider(
                        //   height: 8,
                        //   color: GeneralColor.black,
                        // )
                      ],
                    ),
                  ],
                ),
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: data.cardList!.length,
                  itemBuilder: (context, index) {
                    List<DetailsPayModel> list =
                        getListDetailsPay(false, data.cardList![index]);
                    return Column(
                      children: [
                        Column(
                          children: [
                            Center(
                              child: Image.asset(
                                "assets/images/app_logo.png",
                                height: 100,
                                width: 200,
                              ),
                            ),
                            // Container(
                            //   margin: const EdgeInsets.fromLTRB(0, 0, 0, 0),
                            //   child: Text(
                            //     Translations.of(context)!.appName,
                            //     textAlign: TextAlign.center,
                            //     style: TextStyle(
                            //       color: Colors.black,
                            //       fontSize: FontSizeFile.m_size,
                            //       fontWeight: FontWeight.w700,
                            //     ),
                            //   ),
                            // ),
                            Container(
                              margin: const EdgeInsets.fromLTRB(0, 0, 0, 5),
                              child: Text(
                                serviceName,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: FontSizeFile.m_size,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                            Container(
                              margin: const EdgeInsets.fromLTRB(0, 5, 0, 0),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    Translations.of(context)!.operDate,
                                    style: TextStyle(
                                        color: GeneralColor.black,
                                        fontWeight: FontWeight.w700,
                                        fontSize: FontSizeFile.xs_size),
                                  ),
                                  Text(
                                    data.date!,
                                    style: TextStyle(
                                        color: GeneralColor.black,
                                        fontWeight: FontWeight.w700,
                                        fontSize: FontSizeFile.xs_size),
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              margin: const EdgeInsets.fromLTRB(0, 0, 0, 5),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    Translations.of(context)!.operTime,
                                    style: TextStyle(
                                        color: GeneralColor.black,
                                        fontWeight: FontWeight.w700,
                                        fontSize: FontSizeFile.xs_size),
                                  ),
                                  Text(
                                    data.time!,
                                    style: TextStyle(
                                        color: GeneralColor.black,
                                        fontWeight: FontWeight.w700,
                                        fontSize: FontSizeFile.xs_size),
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              margin: const EdgeInsets.fromLTRB(0, 0, 0, 5),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    Translations.of(context)!.serviceCode,
                                    style: TextStyle(
                                        color: GeneralColor.black,
                                        fontWeight: FontWeight.w700,
                                        fontSize: FontSizeFile.xs_size),
                                  ),
                                  Text(
                                    serviceID,
                                    style: TextStyle(
                                        color: GeneralColor.black,
                                        fontWeight: FontWeight.w700,
                                        fontSize: FontSizeFile.xs_size),
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              margin: const EdgeInsets.fromLTRB(0, 0, 0, 5),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    Translations.of(context)!.accNumber,
                                    style: TextStyle(
                                        color: GeneralColor.black,
                                        fontWeight: FontWeight.w700,
                                        fontSize: FontSizeFile.xs_size),
                                  ),
                                  Text(
                                    data.printBill!.userCode!.toString(),
                                    style: TextStyle(
                                        color: GeneralColor.black,
                                        fontWeight: FontWeight.w700,
                                        fontSize: FontSizeFile.xs_size),
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              margin: const EdgeInsets.fromLTRB(0, 0, 0, 5),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    Translations.of(context)!.operNumber,
                                    style: TextStyle(
                                        color: GeneralColor.black,
                                        fontWeight: FontWeight.w700,
                                        fontSize: FontSizeFile.xs_size),
                                  ),
                                  Text(
                                    data.printBill!.transactionId.toString(),
                                    style: TextStyle(
                                        color: GeneralColor.black,
                                        fontWeight: FontWeight.w700,
                                        fontSize: FontSizeFile.xs_size),
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              margin: const EdgeInsets.fromLTRB(0, 0, 0, 5),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    Translations.of(context)!.successProcess,
                                    style: TextStyle(
                                        color: GeneralColor.black,
                                        fontWeight: FontWeight.w700,
                                        fontSize: FontSizeFile.s_size),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        isCard
                            ? Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Container(
                                    width: screenWidth,
                                    child: Text(
                                      Translations.of(context)!.chargeCode,
                                      style: TextStyle(
                                          color: GeneralColor.black,
                                          fontWeight: FontWeight.w700,
                                          fontSize: FontSizeFile.xs_size),
                                    ),
                                  ),
                                  Container(
                                    child: Text(
                                      data.cardList![index].cardVM!.code ?? "",
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                          color: GeneralColor.black,
                                          fontWeight: FontWeight.w700,
                                          fontSize: FontSizeFile.l_size),
                                    ),
                                  ),
                                  // Container(
                                  //   margin: const EdgeInsets.fromLTRB(5, 5, 5, 5),
                                  //   child: Text(
                                  //     Translations.of(context)!.serial,
                                  //     style: TextStyle(
                                  //         color: GeneralColor.black,
                                  //         fontWeight: FontWeight.w700,
                                  //         fontSize: FontSizeFile.xs_size),
                                  //   ),
                                  // ),
                                  // Container(
                                  //   margin: const EdgeInsets.fromLTRB(5, 5, 5, 5),
                                  //   child: Text(
                                  //     data.cardVM!.serial! ?? "",
                                  //     textAlign: TextAlign.center,
                                  //     style: TextStyle(
                                  //         color: GeneralColor.black,
                                  //         fontWeight: FontWeight.w700,
                                  //         fontSize: FontSizeFile.m_size),
                                  //   ),
                                  // ),
                                ],
                              )
                            : Container(),
                        MediaQuery.removePadding(
                          context: context,
                          removeTop: true,
                          child: ListView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: list.length,
                            itemBuilder: (context, index) =>
                                DetailsPrintTile(list[index]),
                          ),
                        ),
                        Column(
                          children: [
                            data.printBill!.descriptionAr!.isEmpty
                                ? Container()
                                : Column(
                                    children: [
                                      Container(
                                        alignment: Alignment.center,
                                        width: screenWidth,
                                        margin: const EdgeInsets.fromLTRB(
                                            0, 0, 0, 5),
                                        child: Text(
                                          data.printBill!.descriptionAr!,
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                              color: GeneralColor.black,
                                              fontWeight: FontWeight.w700,
                                              fontSize: FontSizeFile.s_size),
                                        ),
                                      ),
                                      Divider(
                                        height: 8,
                                        color: GeneralColor.black,
                                      ),
                                    ],
                                  ),
                            Text(
                              "Powered by " + data.printBill!.poweredByAr!,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  color: GeneralColor.black,
                                  fontWeight: FontWeight.w700,
                                  fontSize: FontSizeFile.s_size),
                            ),
                            // Divider(
                            //   height: 8,
                            //   color: GeneralColor.black,
                            // )
                          ],
                        ),
                      ],
                    );
                  },
                ),
              ],
            ),
          )
        : Column(
            children: [
              Column(
                children: [
                  Center(
                    child: Image.asset(
                      "assets/images/app_logo.png",
                      height: 100,
                      width: 200,
                    ),
                  ),
                  // Container(
                  //   margin: const EdgeInsets.fromLTRB(0, 0, 0, 0),
                  //   child: Text(
                  //     Translations.of(context)!.appName,
                  //     textAlign: TextAlign.center,
                  //     style: TextStyle(
                  //       color: Colors.black,
                  //       fontSize: FontSizeFile.m_size,
                  //       fontWeight: FontWeight.w700,
                  //     ),
                  //   ),
                  // ),
                  Container(
                    margin: const EdgeInsets.fromLTRB(0, 0, 0, 5),
                    child: Text(
                      serviceName,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: FontSizeFile.m_size,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.fromLTRB(0, 5, 0, 0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          Translations.of(context)!.operDate,
                          style: TextStyle(
                              color: GeneralColor.black,
                              fontWeight: FontWeight.w700,
                              fontSize: FontSizeFile.xs_size),
                        ),
                        Text(
                          data.date!,
                          style: TextStyle(
                              color: GeneralColor.black,
                              fontWeight: FontWeight.w700,
                              fontSize: FontSizeFile.xs_size),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.fromLTRB(0, 0, 0, 5),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          Translations.of(context)!.operTime,
                          style: TextStyle(
                              color: GeneralColor.black,
                              fontWeight: FontWeight.w700,
                              fontSize: FontSizeFile.xs_size),
                        ),
                        Text(
                          data.time!,
                          style: TextStyle(
                              color: GeneralColor.black,
                              fontWeight: FontWeight.w700,
                              fontSize: FontSizeFile.xs_size),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.fromLTRB(0, 0, 0, 5),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          Translations.of(context)!.serviceCode,
                          style: TextStyle(
                              color: GeneralColor.black,
                              fontWeight: FontWeight.w700,
                              fontSize: FontSizeFile.xs_size),
                        ),
                        Text(
                          serviceID,
                          style: TextStyle(
                              color: GeneralColor.black,
                              fontWeight: FontWeight.w700,
                              fontSize: FontSizeFile.xs_size),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.fromLTRB(0, 0, 0, 5),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          Translations.of(context)!.accNumber,
                          style: TextStyle(
                              color: GeneralColor.black,
                              fontWeight: FontWeight.w700,
                              fontSize: FontSizeFile.xs_size),
                        ),
                        Text(
                          data.printBill!.userCode!.toString(),
                          style: TextStyle(
                              color: GeneralColor.black,
                              fontWeight: FontWeight.w700,
                              fontSize: FontSizeFile.xs_size),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.fromLTRB(0, 0, 0, 5),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          Translations.of(context)!.operNumber,
                          style: TextStyle(
                              color: GeneralColor.black,
                              fontWeight: FontWeight.w700,
                              fontSize: FontSizeFile.xs_size),
                        ),
                        Text(
                          data.printBill!.transactionId.toString(),
                          style: TextStyle(
                              color: GeneralColor.black,
                              fontWeight: FontWeight.w700,
                              fontSize: FontSizeFile.xs_size),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.fromLTRB(0, 0, 0, 5),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          Translations.of(context)!.successProcess,
                          style: TextStyle(
                              color: GeneralColor.black,
                              fontWeight: FontWeight.w700,
                              fontSize: FontSizeFile.s_size),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              isCard
                  ? Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: screenWidth,
                          child: Text(
                            Translations.of(context)!.chargeCode,
                            style: TextStyle(
                                color: GeneralColor.black,
                                fontWeight: FontWeight.w700,
                                fontSize: FontSizeFile.xs_size),
                          ),
                        ),
                        Container(
                          child: Text(
                            data.cardVM!.code ?? "",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                                color: GeneralColor.black,
                                fontWeight: FontWeight.w700,
                                fontSize: FontSizeFile.l_size),
                          ),
                        ),
                        // Container(
                        //   margin: const EdgeInsets.fromLTRB(5, 5, 5, 5),
                        //   child: Text(
                        //     Translations.of(context)!.serial,
                        //     style: TextStyle(
                        //         color: GeneralColor.black,
                        //         fontWeight: FontWeight.w700,
                        //         fontSize: FontSizeFile.xs_size),
                        //   ),
                        // ),
                        // Container(
                        //   margin: const EdgeInsets.fromLTRB(5, 5, 5, 5),
                        //   child: Text(
                        //     data.cardVM!.serial! ?? "",
                        //     textAlign: TextAlign.center,
                        //     style: TextStyle(
                        //         color: GeneralColor.black,
                        //         fontWeight: FontWeight.w700,
                        //         fontSize: FontSizeFile.m_size),
                        //   ),
                        // ),
                      ],
                    )
                  : Container(),
              MediaQuery.removePadding(
                context: context,
                removeTop: true,
                child: ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: list.length,
                  itemBuilder: (context, index) =>
                      DetailsPrintTile(list[index]),
                ),
              ),
              Column(
                children: [
                  data.printBill!.descriptionAr!.isEmpty
                      ? Container()
                      : Column(
                          children: [
                            Container(
                              alignment: Alignment.center,
                              width: screenWidth,
                              margin: const EdgeInsets.fromLTRB(0, 0, 0, 5),
                              child: Text(
                                data.printBill!.descriptionAr!,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                    color: GeneralColor.black,
                                    fontWeight: FontWeight.w700,
                                    fontSize: FontSizeFile.s_size),
                              ),
                            ),
                            Divider(
                              height: 8,
                              color: GeneralColor.black,
                            ),
                          ],
                        ),
                  Text(
                    "Powered by " + data.printBill!.poweredByAr!,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        color: GeneralColor.black,
                        fontWeight: FontWeight.w700,
                        fontSize: FontSizeFile.s_size),
                  ),
                  // Divider(
                  //   height: 8,
                  //   color: GeneralColor.black,
                  // )
                ],
              ),
            ],
          );
  }

  List<DetailsPayModel> getListDetailsPay(bool isPrint, data) {
    List<DetailsPayModel> list = [];
    if (!isPrint) {
      DetailsPayModel detailsPayModel = DetailsPayModel(
          key: Translations.of(context)!.serviceName,
          value: serviceName.toString(),
          isSeperator: false);
      list.add(detailsPayModel);
    }

    if (isPrint) {
      // detailsPayModel = DetailsPayModel(key: "", value: "", isSeperator: true);
      // list.add(detailsPayModel);

      DetailsPayModel detailsPayModel = DetailsPayModel(
          key: Translations.of(context)!.centerNumber,
          value: "${data.printBill!.userCode}",
          isSeperator: false);
      list.add(detailsPayModel);

      detailsPayModel = DetailsPayModel(
          key: Translations.of(context)!.centerName,
          value: "${data.printBill!.fullName}",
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
          value: data.transactionNumber.toString(),
          isSeperator: false);
      list.add(detailsPayModel);

      detailsPayModel = DetailsPayModel(
          key: Translations.of(context)!.refNumber,
          value: data.refTransactionNumber.toString(),
          isSeperator: false);
      list.add(detailsPayModel);

      detailsPayModel =
          DetailsPayModel(key: "--", value: "", isSeperator: true);
      list.add(detailsPayModel);
    }

    double total = data.amount! + data.serviceCost!;
    String number = total.toStringAsFixed(3);
    if (!isCard) {
      if (data.printBill!.printServiceDetailes!.isNotEmpty) {
        for (int i = 0; i < data.printBill!.printServiceDetailes!.length; i++) {
          DetailsPayModel detailsPayModel = DetailsPayModel(
              key: data.printBill!.printServiceDetailes!.elementAt(i).key,
              value: data.printBill!.printServiceDetailes!.elementAt(i).value,
              isSeperator: data.printBill!.printServiceDetailes!
                  .elementAt(i)
                  .isSeperator);
          list.add(detailsPayModel);
        }
      }
    }

    // if (list[list.length - 1].isSeperator == true) {
    // } else {
    //   DetailsPayModel detailsPayModel =
    //       DetailsPayModel(key: "", value: "", isSeperator: true);
    //   list.add(detailsPayModel);
    // }

    DetailsPayModel detailsPayModel = DetailsPayModel(
        key: Translations.of(context)!.amount,
        value: data.printBill!.amount.toString(),
        isSeperator: false);

    list.add(detailsPayModel);
    detailsPayModel = DetailsPayModel(
        key: Translations.of(context)!.serviceCost,
        value: data.printBill!.serviceCost.toString(),
        isSeperator: false);
    list.add(detailsPayModel);
    detailsPayModel = DetailsPayModel(
        key: Translations.of(context)!.totalAmount,
        value: number,
        isSeperator: false);
    list.add(detailsPayModel);

    // detailsPayModel = DetailsPayModel(key: "", value: "", isSeperator: true);
    // list.add(detailsPayModel);
    // (data.printBill!.refNumber == null || data.printBill!.refNumber == "")
    //     ? null
    //     : detailsPayModel = DetailsPayModel(
    //         key: Translations.of(context)!.refNumber,
    //         value: data.printBill!.refNumber ?? "",
    //         isSeperator: false);
    //
    // (data.printBill!.refNumber == null || data.printBill!.refNumber == "")
    //     ? null
    //     : list.add(detailsPayModel);

    if (!isPrint) {
      detailsPayModel = DetailsPayModel(
          key: Translations.of(context)!.acceptedNumber,
          value: data.approvalNumber ?? "",
          isSeperator: false);
      list.add(detailsPayModel);

      detailsPayModel = DetailsPayModel(
          key: Translations.of(context)!.serviceCode,
          value: serviceID,
          isSeperator: false);

      list.add(detailsPayModel);
    }
    detailsPayModel = DetailsPayModel(key: "", value: "", isSeperator: true);
    list.add(detailsPayModel);

    return list;
  }

  Future<String> getPrinterType() async {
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
    // print("state conneected $result");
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
                          print("II" + image.toString());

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
    double screenWidth = MediaQuery.of(context).size.width;

    return Container(
      alignment: Alignment.center,
      color: Colors.white,
      child: Text(
        "",
        textAlign: TextAlign.center,
        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
      ),
    );
  }

  saveAndShare() async {
    ShareFilesAndScreenshotWidgets().shareScreenshot(
        _key, 800, "Receipt", "Receipt.png", "image/png",
        text: "تفاصيل إيصال الدفع من ${widget.serviceName}");
    // await Permission.storage.request();
    // await Permission.accessMediaLocation.request();
    // // await Permission.manageExternalStorage.request();
    //
    // RenderRepaintBoundary bound =
    //     _key.currentContext!.findRenderObject() as RenderRepaintBoundary;
    //
    // ui.Image image = await bound.toImage(pixelRatio: 4.0);
    // ByteData? byteData = await image.toByteData(format: ui.ImageByteFormat.png);
    // Uint8List pngBytes = byteData!.buffer.asUint8List();
    // // final bytes =
    // //     await screenshotController.captureFromWidget(showDetails());
    // // if (bytes == null) return;
    //
    // var directory = '/storage/emulated/0/Download';
    // File imagePath = File('$directory/$serviceName-${data.printBill!.refNumber.toString()}.png');
    // print(imagePath);
    // imagePath.writeAsBytes(pngBytes);
    //
    // await Share.shareFiles([imagePath.path]);
  }

  _getPrintDetails(int transactionId) {
    PrintBody body = PrintBody(transactionNumber: transactionId);

    Progress.show(context);
    BlocProvider.of<ServicesCubit>(context).mainPrint(
      context,
      body,

    );
  }
}
