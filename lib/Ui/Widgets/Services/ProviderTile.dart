import 'dart:io';

import 'package:flutter/material.dart';
import 'package:mogapayment/Datebase/Entity/Category.dart';
import 'package:mogapayment/Datebase/Entity/Provider.dart';
import 'package:mogapayment/Ui/Screens/Services/Services.dart';
import 'package:mogapayment/Utils/AppUrl.dart';
import 'package:mogapayment/Utils/Colors/GeneralColor.dart';
import 'package:mogapayment/Utils/FontSizeFile.dart';

class ProviderTile extends StatefulWidget {
  Provider provider;
  String categoryID;
  String categoryName;

  ProviderTile(this.provider, this.categoryID, this.categoryName);

  @override
  _ProviderTile createState() =>
      _ProviderTile(provider, categoryID, categoryName);
}

class _ProviderTile extends State<ProviderTile> {
  Provider provider;
  String categoryID;
  String categoryName;

  _ProviderTile(this.provider, this.categoryID, this.categoryName);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      child: Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15.0),
          ),
          margin: const EdgeInsets.fromLTRB(5, 10, 5, 5),
          child: Container(
            height: 70,
            padding: const EdgeInsets.symmetric(horizontal: 2),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                provider.icon.isNotEmpty?
                /*provider.icon.startsWith("/Attachements")?
                Image.network(
                  "https://${AppUrl.AppDomain}${provider.icon}",
                  height: 60,
                  width: 60,

                  fit: BoxFit.fill,
                  errorBuilder: (context, error, stackTrace) {
                    // print(error); //do something
                    return  SizedBox(
                      height: 55,
                      width: 55,
                    );
                  },

                  // width: screenWidth.width,
                )
                    :*/
                Image.file(File(provider.icon),
                  height: 55,
                  width: 49,

                  fit: BoxFit.fill,)
                    :
                Image.asset("assets/images/app_logo.png",
                  height: 55,
                  width: 49,

                  fit: BoxFit.fill,),

                Container(
                  alignment: Alignment.center,
                  child: Text(
                    provider.nameAr,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        color: GeneralColor.appColor,
                        fontSize: FontSizeFile.xxs_size,
                        fontWeight: FontWeight.w700),
                  ),
                ),
                Container(
                  width: 38,
                  height: 38,
                  child: CircleAvatar(

                    backgroundImage: AssetImage(
                      "assets/images/moga_orange.png",
                    ),
                    radius: 15,
                  ),),
              ],
            ),
          )
        /*child: Container(
            padding: const EdgeInsets.fromLTRB(0, 5, 0, 0),
            child: Stack(
              children: [
                Align(
                    alignment: Alignment.topCenter,
                    child: Image.network(
                      "https://${AppUrl.AppDomain}${provider.icon}",
                      height: 60,
                      width: 60,
                      fit: BoxFit.fill,
                      errorBuilder: (context, error, stackTrace) {
                        // print(error); //do something
                        return const SizedBox(
                          height: 60,
                          width: 60,
                        );
                      },

                      // width: screenWidth.width,
                    )),
                Container(
                  alignment: Alignment.center,
                  margin: const EdgeInsets.fromLTRB(5, 70, 5, 0),
                  child: Text(
                    provider.nameAr,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        color: GeneralColor.appColor,
                        fontSize: FontSizeFile.xxs_size,
                        fontWeight: FontWeight.w700),
                  ),
                ),
              ],
            ),
          )*/
      ),
      onTap: () {
        // print("https://${AppUrl.AppDomain}${provider.icon}");
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => Services(provider.id.toString(),provider.icon,
                    provider.nameAr, categoryID, categoryName)));
      },
    );
  }
}
