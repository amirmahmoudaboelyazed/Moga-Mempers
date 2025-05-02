import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mogapayment/Cubit/ServicesCubit/ServicesCubit.dart';
import 'package:mogapayment/Datebase/Entity/Service.dart';
import 'package:mogapayment/Utils/Colors/GeneralColor.dart';
import 'package:mogapayment/Utils/FontSizeFile.dart';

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
      child: Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15.0),
          ),
          margin: const EdgeInsets.all(5),
          child: Container(
            height: 70,
            padding: const EdgeInsets.symmetric(horizontal: 2),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                /*service.icon.isNotEmpty?

                Image.file(File(service.icon),
                  height: 55,
                  width: 55,

                  fit: BoxFit.fill,
                                  :
              Image.asset("assets/images/app_logo.png",
                height: 55,
                width: 50,
                fit: BoxFit.fill,),*/
                ProviderIcon.isNotEmpty
                    ? Image.file(
                        File(ProviderIcon),
                        height: 55,
                        width: 49,
                        fit: BoxFit.fill,
                      )
                    : Image.asset(
                        "assets/images/app_logo.png",
                        height: 55,
                        width: 49,
                        fit: BoxFit.fill,
                      ),
                Center(
                  child: Container(
                    alignment: Alignment.center,
                    child: Text(
                      service.nameAr,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          color: GeneralColor.appColor,
                          fontSize: FontSizeFile.xxs_size,
                          fontWeight: FontWeight.w700),
                    ),
                  ),
                ),
                Container(
                  width: 35,
                  height: 35,
                  child: CircleAvatar(
                    backgroundImage: AssetImage(
                      "assets/images/moga_orange.png",
                    ),
                    radius: 15,
                  ),
                ),
              ],
            ),
          )),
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
            service.fieldsAutoUpdateEnabled);
        // Navigator.push(
        //     context,
        //     MaterialPageRoute(
        //         builder: (context) => ServicesEnquiry(
        //             service.id.toString(), service.nameAr, service.currentServiceProviderId.toString())));
      },
    );
  }
}
