import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:mogapayment/Datebase/Entity/Category.dart';
import 'package:mogapayment/Ui/Screens/Services/Favourite.dart';
import 'package:mogapayment/Ui/Screens/Services/Providers.dart';
import 'package:mogapayment/Utils/Colors/GeneralColor.dart';
import 'package:mogapayment/Utils/Language/translation_strings.dart';

class CategoryTile extends StatelessWidget {
  final Category category;
  final double width;
  final double height;

  const CategoryTile({
    required this.category,
    required this.width,
    required this.height,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        if (category.nameAr != Translations.of(context)!.favourite) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) =>
                  Providers(category.id.toString(), category.nameAr),
            ),
          );
        } else {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => Favourite()),
          );
        }
      },
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(width: 1, color: GeneralColor.appColor),
          borderRadius: BorderRadius.circular(12),
        ),
        margin: const EdgeInsets.all(5),
        padding: const EdgeInsets.all(4),

        child: Column(
          children: [
            Expanded(
              child: category.icon.isNotEmpty
                  ? Image.file(
                File(category.icon),
                fit: BoxFit.contain,
              )
                  : Image.asset(
                "assets/images/app_logo.png", // غيرها باسم صورتك
                fit: BoxFit.contain,
              )
            ),
          ],
        ),
      ),
    );
  }
}
