// import 'dart:io';
// import 'dart:typed_data';
//
// import 'package:flutter/material.dart';
// import 'package:mogapayment/Datebase/Entity/Category.dart';
// import 'package:mogapayment/Ui/Screens/Services/Favourite.dart';
// import 'package:mogapayment/Ui/Screens/Services/Providers.dart';
// import 'package:mogapayment/Utils/Colors/GeneralColor.dart';
// import 'package:mogapayment/Utils/Language/translation_strings.dart';
// import 'package:path_provider/path_provider.dart';
//
// import '../../../Model/Body/AuthorizationBody/SpriteData.dart';
// import '../../../Utils/Common.dart';
//
// class CategoryTile extends StatefulWidget {
//   final Category category;
//   final double width;
//   final double height;
//
//   const CategoryTile({
//     required this.category,
//     required this.width,
//     required this.height,
//   });
//
//   @override
//   State<CategoryTile> createState() => _CategoryTileState();
// }
//
// class _CategoryTileState extends State<CategoryTile> {
//   SpriteData? spriteData;
//
//   getJsonData() {
//     spriteData = Common.spriteMap[widget.category.icon.split("/").last];
//   }
//
//   @override
//   void initState() {
//     getJsonData();
//     super.initState();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return InkWell(
//       onTap: () {
//         if (widget.category.nameAr != Translations.of(context)!.favourite) {
//           Navigator.push(
//             context,
//             MaterialPageRoute(
//               builder: (context) => Providers(
//                   widget.category.id.toString(), widget.category.nameAr),
//             ),
//           );
//         } else {
//           Navigator.push(
//             context,
//             MaterialPageRoute(builder: (context) => Favourite()),
//           );
//         }
//       },
//       child: Container(
//         width: widget.width,
//         height: widget.height,
//         decoration: BoxDecoration(
//           color: Colors.white,
//           border: Border.all(width: 1, color: GeneralColor.appColor),
//           borderRadius: BorderRadius.circular(12),
//         ),
//         margin: const EdgeInsets.all(5),
//         padding: const EdgeInsets.all(4),
//         child: Column(
//           children: [
//             Expanded(
//                 child: widget.category.icon.isNotEmpty
//                     ? Image.file(
//                         File(
//                             "${Common.path}/${widget.category.icon.split("/").last}"),
//                         fit: BoxFit.contain,
//                       )
//                     : Image.asset(
//                         "assets/images/app_logo.png", // غيرها باسم صورتك
//                         fit: BoxFit.contain,
//                       )),
//           ],
//         ),
//       ),
//     );
//   }
// }


import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:mogapayment/Datebase/Entity/Category.dart';
import 'package:mogapayment/Ui/Screens/Services/Favourite.dart';
import 'package:mogapayment/Ui/Screens/Services/ProvidersTest.dart';
import 'package:mogapayment/Ui/Screens/Services/Providers.dart' as pro;
import 'package:mogapayment/Utils/Colors/GeneralColor.dart';
import 'package:mogapayment/Utils/Common.dart';
import 'package:mogapayment/Utils/Language/translation_strings.dart';

import '../../../Utils/AppUrl.dart';



class SpriteData {
  final String imageName;
  final double x;
  final double y;
  final double width;
  final double height;

  SpriteData({
    required this.imageName,
    required this.x,
    required this.y,
    required this.width,
    required this.height,
  });
}

class CategoryTile extends StatefulWidget {
  final Category category;
  final double width;
  final double height;

  const CategoryTile({

    required this.category,
    required this.width,
    required this.height,
  });

  @override
  State<CategoryTile> createState() => _CategoryTileState();
}

class _CategoryTileState extends State<CategoryTile> {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        // if (widget.category.id ==26) {
        //   Navigator.push(
        //     context,
        //     MaterialPageRoute(
        //       builder: (context) => pro.Providers(
        //         widget.category.id.toString(),
        //         widget.category.nameAr,
        //       ),
        //     ),
        //   );
        // }else
        if (widget.category.nameAr !=
            Translations.of(context)!.favourite) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => Providers(
                widget.category.id.toString(),
                widget.category.nameAr,
              ),
            ),
          );
        } else {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => Favourite(),
            ),
          );
        }
      },
      child: Container(
        width: widget.width,
        height: widget.height,
        margin: const EdgeInsets.all(5),
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(
            width: 1,
            color: GeneralColor.appColor,
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Expanded(
              child: _buildImage(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImage() {
    // Widget fallback = Image.asset(
    //   "assets/images/app_logo.png",
    //   fit: BoxFit.contain,
    // );

    Widget fallback = Image.network(
      "https://${AppUrl.AppDomain}${widget.category.icon}",
      fit: BoxFit.contain,
    );




    final imageKey =
        widget.category.icon.split("/").last;

    final spriteData = Common.spriteMap[imageKey.replaceAll(".png", "")];

    if (spriteData != null) {
      final spriteImage =
      Common.sprites[spriteData.imageName];

      if (spriteImage == null) {
        return fallback;
      }

      return SizedBox(
        height: 45,
        width: 50,
        child: RepaintBoundary(
          child: CustomPaint(
            painter: SpritePainter(
              image: spriteImage,
              x: spriteData.x,
              y: spriteData.y,
              width: spriteData.width ,
              height: spriteData.height,
            ),
            child: const SizedBox.expand(),
          ),
        ),
      );
    }

    return fallback;
  }
}

class SpritePainter extends CustomPainter {
  final ui.Image image;

  final double x;
  final double y;
  final double width;
  final double height;

  SpritePainter({
    required this.image,
    required this.x,
    required this.y,
    required this.width,
    required this.height,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final src = Rect.fromLTWH(
      x,
      y,
      width,
      height,
    );

    final dst = Rect.fromLTWH(
      0,
      0,
      size.width,
      size.height,
    );

    canvas.drawImageRect(
      image,
      src,
      dst,
      Paint()
        ..filterQuality = FilterQuality.high
        ..isAntiAlias = true,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}