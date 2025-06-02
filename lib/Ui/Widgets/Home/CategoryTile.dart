import 'dart:io';

import 'package:flutter/material.dart';
import 'package:mogapayment/Datebase/Entity/Category.dart';
import 'package:mogapayment/Ui/Screens/Services/Favourite.dart';
import 'package:mogapayment/Ui/Screens/Services/Providers.dart';
import 'package:mogapayment/Utils/Colors/GeneralColor.dart';
import 'package:mogapayment/Utils/Language/translation_strings.dart';

class CategoryTile extends StatefulWidget {
  Category category;

  CategoryTile(this.category);

  @override
  _CategoryTile createState() => _CategoryTile(category);
}

class _CategoryTile extends State<CategoryTile> {
  Category category;

  _CategoryTile(this.category);

  @override
  Widget build(BuildContext context) {
    return InkWell(
        child: Directionality(
            textDirection: TextDirection.rtl, // For RTL languages like Arabic
            child: Container(
              width: MediaQuery.of(context).size.width*.18,
              height: MediaQuery.of(context).size.height*.18,
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(width:1, color: GeneralColor.appColor),
                borderRadius: BorderRadius.circular(12),
              ),
              margin: const EdgeInsets.all(5),
              padding: const EdgeInsets.all(4),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // Header with icon
                    Container(
                      margin: const EdgeInsets.only(top: 5),
                      child:
                          category.icon.isNotEmpty
                              ? Image.file(
                                  File(category.icon),
                            width: MediaQuery.of(context).size.width*.14,
                            height: MediaQuery.of(context).size.height*.10,
                                  fit: BoxFit.fill,
                                )
                              : Column(
                                children: [
                                  Image.asset(
                                      "assets/images/app_logo.png",
                            width: MediaQuery.of(context).size.width*.14,
                            height: MediaQuery.of(context).size.height*.07,
                                      fit: BoxFit.fill,
                                    ),
                                  SizedBox(
                                    height: 5,
                                  ),
                                  Container(
                                    alignment: Alignment.center,
                                    child: Text(
                                      category.nameAr,
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                          color: GeneralColor.appColor,
                                          fontSize: 11,
                                          fontWeight: FontWeight.w700),
                                    ),
                                  ),
                                ],
                              )

                    ),


                  ]) ,
            ))

        /*  Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15.0),
            ),
            margin: const EdgeInsets.fromLTRB(5, 5, 5, 5),
            child: Container(
              width: 30,
              height: 200,
              padding: const EdgeInsets.fromLTRB(0, 5, 0, 0),
              child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      category.nameAr !=
                              Translations.of(context)!.favourite
                          ?
                          // Image.network("https://${AppUrl.AppDomain}${category.icon}",
                          //   height: 60,
                          //   fit: BoxFit.fill,
                          //   errorBuilder: (context, error, stackTrace) {
                          //     // print(error); //do something
                          //     return const SizedBox(
                          //       height: 60,
                          //       width: 60,
                          //     );
                          //   },
                          //
                          //   // width: screenWidth.width,
                          // )

                          category.icon.isNotEmpty
                              ? Image.file(
                                  File(category.icon),
                                  height: 30,
                                  width: 30,
                                  fit: BoxFit.fill,
                                )
                              : Image.asset(
                                  "assets/images/app_logo.png",
                                  height: 30,
                                  width: 30,
                                  fit: BoxFit.fill,
                                )
                          : Image.asset(
                              "assets/images/favorite.png",
                              height: 30,
                              width: 30,
                              fit: BoxFit.fill,
                            ),

                      Container(
                        alignment: Alignment.center,
                        margin: const EdgeInsets.fromLTRB(5, 10, 5, 0),
                        child: Text(
                          category.nameAr,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              color: GeneralColor.appColor,
                              fontSize: FontSizeFile.xxxs_size,
                              fontWeight: FontWeight.w700),
                        ),
                      ),
                    ],
                  ),

            )),*/
        ,
        onTap: () {
          if (category.nameAr != Translations.of(context)!.favourite) {
            Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) =>
                        Providers(category.id.toString(), category.nameAr)));
          } else {
            Navigator.push(
                context, MaterialPageRoute(builder: (context) => Favourite()));
          }
        });
  }
}
