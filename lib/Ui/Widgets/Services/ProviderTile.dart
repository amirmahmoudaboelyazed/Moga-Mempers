import 'dart:io';

import 'package:flutter/material.dart';
import 'package:mogapayment/Datebase/Entity/Provider.dart';
import 'package:mogapayment/Ui/Screens/Services/Services.dart';
import 'package:mogapayment/Ui/Widgets/Services/ProviderImage.dart';
import 'package:mogapayment/Utils/AppUrl.dart';
import 'package:mogapayment/Utils/Colors/GeneralColor.dart';
import 'package:mogapayment/Utils/FontSizeFile.dart';
import 'package:path_provider/path_provider.dart';

import '../../../Utils/Common.dart';
import '../Home/CategoryTile.dart';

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
  String path = "";
  getPath() async {
    final appDir = await getApplicationDocumentsDirectory();
    setState(() {
      path = appDir.path;
    });
  }
  @override
  void initState() {
    super.initState();
    getPath();
  }
  @override
  Widget build(BuildContext context) {
    return InkWell(
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(width:1, color: GeneralColor.appColor),
          borderRadius: BorderRadius.circular(12),
        ),
        width: MediaQuery.of(context).size.width*.25,
        height: MediaQuery.of(context).size.height*.25,
        margin: const EdgeInsets.all(5),
        padding: const EdgeInsets.all(4),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildImage(provider),
            // ProviderImage(
            //   icon: "${Common.path}/${provider.icon.split("/").last}" ,
            //   providerId: provider.id,
            //   name: provider.nameAr,
            //   width: MediaQuery.of(context).size.width * .14,
            //   height: MediaQuery.of(context).size.height * .08,
            // ),
            Container(
              alignment: Alignment.center,
              child: Text(
                provider.nameAr,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: GeneralColor.appColor,
                  fontSize: provider.nameAr.length>40?9:FontSizeFile.xxxs_size,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),

            // provider.icon.isNotEmpty
            //     ? Image.file(
            //         File(provider.icon),
            //   width: MediaQuery.of(context).size.width*.14,
            //   height: MediaQuery.of(context).size.height*.08,
            //         fit: BoxFit.fill,
            //       )
            //     : Image.asset(
            //         "assets/images/app_logo.png",
            //   width: MediaQuery.of(context).size.width*.14,
            //   height: MediaQuery.of(context).size.height*.08,
            //         fit: BoxFit.fill,
            //       ),
            // SizedBox(
            //   height: 8,
            // ),
            // Container(
            //   alignment: Alignment.center,
            //   child: Text(
            //     provider.nameAr,
            //     textAlign: TextAlign.center,
            //     style: TextStyle(
            //         color: GeneralColor.appColor,
            //         fontSize: FontSizeFile.xxxs_size,
            //         fontWeight: FontWeight.w700),
            //   ),
            // ),
          ],
        ),
      ),
      onTap: () {
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => Services(provider.id.toString(),
                    provider.icon, provider.nameAr, categoryID, categoryName)));
      },
    );
  }
  Widget _buildImage(Provider provider) {
    // Widget fallback = Image.asset(
    //   "assets/images/app_logo.png",
    //   fit: BoxFit.contain,
    // );

    Widget fallback = Image.network(
      "https://${AppUrl.AppDomain}${provider.icon}",
      fit: BoxFit.contain,
    );




    final imageKey =
        provider.icon.split("/").last;

    final spriteData = Common.spriteMap[imageKey.replaceAll(".png", "")];

    if (spriteData != null) {
      final spriteImage =
      Common.sprites[spriteData.imageName];

      if (spriteImage == null) {
        return fallback;
      }

      return SizedBox(
        height:MediaQuery.of(context).size.height * .08,
        width: MediaQuery.of(context).size.width*.14,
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
