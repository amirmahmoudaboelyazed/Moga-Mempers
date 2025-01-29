import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mogapayment/Model/Response/SellersResponse/LinkDevices/GetLoggedSessionsResponse.dart';
import 'package:mogapayment/Model/Response/SellersResponse/LinkDevices/LinkWebDeviceResponse.dart';
import 'package:mogapayment/Repositry/SellersRepositry.dart';
import 'package:mogapayment/Ui/Screens/Authoriation/Login.dart';
import 'package:mogapayment/Ui/Screens/SellersServices/LinkCompanies/LinkNewDevice.dart';
import 'package:mogapayment/Ui/Screens/SellersServices/SellersServicesCategory.dart';
import 'package:mogapayment/Ui/Utils/AppBarCustom.dart';
import 'package:mogapayment/Ui/Utils/Progress.dart';
import 'package:mogapayment/Ui/Utils/RoundedButton.dart';
import 'package:mogapayment/Ui/Utils/UtilsFunctions.dart';
import 'package:mogapayment/Ui/Widgets/SellersServices/LinkedDevicesTile.dart';
import 'package:mogapayment/Utils/Colors/GeneralColor.dart';
import 'package:mogapayment/Utils/Common.dart';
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
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => SellersServicesCategory()));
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
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          child: Image.asset(
                            "assets/images/qr-scan.gif",
                            height: 150,
                            width: 250,
                          ),
                        ),
                        Text(
                          "يمكنك ربط تطبيق شركات API من خلال هذا اللينك",
                          style: TextStyle(
                              color: GeneralColor.black,
                              fontSize: FontSizeFile.xs_size,
                              fontWeight: FontWeight.bold),
                          textAlign: TextAlign.center,
                        ),
                        Container(
                          margin: const EdgeInsets.fromLTRB(10, 20, 10, 15),
                          child: RoundedButton(
                              Translations.of(context)!.linkNewDevice,
                              () async {
                                _scanQRCode();
                            // Navigator.push(
                            //     context,
                            //     MaterialPageRoute(
                            //         builder: (context) => LinkNewDevice()));
                          }, GeneralColor.green, GeneralColor.white),
                        ),
                        Container(
                          child: Center(
                            child: getLoggedSessionsResponse == null
                                ? Center(
                              child: CircularProgressIndicator(),
                            )
                                : SingleChildScrollView(
                                    physics: const ClampingScrollPhysics(),
                                    child: Container(
                                      margin: const EdgeInsets.symmetric(
                                          vertical: 5, horizontal: 5),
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

  Future<void> _scanQRCode() async {
    try {
      final String result = await Common.platform.invokeMethod("scanQRCode");
      setState(() {
        print("QR: $result");
        Progress.show(context);
        _sendDataToApi(result);
      });
    } on PlatformException catch (e) {
     print("Failed to scan: ${e.message}");
    }
  }

  Future<void> _sendDataToApi(String qrData) async {
    try {
      LinkWebDeviceResponse? linkWebDeviceResponse;
      final response = await linkNewDeviceApi(qrData)
          .then((value) => linkWebDeviceResponse = value);
      Progress.dismiss();
      if (response.code == 200) {

        UtilsFunctions.createToast("تم الربط بنجاح");
        Navigator.pushAndRemoveUntil<dynamic>(
          context,
          MaterialPageRoute<dynamic>(
            builder: (BuildContext context) => LinkedDevices(),
          ),
              (route) => false,
        );
      } else if (response.code == 401) {
        Common.logout();
        UtilsFunctions.createToast("يجب تسجيل الدخول اولا");

        Navigator.pushAndRemoveUntil<dynamic>(
          context,
          MaterialPageRoute<dynamic>(
            builder: (BuildContext context) => Login(),
          ),
              (route) => false,
        );
      } else {
        UtilsFunctions.createToast(linkWebDeviceResponse!.message!);
      }
    } catch (e) {
      UtilsFunctions.createToast(e.toString());
    }
  }
}
