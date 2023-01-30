import 'package:flutter/material.dart';
import 'package:skycash/Model/General/DetailsPayModel.dart';
import 'package:skycash/Model/Response/ReportsResponse/PrintResponse.dart';
import 'package:skycash/Ui/Screens/Home/Home.dart';
import 'package:skycash/Ui/Screens/Reports/BillsReports/BillsReports.dart';

import 'package:skycash/Ui/Utils/AppBarCustom.dart';
import 'package:skycash/Ui/Widgets/Services/DetailsPayTile.dart';
import 'package:skycash/Utils/Colors/GeneralColor.dart';
import 'package:skycash/Utils/Common.dart';
import 'package:skycash/Utils/FontSizeFile.dart';
import 'package:skycash/Utils/Language/translation_strings.dart';
import 'package:esc_pos_utils/esc_pos_utils.dart';
import 'package:screenshot/screenshot.dart';
import 'package:image/image.dart' as im;
import 'dart:typed_data';
import 'package:bluetooth_thermal_printer/bluetooth_thermal_printer.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:io';
import 'package:flutter/rendering.dart';
import 'package:flutter/foundation.dart';
import 'package:share_plus/share_plus.dart';
import 'package:permission_handler/permission_handler.dart';

class CreditMovementsReportDetails extends StatefulWidget {
  Data data;

  CreditMovementsReportDetails(this.data);

  @override
  _CreditMovementsReportDetails createState() =>
      _CreditMovementsReportDetails(data);
}

class _CreditMovementsReportDetails
    extends State<CreditMovementsReportDetails> {
  Data data;
  List? availableBluetoothDevices = [];
  ScreenshotController screenshotController = ScreenshotController();
  ScreenshotController screenshotShareController = ScreenshotController();
  Uint8List? _imageFile;
  bool connected = false;

  _CreditMovementsReportDetails(this.data);

  @override
  Widget build(BuildContext context) {
    List<DetailsPayModel> listPrint = getListDetailsPay(true);
    MediaQueryData mediaQuery = MediaQuery.of(context);
    double marginTop = mediaQuery.padding.top;
    double screenWidth = MediaQuery.of(context).size.width;
    return Screenshot(
        controller: screenshotShareController,
        child: Scaffold(
      backgroundColor: GeneralColor.white,
      body: Column(
        children: [
          Container(
            margin: EdgeInsets.fromLTRB(0, marginTop, 0, 10),
            child: AppBarCustom(
              Translations.of(context)!.transactionsReports,
              () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (context) => BillsReports()));
              },
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              physics: const ClampingScrollPhysics(),
              child: Column(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      border: Border.all(width: 2, color: GeneralColor.appColor),
                      borderRadius: BorderRadius.circular(15.0),
                    ),
                    margin: const EdgeInsets.fromLTRB(15, 15, 15, 15),
                    child: showDetails(),
                  ),
                  Container(
                    margin: const EdgeInsets.fromLTRB(15, 10, 15, 0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        InkWell(
                          child: Container(
                            height: 45,
                            width: (screenWidth / 2) - 60,
                            decoration: BoxDecoration(
                              color: GeneralColor.appColor,
                              borderRadius: BorderRadius.circular(10.0),
                            ),
                            child: Material(
                              color: Colors.transparent,
                              child: InkWell(
                                onTap: () {
                                  getBluetooth();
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
                            width: (screenWidth / 2) - 60,
                            decoration: BoxDecoration(
                              color: GeneralColor.white,
                              borderRadius: BorderRadius.circular(10.0),
                            ),
                            child: Material(
                              color: Colors.transparent,
                              child: InkWell(
                                onTap: () {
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
                      ],
                    ),
                  ),
                  printLayout(listPrint),
                ],
              ),
            ),
          ),
        ],
      ),
    ),

    );
  }

  Widget printLayout(List<DetailsPayModel> list) {
    return Stack(children: [
      Screenshot(
        controller: screenshotController,
        child: Padding(
          padding: const EdgeInsets.all(5.0),
          child: Column(
            children: [
              Image.asset(
                'assets/images/app_logo.png',
                width: 120,
                height: 40,
              ),
              SizedBox(
                height: 25,
                child: Text(
                  "بايونيرز للدفع الالكتروني",
                  style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: GeneralColor.black),
                ),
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
                                margin: const EdgeInsets.fromLTRB(0, 3, 0, 3),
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
                    "${Translations.of(context)!.operTime} : ${data.time!}  ${data.date!}",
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
                                margin: const EdgeInsets.fromLTRB(0, 0, 0, 5),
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
      Positioned.fill(child: _showMainPage()),
    ]);
  }

  Widget showDetails(){
    List<DetailsPayModel> list = getListDetailsPay(false);

    return Container(
      padding: const EdgeInsets.fromLTRB(15, 15, 15, 15),
      child: MediaQuery.removePadding(
        context: context,
        removeTop: true,
        child: ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: list.length,
          itemBuilder: (context, index) =>
              DetailsPayTile(list[index]),
        ),
      ),
    );
  }
  List<DetailsPayModel> getListDetailsPay(bool isPrint) {
    List<DetailsPayModel> list = [];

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

    DetailsPayModel detailsPayModel = DetailsPayModel(
        key: Translations.of(context)!.amount, value: data.amount.toString(), isSeperator: false);
    list.add(detailsPayModel);
    detailsPayModel = DetailsPayModel(
        key: Translations.of(context)!.serviceCost,
        value: data.serviceCost.toString(),
        isSeperator: false);
    list.add(detailsPayModel);
    detailsPayModel = DetailsPayModel(
        key: Translations.of(context)!.commission,
        value: data.commission.toString(),
        isSeperator: false);
    list.add(detailsPayModel);
    detailsPayModel = DetailsPayModel(
        key: Translations.of(context)!.totalAmount,
        value: total.toString(),
        isSeperator: false);
    list.add(detailsPayModel);
    if(!isPrint) {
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
    }
    detailsPayModel = DetailsPayModel(
        key: Translations.of(context)!.refNumber,
        value: data.refNumber! ?? "",
        isSeperator: false);

    list.add(detailsPayModel);
    if (isPrint) {
      detailsPayModel = DetailsPayModel(key: "", value: "", isSeperator: true);
      list.add(detailsPayModel);

      detailsPayModel = DetailsPayModel(
          key: Translations.of(context)!.accNumber,
          value: "${data.userCode} ${data.fullName}",
          isSeperator: false);

      list.add(detailsPayModel);
      detailsPayModel = DetailsPayModel(
          key: Translations.of(context)!.operNumber,
          value: data.transactionId.toString(),
          isSeperator: false);
      list.add(detailsPayModel);
    }

    return list;
  }

  getPrinterType() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString(Common.PrinterType) ?? "bluetooth";
  }

  Future<void> getBluetooth() async {
    final List? bluetooths = await BluetoothThermalPrinter.getBluetooths;
    print("Print $bluetooths");
    setState(() {
      availableBluetoothDevices = bluetooths;
    });
    _showDevicesDialog();
  }

  Future<void> setConnect(String mac) async {
    final String? result = await BluetoothThermalPrinter.connect(mac);
    print("state conneected $result");
    if (result == "true") {
      setState(() {
        connected = true;
      });
    }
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
    String? isConnected = await BluetoothThermalPrinter.connectionStatus;
    if (isConnected == "true") {
      List<int> bytes = await getTicket();
      final result = await BluetoothThermalPrinter.writeBytes(bytes);
      Navigator.of(context, rootNavigator: true).pop();

      Navigator.pushAndRemoveUntil<dynamic>(
        context,
        MaterialPageRoute<dynamic>(
          builder: (BuildContext context) => Home(),
        ),
        (route) => false,
      );
      print("Print $result");
    } else {
      print("Print Error");
    }
  }

  Future<List<int>> getTicket() async {
    CapabilityProfile profile = await CapabilityProfile.load();
    final generator = Generator(PaperSize.mm80, profile);
    List<int> bytes = [];
    //Print Image//
    final im.Image? image = im.decodeImage(_imageFile!);
    //////////////////////
    bytes += generator.image(image!);
    bytes += generator.feed(5);
    return bytes;
  }

  refresh() {
    setState(() {});
  }

  _showMainPage() {
    double screenWidth = MediaQuery.of(context).size.width;

    return Container(
      alignment: Alignment.center,
      color: GeneralColor.wGrey,
      child: Text(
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

    final bytes =
    await screenshotShareController.captureFromWidget(showDetails());
    if (bytes == null) return;

    var directory = '/storage/emulated/0/Download';
    final imagePath =  File('$directory/transaction.png');
    imagePath.writeAsBytesSync(bytes);

    await Share.shareFiles([imagePath.path]);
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
