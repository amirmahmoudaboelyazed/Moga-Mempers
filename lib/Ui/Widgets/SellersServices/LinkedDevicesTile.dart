import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mogapayment/Cubit/SellersCubit/sellers_cubit.dart';
import 'package:mogapayment/Model/Response/SellersResponse/LinkDevices/GetLoggedSessionsResponse.dart';
import 'package:mogapayment/Repositry/SellersRepositry.dart';
import 'package:mogapayment/Ui/Utils/Progress.dart';
import 'package:mogapayment/Ui/Utils/RoundedButton.dart';
import 'package:mogapayment/Ui/Utils/UtilsFunctions.dart';
import 'package:mogapayment/Utils/Colors/GeneralColor.dart';
import 'package:mogapayment/Utils/FontSizeFile.dart';
import 'package:mogapayment/Utils/Language/translation_strings.dart';

class LinkedDevicesTile extends StatefulWidget {
  LinkedDevicesData? data;

  LinkedDevicesTile(this.data);

  @override
  _LinkedDevicesTile createState() => _LinkedDevicesTile(data);
}

class _LinkedDevicesTile extends State<LinkedDevicesTile> {
  LinkedDevicesData? data;

  _LinkedDevicesTile(this.data);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      child: Container(
        margin: EdgeInsets.only(top: 10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Image.asset(
              "assets/images/microsoft_icon.png",
              width: 55,
              fit: BoxFit.fitHeight,
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    alignment: Alignment.center,
                    child: Row(
                      children: [
                        Text(
                          "المنصة : ",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              color: GeneralColor.appColor,
                              fontSize: FontSizeFile.xxs_size,
                              fontWeight: FontWeight.bold),
                        ),
                        Text(
                          data!.platform!,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              color: GeneralColor.appColor,
                              fontSize: FontSizeFile.xxs_size,
                              fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                ),
                Container(
                  alignment: Alignment.center,
                  child: Row(
                    children: [
                      Text(
                        "المتصفح : ",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            color: GeneralColor.black,
                            fontSize: FontSizeFile.xxs_size,
                            fontWeight: FontWeight.bold),
                      ),
                      Text(
                        data!.browserName!,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            color: GeneralColor.black,
                            fontSize: FontSizeFile.xxs_size,
                            fontWeight: FontWeight.normal),
                      ),
                    ],
                  ),
                ),
                Center(
                  child: Row(
                    children: [
                      Container(
                        // width: (screenWidth / 3) - 30,
                        child: Text(
                          Translations.of(context)!.lastSeen,
                          style: TextStyle(
                              color: GeneralColor.black,
                              fontSize: FontSizeFile.xxs_size,
                              fontWeight: FontWeight.normal),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      SizedBox(
                        width: 10,
                      ),
                      // Text(
                      //   ":",
                      //   style: TextStyle(
                      //     color: GeneralColor.black,
                      //     fontSize: FontSizeFile.xs_size,
                      //   ),
                      //   textAlign: TextAlign.center,
                      // ),
                      Container(
                        // width: (screenWidth / 2) - 40,
                        child: Text(
                          "${data!.lastActive!}",
                          style: TextStyle(
                            color: GeneralColor.greyText,
                            fontSize: FontSizeFile.xs_size,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            )
          ],
        ),
      ),
      onTap: () {
        _onWillPop(context,data!.id!);
        print("Session Id: ${data!.id!}");
      },
    );
  }

  Future<void> _onWillPop(BuildContext buildContext,int sessionId) async {
    double screenWidth = MediaQuery.of(context).size.width;
    GetLoggedSessionsResponse? response;
    return (await showDialog(
      context: context,
      builder: (context) => new AlertDialog(
        title: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              "assets/images/microsoft_icon.png",
              height: 55,
              width: 49,
              fit: BoxFit.fill,
            ),
            Text(
              data!.platform!,
              style: TextStyle(color: Colors.red),
            ),
          ],
        ),
        content: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(
                child: Text(
              "هل انت متأكد من تسجيل خروج هذا الجهاز",
              textAlign: TextAlign.center,
              style: TextStyle(
                  color: Colors.black,
                  fontFamily: "Cairo",
                  fontWeight: FontWeight.bold),
            )),
          ],
        ),
        actions: <Widget>[
          new Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Container(
                width: screenWidth / 3 - 20,
                child: RoundedButton("لا", () async {
                  Navigator.of(context).pop(false);
                }, GeneralColor.green, GeneralColor.white),
              ),
              Container(
                width: screenWidth / 3 - 20,
                child: RoundedButton("نعم", () async {
                  Navigator.of(context).pop(false);
                  Progress.show(buildContext);
                  BlocProvider.of<SellersCubit>(buildContext)
                      .logoutWebSession(buildContext, sessionId);
                }, GeneralColor.red, GeneralColor.white),
              ),
            ],
          )
        ],
      ),
    ));
  }
}
