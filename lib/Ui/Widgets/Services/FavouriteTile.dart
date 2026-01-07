import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mogapayment/Utils/AppUrl.dart';
import 'package:mogapayment/Utils/Colors/GeneralColor.dart';
import 'package:mogapayment/Utils/FontSizeFile.dart';

import '../../../Cubit/ServicesCubit/ServicesCubit.dart';
import '../../../Datebase/Entity/Service.dart';

class FavouriteTile extends StatefulWidget {
  Service service;

  FavouriteTile(this.service);

  @override
  _FavouriteTile createState() => _FavouriteTile(service);
}

class _FavouriteTile extends State<FavouriteTile> {
  Service service;

  _FavouriteTile(this.service);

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
            borderRadius: BorderRadius.circular(12),
          ),
          margin: const EdgeInsets.all(5),
          padding: const EdgeInsets.all(5),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              service.icon.isNotEmpty
                  ? Image.file(
                File(service.icon),
                width: MediaQuery.of(context).size.width*.15,
                height: MediaQuery.of(context).size.height*.09,
                fit: BoxFit.fill,
              )
                  : Image.asset(
                "assets/images/app_logo.png",
                width: MediaQuery.of(context).size.width*.15,
                height: MediaQuery.of(context).size.height*.09,
                fit: BoxFit.fill,
              ),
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
      service.fieldsAutoUpdateEnabled,

    );
  }
}
