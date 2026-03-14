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
  final Map<String, Uint8List> imageCache;

  CategoryTile({
    required this.category,
    required this.width,
    required this.height,
    required this.imageCache,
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
                      Providers(category.id.toString(), category.nameAr)));
        } else {
          Navigator.push(
              context, MaterialPageRoute(builder: (context) => Favourite()));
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

        child:category.icon.isNotEmpty?

        Column(
          children: [
            Expanded(
              child:FutureBuilder<Uint8List>(
                future: _loadImage(category.icon),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.done &&
                      snapshot.hasData) {
                    return Image.memory(
                      snapshot.data!,
                      width: double.infinity,
                      fit: BoxFit.contain,
                    );
                  } else {
                    // تحميل الصورة أو placeholder
                    return Container(
                      color: Colors.grey.shade200,
                      child: Center(
                        child: CircularProgressIndicator(
                          strokeWidth: 1.5,
                          color: GeneralColor.appColor,
                        ),
                      ),
                    );
                  }
                },
              )

            ),
          ],
        ):Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Flexible(
              flex: 7,
              child: Image.asset(
                "assets/images/app_logo.png",
                fit: BoxFit.contain,
                width: width * 0.6,
              ),
            ),
            const SizedBox(height: 4),
            Flexible(
              flex: 3,
              child: Center(
                child: Text(
                  category.nameAr,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      color: GeneralColor.appColor,
                      fontSize: 9,
                      fontWeight: FontWeight.w700),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<Uint8List> _loadImage(String path) async {
    if (imageCache.containsKey(path)) return imageCache[path]!;
    final bytes = await File(path).readAsBytes();
    imageCache[path] = bytes;
    return bytes;
  }
}
