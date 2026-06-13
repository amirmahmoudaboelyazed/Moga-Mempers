import 'dart:ffi';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mogapayment/Cubit/ServicesCubit/ServicesCubit.dart';
import 'package:mogapayment/Datebase/Entity/Service.dart';
import 'package:mogapayment/Utils/Colors/GeneralColor.dart';
import 'package:mogapayment/Utils/FontSizeFile.dart';
import 'package:path_provider/path_provider.dart';

import '../../../Utils/AppUrl.dart';
import '../../../Utils/Common.dart';
import '../Home/CategoryTile.dart';
import 'ProviderImage.dart';

class ServiceTile extends StatefulWidget {
  Service service;
  String providerID;
  String ProviderIcon;
  String providerName;
  String categoryID;
  String categoryName;

  ServiceTile(this.service, this.providerID, this.ProviderIcon,
      this.providerName, this.categoryID, this.categoryName);

  @override
  _ServiceTile createState() => _ServiceTile(service, providerID, ProviderIcon,
      providerName, categoryID, categoryName);
}

class _ServiceTile extends State<ServiceTile> {
  Service service;
  String providerID;
  String ProviderIcon;
  String providerName;
  String categoryID;
  String categoryName;

  _ServiceTile(this.service, this.providerID, this.ProviderIcon,
      this.providerName, this.categoryID, this.categoryName);





  @override
  Widget build(BuildContext context) {

    return InkWell(
      child: Directionality(
        textDirection: TextDirection.rtl, // For RTL languages like Arabic
        child: Container(
          width: MediaQuery.of(context).size.width*.25,
          height: MediaQuery.of(context).size.height*.25,
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(width:1, color: GeneralColor.appColor),
            borderRadius: BorderRadius.circular(12),
          ),
          margin: const EdgeInsets.all(5),
          padding: const EdgeInsets.all(4),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // ProviderImage(
              //   icon: service.icon,
              //   providerId: int.tryParse(providerID)!,
              //   name: service.nameAr,
              //   width: MediaQuery.of(context).size.width * .15,
              //   height: MediaQuery.of(context).size.height * .07,
              // ),
              // Image.file(
              //   File("${Common.path}/${widget.ProviderIcon.split("/").last}"),
              //   width: MediaQuery.of(context).size.width*.15,
              //   height: MediaQuery.of(context).size.height*.07,
              //   fit: BoxFit.fill,
              // ),
              _buildImage(ProviderIcon ),
              const SizedBox(height: 8),
              Container(
                alignment: Alignment.center,
                child: Text(
                  service.nameAr,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: GeneralColor.appColor,
                    fontSize: FontSizeFile.xxxs_size,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),

           // service.icon.isNotEmpty
           //    ? Image.file(
           //  File(service.icon),
           //  width: MediaQuery.of(context).size.width*.15,
           //  height: MediaQuery.of(context).size.height*.07,
           //  fit: BoxFit.fill,
           //          )
           //        : Image.asset(
           //            "assets/images/app_logo.png",
           //      width: MediaQuery.of(context).size.width*.15,
           //      height: MediaQuery.of(context).size.height*.07,
           //            fit: BoxFit.fill,
           //          ),
           //    Container(
           //      alignment: Alignment.center,
           //      child: Text(
           //        service.nameAr,
           //        textAlign: TextAlign.center,
           //        style: TextStyle(
           //            color: GeneralColor.appColor,
           //            fontSize: FontSizeFile.xxxs_size,
           //            fontWeight: FontWeight.w700),
           //      ),
           //    ),
            ],
          ),
        ),
      ),
      onTap: () {
        BlocProvider.of<ServicesCubit>(context).checkDirectPay(
            service.id.toString(),
            service.nameAr,
            service.currentServiceProviderId.toString(),
            providerID,
            providerName,
            categoryID,
            categoryName,
            service.paymentType,
            context,
            service.ExceptionCase,
            service.ServiceVersion,
            service.fieldsAutoUpdateEnabled,service.ExceptionCase,
            service.isNFCService
        );

      },
    );
  }

  Widget _buildImage(icon) {
    // Widget fallback = Image.asset(
    //   "assets/images/app_logo.png",
    //   fit: BoxFit.contain,
    // );

    Widget fallback = Image.network(
      "https://${AppUrl.AppDomain}${icon}",
      fit: BoxFit.contain,
    );




    final imageKey =
        icon.split("/").last;

    final spriteData = Common.spriteMap[imageKey.replaceAll(".png", "")];

    if (spriteData != null) {
      final spriteImage =
      Common.sprites[spriteData.imageName];

      if (spriteImage == null) {
        return fallback;
      }

      return SizedBox(
        height: MediaQuery.of(context).size.height*.07,
        width:MediaQuery.of(context).size.width*.15,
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
