import 'package:flutter/material.dart';
import 'package:skycash/Datebase/Entity/Category.dart';
import 'package:skycash/Datebase/Entity/Provider.dart';
import 'package:skycash/Ui/Screens/Home/Favourite.dart';
import 'package:skycash/Ui/Screens/Services/Providers.dart';
import 'package:skycash/Utils/AppUrl.dart';
import 'package:skycash/Utils/Colors/GeneralColor.dart';
import 'package:skycash/Utils/FontSizeFile.dart';
import 'package:skycash/Utils/Language/translation_strings.dart';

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
        child: Container(
            decoration: BoxDecoration(
              border: Border.all(width: 2, color: GeneralColor.appColor),
              borderRadius: BorderRadius.circular(15.0),
            ),
            margin: const EdgeInsets.fromLTRB(5, 10, 5, 5),
            child: Container(
              padding: const EdgeInsets.fromLTRB(0, 10, 0, 5),
              child: Stack(
                children: [
                  Align(
                    alignment: Alignment.topCenter,
                    child:
                        category.nameAr != Translations.of(context)!.favourite
                            ? Image.network(
                                "https://${AppUrl.AppDomain}${category.icon}",
                                height: 60,
                                width: 60,
                                errorBuilder: (context, error, stackTrace) {
                                  // print(error); //do something
                                  return const SizedBox(
                                    height: 60,
                                    width: 60,
                                  );
                                },

                                // width: screenWidth.width,
                              )
                            : Image.asset(
                                "assets/images/star.png",
                                height: 60,
                                width: 60,
                              ),
                  ),
                  Container(
                    alignment: Alignment.center,
                    margin: const EdgeInsets.fromLTRB(5, 60, 5, 0),
                    child: Text(
                      category.nameAr,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          color: GeneralColor.appColor,
                          fontSize: FontSizeFile.xxs_size,
                          fontWeight: FontWeight.w700),
                    ),
                  ),
                ],
              ),
            )),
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
