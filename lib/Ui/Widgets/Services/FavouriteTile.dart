import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skycash/Utils/AppUrl.dart';
import 'package:skycash/Utils/Colors/GeneralColor.dart';
import 'package:skycash/Utils/FontSizeFile.dart';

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
      child:  Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15.0),
          ),
          margin: const EdgeInsets.fromLTRB(20, 10, 20, 5),
          child: Container(
            padding: const EdgeInsets.fromLTRB(15, 15, 15, 15),
            child: Row(
              children: [
                Image.network(
                  "https://${AppUrl.AppDomain}${service.icon}",
                  height: 30,
                  width: 30,
                  errorBuilder: (context, error, stackTrace) {
                    // print(error); //do something
                    return const SizedBox(
                      height: 30,
                      width: 30,
                    );
                  },

                  // width: screenWidth.width,
                ),

                Container(
                  margin: const EdgeInsets.fromLTRB(15, 0, 15, 0),
                  child: Text(
                    service.nameAr,
                    style: TextStyle(
                        color: GeneralColor.black,
                        fontSize: FontSizeFile.s_size,
                        fontWeight: FontWeight.w700),
                  ),
                ),
              ],
            ),
          )),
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
