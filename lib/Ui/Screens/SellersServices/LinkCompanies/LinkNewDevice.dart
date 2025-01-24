import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mogapayment/Model/Response/SellersResponse/LinkDevices/GetLoggedSessionsResponse.dart';
import 'package:mogapayment/Model/Response/SellersResponse/LinkDevices/LinkWebDeviceResponse.dart';
import 'package:mogapayment/Repositry/SellersRepositry.dart';
import 'package:mogapayment/Ui/Screens/Authoriation/Login.dart';
import 'package:mogapayment/Ui/Screens/Home/MainHome.dart';
import 'package:mogapayment/Ui/Screens/SellersServices/LinkCompanies/LinkedDevices.dart';
import 'package:mogapayment/Ui/Utils/AppBarCustom.dart';
import 'package:mogapayment/Ui/Utils/RoundedButton.dart';
import 'package:mogapayment/Ui/Utils/UtilsFunctions.dart';
import 'package:mogapayment/Utils/Colors/GeneralColor.dart';
import 'package:mogapayment/Utils/Common.dart';
import 'package:mogapayment/Utils/Language/translation_strings.dart';

class LinkNewDevice extends StatefulWidget {
  @override
  _LinkNewDeviceState createState() => _LinkNewDeviceState();
}

class _LinkNewDeviceState extends State<LinkNewDevice> {
  String scannedData = "";
  LinkWebDeviceResponse? linkWebDeviceResponse;

  @override
  void initState() {
    super.initState();
    _scanQRCode();
  }

  @override
  Widget build(BuildContext context) {
    MediaQueryData mediaQuery = MediaQuery.of(context);
    double marginTop = mediaQuery.padding.top;
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Column(
        children: [
          Container(
            margin: EdgeInsets.fromLTRB(0, marginTop, 0, 10),
            child: AppBarCustom(
              Translations.of(context)!.linkNewDevice,
              () {
                Navigator.pop(context);
              },
            ),
          ),
          Expanded(
            flex: 1,
            child: Center(
              child: scannedData.isEmpty
                  ? Container(
                      margin: const EdgeInsets.fromLTRB(10, 30, 10, 15),
                      child: Column(
                        children: [
                          Text(
                            "برجاء مسح الرمز مرة اخري",
                            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                          ),
                          RoundedButton("مسح الرمز", ()  {
                          _scanQRCode();
                          }, GeneralColor.appColor, GeneralColor.white),
                        ],
                      ),
                    )
                  : Text(
                      " $scannedData",
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.normal),
                    ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _scanQRCode() async {
    try {
      final String result = await Common.platform.invokeMethod("scanQRCode");
      setState(() {
        scannedData = result;
        print("QR: $scannedData");
        _sendDataToApi(scannedData);
      });
    } on PlatformException catch (e) {
      setState(() {
        scannedData = "Failed to scan: ${e.message}";
      });
    }
  }

  Future<void> _sendDataToApi(String qrData) async {
    try {
      final response = await linkNewDeviceApi(qrData)
          .then((value) => linkWebDeviceResponse = value);
      setState(() {
        scannedData = linkWebDeviceResponse!.message!.toString();
      });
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
        Navigator.pushAndRemoveUntil<dynamic>(
          context,
          MaterialPageRoute<dynamic>(
            builder: (BuildContext context) => Login(),
          ),
          (route) => false,
        );
        UtilsFunctions.createToast("يجب تسجيل الدخول اولا");
      } else {
        UtilsFunctions.createToast(linkWebDeviceResponse!.message!);
      }
    } catch (e) {
      UtilsFunctions.createToast(e.toString());
    }
  }
}
