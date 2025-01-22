import 'package:flutter/material.dart';
import 'package:mogapayment/Model/Response/SellersResponse/LinkDevices/GetLoggedSessionsResponse.dart';
import 'package:mogapayment/Repositry/SellersRepositry.dart';
import 'package:mogapayment/Ui/Screens/SellersServices/LinkCompanies/LinkNewDevice.dart';
import 'package:mogapayment/Ui/Utils/AppBarCustom.dart';
import 'package:mogapayment/Ui/Utils/AppBarServices.dart';
import 'package:mogapayment/Ui/Utils/Progress.dart';
import 'package:mogapayment/Ui/Utils/RoundedButton.dart';
import 'package:mogapayment/Ui/Widgets/SellersServices/LinkedDevicesTile.dart';
import 'package:mogapayment/Utils/Colors/GeneralColor.dart';
import 'package:mogapayment/Utils/FontSizeFile.dart';
import 'package:mogapayment/Utils/Language/translation_strings.dart';

class LinkedDevices extends StatefulWidget {
  @override
  _LinkedDevices createState() => _LinkedDevices();
}

class _LinkedDevices extends State<LinkedDevices> {
  GetLoggedSessionsResponse? getLoggedSessionsResponse;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getLinkedDevices();
  }

  @override
  Widget build(BuildContext context) {
    MediaQueryData mediaQuery = MediaQuery.of(context);
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    double marginTop = mediaQuery.padding.top;
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Column(
        children: [
          Container(
            margin: EdgeInsets.fromLTRB(0, marginTop, 0, 10),
            child: AppBarCustom(
              Translations.of(context)!.linkApiCompany,
              () {
                Navigator.pop(context);
              },
            ),
          ),
          Expanded(
            child: Container(
              color: GeneralColor.wGrey,
              width: screenWidth,
              height: screenHeight,
              child: Column(
                children: [
                  Container(
                    margin: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        Container(
                          child: Image.asset(
                            "assets/images/app_logo.png",
                            height: 150,
                            width: 250,
                          ),
                        ),
                        Container(
                          margin: const EdgeInsets.fromLTRB(10, 30, 10, 15),
                          child: RoundedButton(
                              Translations.of(context)!.linkNewDevice, () async {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => LinkNewDevice()));
                          }, GeneralColor.green, GeneralColor.white),
                        ),
                        Container(
                          child: Center(
                            child: getLoggedSessionsResponse == null
                                ? Container()
                                : SingleChildScrollView(
                                    physics: const ClampingScrollPhysics(),
                                    child: Container(
                                      margin:
                                          const EdgeInsets.symmetric(vertical: 5,horizontal: 5),
                                      child: MediaQuery.removePadding(
                                        context: context,
                                        removeTop: true,
                                        child: ListView.builder(
                                          physics:
                                              const NeverScrollableScrollPhysics(),
                                          shrinkWrap: true,
                                          itemCount: getLoggedSessionsResponse!
                                              .data!.length,
                                          itemBuilder: (context, index) =>
                                              LinkedDevicesTile(
                                                  getLoggedSessionsResponse!
                                                      .data![index]),
                                        ),
                                      ),
                                    ),
                                  ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Expanded(child: child)
                  // Row(
                  //   children: [
                  //     Expanded(
                  //       child: FittedBox(
                  //         fit: BoxFit.scaleDown,
                  //         child: Padding(
                  //           padding: const EdgeInsets.all(8.0),
                  //           child: Text(
                  //             "جميع الحقوق محفوظة لشركة موجة لخدمات الدفع الالكترونى ",
                  //             style: TextStyle(
                  //               fontWeight: FontWeight.w700,
                  //               color: GeneralColor.appColor,
                  //               fontSize: FontSizeFile.m_size,
                  //             ),
                  //             textAlign: TextAlign.center,
                  //           ),
                  //         ),
                  //       ),
                  //     ),
                  //   ],
                  // ),
                  // Row(
                  //   children: [
                  //     Expanded(
                  //       child: FittedBox(
                  //         fit: BoxFit.scaleDown,
                  //         child: Text(
                  //           " Powered By Mogapayment",
                  //           style: TextStyle(
                  //             fontWeight: FontWeight.w700,
                  //             color: GeneralColor.appColor,
                  //             fontSize: FontSizeFile.m_size,
                  //           ),
                  //           textAlign: TextAlign.center,
                  //         ),
                  //       ),
                  //     ),
                  //   ],
                  // ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  getLinkedDevices() {
    getLinkedDevicesApi().then((value) {
      setState(() {
        getLoggedSessionsResponse = value;
      });
    }).catchError((onError) {
      getLinkedDevices();
      print(onError);
    });
  }
}
