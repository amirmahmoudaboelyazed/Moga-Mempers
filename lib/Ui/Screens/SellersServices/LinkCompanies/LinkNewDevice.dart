import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mogapayment/Model/Response/SellersResponse/LinkDevices/GetLoggedSessionsResponse.dart';
import 'package:mogapayment/Repositry/SellersRepositry.dart';
import 'package:mogapayment/Ui/Screens/Authoriation/Login.dart';
import 'package:mogapayment/Ui/Screens/Home/MainHome.dart';
import 'package:mogapayment/Ui/Utils/AppBarCustom.dart';
import 'package:mogapayment/Ui/Utils/UtilsFunctions.dart';
import 'package:mogapayment/Utils/Common.dart';
import 'package:mogapayment/Utils/Language/translation_strings.dart';

class LinkNewDevice extends StatefulWidget {
  @override
  _LinkNewDeviceState createState() => _LinkNewDeviceState();
}

class _LinkNewDeviceState extends State<LinkNewDevice> {
  String scannedData = "";
  GetLoggedSessionsResponse? getLoggedSessionsResponse;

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
              child: Text(
                scannedData.isEmpty
                    ? "Scan a QR Code"
                    : "Scanned: $scannedData",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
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
          .then((value) => getLoggedSessionsResponse = value);
      if (response.code == 200) {
        UtilsFunctions.createToast("تم الربط بنجاح");
        Navigator.pushAndRemoveUntil<dynamic>(
          context,
          MaterialPageRoute<dynamic>(
            builder: (BuildContext context) => MainHome(),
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
        UtilsFunctions.createToast("حدث خطأ في الربط برجاء المحاولة مرة اخري");
      }
    } catch (e) {
      UtilsFunctions.createToast(e.toString());
    }
  }
}
