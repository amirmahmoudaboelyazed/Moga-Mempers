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
      child: Card(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15.0),
        ),
        margin: const EdgeInsets.fromLTRB(5, 10, 5, 5),
        child: Container(
          height: 70,
          padding: const EdgeInsets.symmetric(horizontal: 2),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              service.icon.isNotEmpty
                  ? Image.network(
                      "https://${AppUrl.AppDomain}${service.icon}",
                      height: 60,
                      width: 60,

                      fit: BoxFit.fill,
                      errorBuilder: (context, error, stackTrace) {
                        // print(error); //do something
                        return SizedBox(
                          height: 55,
                          width: 55,
                        );
                      },

                      // width: screenWidth.width,
                    )
                  : Image.asset("assets/images/app_logo.png"),
              Container(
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
              Container(
                width: 40,
                height: 40,
                child: CircleAvatar(
                  backgroundImage: AssetImage(
                    "assets/images/moga_orange.png",
                  ),
                  radius: 15,
                ),
              ),
            ],
          ),
        ),
        /* child: Container(
            padding: const EdgeInsets.fromLTRB(0, 5, 0, 0),
            child: Stack(
              children: [
                Align(
                    alignment: Alignment.topCenter,
                    child:
                    Image.network(
                      "https://${AppUrl.AppDomain}${service.icon}",
                      height: 60,
                      width: 60,
                      fit: BoxFit.fill,
                      errorBuilder: (context, error, stackTrace) {
                        // print(error); //do something
                        return const SizedBox(
                          height: 60,
                          width: 60,
                        );
                      },

                      // width: screenWidth.width,
                    )

                ),
                Container(
                  alignment: Alignment.center,
                  margin: const EdgeInsets.fromLTRB(5, 70, 5, 0),
                  child: Text(
                    service.nameAr,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        color: GeneralColor.appColor,
                        fontSize: FontSizeFile.xxs_size,
                        fontWeight: FontWeight.w700),
                  ),
                ),
              ],
            ),
          )*/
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
      service.fieldsAutoUpdateEnabled,);
  }
}
