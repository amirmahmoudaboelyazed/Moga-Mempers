import 'package:mogapayment/Ui/Screens/Settings/SettingsCategory.dart';
import 'package:mogapayment/Ui/Utils/AppBarCustom.dart';
import 'package:mogapayment/Ui/Screens/Home/Home.dart';
import 'package:mogapayment/Ui/Utils/RoundedButton.dart';
import 'package:mogapayment/Utils/Colors/GeneralColor.dart';
import 'package:mogapayment/Utils/Common.dart';
import 'package:mogapayment/Utils/FontSizeFile.dart';
import 'package:mogapayment/Utils/Language/translation_strings.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PrinterSettings extends StatefulWidget {
  String printer;

  PrinterSettings(this.printer);

  @override
  _PrinterSettings createState() => _PrinterSettings(printer);
}

class _PrinterSettings extends State<PrinterSettings> {
  int val = -1;

  String printer;
  bool appAlertVoice = false;
  bool reportsDisplay = false;
  _PrinterSettings(this.printer);

  @override
  void initState() {
    super.initState();
    if (printer == "bluetooth") {
      val = 1;
    } else {
      val = 2;
    }
    getAppOptions();
  }
  getAppOptions() async {
    SharedPreferences _prefs = await SharedPreferences.getInstance();
    appAlertVoice = await _prefs.getBool(Common.appAlertVoice) ?? true;
    setState(() {});
  }
  setAppAlertVoice(appAlertVoice) async {
    SharedPreferences _prefs = await SharedPreferences.getInstance();
    await _prefs.setBool(Common.appAlertVoice, appAlertVoice);
  }

  getReportsOptions() async {
    SharedPreferences _prefs = await SharedPreferences.getInstance();
    reportsDisplay = await _prefs.getBool(Common.ReportsDisplay) ?? false;
    setState(() {});
  }

  setReportsOption(reportsDisplay) async {
    SharedPreferences _prefs = await SharedPreferences.getInstance();
    await _prefs.setBool(Common.ReportsDisplay, reportsDisplay);
  }

  @override
  Widget build(BuildContext context) {
    MediaQueryData mediaQuery = MediaQuery.of(context);
    double marginTop = mediaQuery.padding.top;
    return Scaffold(
      backgroundColor: GeneralColor.wGrey,
      body: Column(
        children: [
          Container(
            margin: EdgeInsets.fromLTRB(0, marginTop, 0, 10),
            child: AppBarCustom('إعدادات التطبيق', () {
              Navigator.pop(context);
            }),
          ),
          Container(
            margin: const EdgeInsets.all(10),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                // Text(
                //   'إعدادات الطباعة',
                //   style: TextStyle(
                //       color: GeneralColor.black,
                //       fontWeight: FontWeight.w700,
                //       fontSize: FontSizeFile.m_size),
                // ),
                // Container(
                //   width: MediaQuery.of(context).size.width,
                //   padding: const EdgeInsets.all(15),
                //   child: Column(
                //     children: [
                //       Container(
                //         width: MediaQuery.of(context).size.width,
                //         child: Text(
                //           Translations.of(context)!.choosePrinter,
                //           style: TextStyle(
                //               color: GeneralColor.appColor,
                //               fontWeight: FontWeight.w700,
                //               fontSize: FontSizeFile.s_size),
                //         ),
                //       ),
                //       Row(
                //         children: [
                //           Radio(
                //             value: 1,
                //             groupValue: val,
                //             onChanged: (int? value) {
                //               setState(() {
                //                 val = value!;
                //               });
                //             },
                //             activeColor: GeneralColor.appColor,
                //           ),
                //           Text(
                //             Translations.of(context)!.bluetoothPrinter,
                //             style: TextStyle(
                //                 color: GeneralColor.black,
                //                 fontWeight: FontWeight.w700,
                //                 fontSize: FontSizeFile.xs_size),
                //           ),
                //         ],
                //       ),
                //       Row(
                //         children: [
                //           Radio(
                //             value: 2,
                //             groupValue: val,
                //             onChanged: (int? value) {
                //               setState(() {
                //                 val = value!;
                //               });
                //             },
                //             activeColor: GeneralColor.appColor,
                //           ),
                //           Text(
                //             Translations.of(context)!.mobiwirePrinter,
                //             style: TextStyle(
                //                 color: GeneralColor.black,
                //                 fontWeight: FontWeight.w700,
                //                 fontSize: FontSizeFile.xs_size),
                //           ),
                //         ],
                //       ),
                //       const Padding(padding: EdgeInsets.fromLTRB(0, 25, 0, 0)),
                //       Container(
                //         width: mediaQuery.size.width/2,
                //         child: RoundedButton(Translations.of(context)!.confirm, () {
                //           changePrinter();
                //         },  GeneralColor.appColor, GeneralColor.white),
                //       ),
                //     ],
                //   ),
                // ),

                // Text(
                //   'إعدادات عامة',
                //   style: TextStyle(
                //       color: GeneralColor.black,
                //       fontWeight: FontWeight.w700,
                //       fontSize: FontSizeFile.m_size),
                // ),

                Container(
                  margin: const EdgeInsets.fromLTRB(25, 10, 25, 15),
                  decoration: BoxDecoration(
                    color: GeneralColor.appColor,
                    borderRadius: BorderRadius.circular(25.0),
                  ),
                  child: Container(
                    margin: const EdgeInsets.fromLTRB(30, 1, 1, 1),
                    decoration: BoxDecoration(
                      color: GeneralColor.white,
                      borderRadius: BorderRadius.circular(25.0),
                    ),
                    child: Container(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'تنبيهات التطبيق',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                                color: GeneralColor.appColor,
                                fontWeight: FontWeight.w700,
                                fontSize: FontSizeFile.xs_size),
                          ),
                          Switch(
                            value: appAlertVoice,
                            onChanged: (bool value) {
                              setState(() {
                                appAlertVoice = value;
                                setAppAlertVoice(value);
                              });
                            },
                          ),
                        ],
                      ),
                      margin: const EdgeInsets.fromLTRB(20, 0, 20, 0),
                    ),
                  ),
                ),

                // Container(
                //   margin: const EdgeInsets.fromLTRB(25, 10, 25, 15),
                //   decoration: BoxDecoration(
                //     color: GeneralColor.appColor,
                //     borderRadius: BorderRadius.circular(25.0),
                //   ),
                //   child: Container(
                //     margin: const EdgeInsets.fromLTRB(30, 1, 1, 1),
                //     decoration: BoxDecoration(
                //       color: GeneralColor.white,
                //       borderRadius: BorderRadius.circular(25.0),
                //     ),
                //     child: Container(
                //       child: Row(
                //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
                //         children: [
                //           Text(
                //             'اظهار التقارير اليوم اولا',
                //             textAlign: TextAlign.center,
                //             style: TextStyle(
                //                 color: GeneralColor.appColor,
                //                 fontWeight: FontWeight.w700,
                //                 fontSize: FontSizeFile.xs_size),
                //           ),
                //           Switch(
                //             value: reportsDisplay,
                //             onChanged: (bool value) {
                //               setState(() {
                //                 reportsDisplay = value;
                //                 setReportsOption(value);
                //               });
                //             },
                //           ),
                //         ],
                //       ),
                //       margin: const EdgeInsets.fromLTRB(20, 0, 20, 0),
                //     ),
                //   ),
                // ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  changePrinter() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    if (val == 1) {
      prefs.setString(Common.PrinterType, "bluetooth");
    } else {
      prefs.setString(Common.PrinterType, "mobiwire");
    }

    Navigator.pop(context);
  }
}
