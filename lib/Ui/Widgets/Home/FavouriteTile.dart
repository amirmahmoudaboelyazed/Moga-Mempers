import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skycash/Cubit/ServicesCubit/ServicesCubit.dart';
import 'package:skycash/Datebase/Entity/Service.dart';
import 'package:skycash/Utils/AppUrl.dart';
import 'package:skycash/Utils/Colors/GeneralColor.dart';
import 'package:skycash/Utils/FontSizeFile.dart';
import 'package:skycash/Utils/Language/translation_strings.dart';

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
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(width: 2, color: GeneralColor.appColor),
          borderRadius: BorderRadius.circular(15.0),
        ),
        margin: const EdgeInsets.fromLTRB(5, 10, 5, 5),
        child: Container(
          padding: const EdgeInsets.fromLTRB(10, 10, 10, 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
               service.nameAr,
                textAlign: TextAlign.center,
                style: TextStyle(
                    color: GeneralColor.appColor,
                    fontSize: FontSizeFile.xxs_size,
                    fontWeight: FontWeight.w700),
              ),
            ],
          ),
        ),
      ),
      onTap: (){
        enquiry();
      },
    );
  }
  enquiry(){
    BlocProvider.of<ServicesCubit>(context).checkDirectPay(
        service.id.toString(),
        service.nameAr,
        service.currentServiceProviderId.toString(),
        "",
        "",
        "",
        "",
        service.paymentType,
        context);
  }
}
