import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mogapayment/Datebase/Dao/ProviderDao.dart';
import 'package:mogapayment/Utils/AppUrl.dart';
import 'package:mogapayment/Utils/Colors/GeneralColor.dart';
import 'package:mogapayment/Utils/FontSizeFile.dart';
import 'package:floor/floor.dart';
import '../../../Cubit/ServicesCubit/ServicesCubit.dart';
import '../../../Datebase/Datebase/datebase.dart';
import '../../../Datebase/DatebaseRepositry.dart';
import '../../../Datebase/DatebaseRepositry2.dart';
import '../../../Datebase/Entity/Service.dart';
import '../../../Utils/Common.dart';
import '../Home/CategoryTile.dart';

class FavouriteTile extends StatefulWidget {
  Service service;

  FavouriteTile(this.service);

  @override
  _FavouriteTile createState() => _FavouriteTile(service);
}

class _FavouriteTile extends State<FavouriteTile> {
  Service service;

  _FavouriteTile(this.service);

  String icon = "";

  getProviderIcon() async {
    icon = await DataBaseRepositry2.getProvider(service.providerId.toString());

    print("icon : " + icon);
    setState(() {});
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getProviderIcon();
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      child: Directionality(
        textDirection: TextDirection.rtl, // For RTL languages like Arabic
        child: Container(
          width: MediaQuery.of(context).size.width * .25,
          height: MediaQuery.of(context).size.height * .25,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
          margin: const EdgeInsets.all(5),
          padding: const EdgeInsets.all(5),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildImage(icon),
              Container(
                alignment: Alignment.center,
                child: Text(
                  service.nameAr,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      color: GeneralColor.appColor,
                      fontSize: FontSizeFile.xxxs_size,
                      fontWeight: FontWeight.w700),
                ),
              ),
            ],
          ),
        ),
      ),
      onTap: () {
        enquiry();
      },
    );
  }

  Widget _buildImage(icon) {
    Widget fallback = SizedBox(
      height: 60,
      width: 60,
      child: Image.network(
        "https://${AppUrl.AppDomain}${icon}",
        fit: BoxFit.contain,
      ),
    );

    final imageKey = icon.split("/").last;

    final spriteData = Common.spriteMap[imageKey.replaceAll(".png", "")];

    if (spriteData != null) {
      final spriteImage = Common.sprites[spriteData.imageName];

      if (spriteImage == null) {
        return fallback;
      }

      return SizedBox(
        height: 50,
        width: 50,
        child: RepaintBoundary(
          child: CustomPaint(
            painter: SpritePainter(
              image: spriteImage,
              x: spriteData.x,
              y: spriteData.y,
              width: spriteData.width,
              height: spriteData.height,
            ),
          ),
        ),
      );
    }
    return fallback;
  }

  enquiry() {
    BlocProvider.of<ServicesCubit>(context).checkDirectPay(
      service.id.toString(),
      service.nameAr,
      service.currentServiceProviderId.toString(),
      "",
      "",
      "",
      "",
      service.paymentType,
      context,
      service.ExceptionCase,
      service.ServiceVersion,
      service.fieldsAutoUpdateEnabled,service.ExceptionCase
    );
  }
}
