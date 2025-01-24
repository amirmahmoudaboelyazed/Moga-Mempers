import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mogapayment/Cubit/ServicesCubit/ServicesCubit.dart';
import 'package:mogapayment/Datebase/Entity/Service.dart';
import 'package:mogapayment/Model/Response/SellersResponse/LinkDevices/GetLoggedSessionsResponse.dart';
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
    double screenWidth = MediaQuery.of(context).size.width;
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
        _onWillPop();
      },
    );
  }

  Future<void> _onWillPop() async {
    return (await showDialog(
      context: context,
      builder: (context) => new AlertDialog(
        title: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              "assets/images/app_logo.png",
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
            onPressed: () {},
            child: Text("نعم"),
          ),
        ],
      ),
    ));
  }
}
