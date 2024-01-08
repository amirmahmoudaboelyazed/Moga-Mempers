import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skycash/Cubit/ServicesCubit/ServicesCubit.dart';
import 'package:skycash/Datebase/Entity/Category.dart';
import 'package:skycash/Ui/Screens/Services/ServicesEnquiry.dart';
import 'package:skycash/Datebase/Entity/Service.dart';
import 'package:skycash/Model/Response/ServicesResponse/ServicesListResponse.dart';
import 'package:skycash/Utils/AppUrl.dart';
import 'package:skycash/Utils/Colors/GeneralColor.dart';
import 'package:skycash/Utils/FontSizeFile.dart';

class ServiceTile extends StatefulWidget {
  Service service;
  String providerID;
  String providerName;
  String categoryID;
  String categoryName;

  ServiceTile(this.service, this.providerID, this.providerName,this.categoryID,this.categoryName);

  @override
  _ServiceTile createState() => _ServiceTile(service, providerID,providerName,categoryID,categoryName);
}

class _ServiceTile extends State<ServiceTile> {
  Service service;
  String providerID;
  String providerName;
  String categoryID;
  String categoryName;

  _ServiceTile(this.service, this.providerID, this.providerName,this.categoryID,this.categoryName);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      child: Card(

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15.0),
          ),
          margin: const EdgeInsets.fromLTRB(5, 5, 5, 5),
          child: Container(
            height: 80,
            padding: const EdgeInsets.symmetric(horizontal: 2),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                service.icon.isNotEmpty?
                Image.network(
                  "https://${AppUrl.AppDomain}${service.icon}",
                  height: 60,
                  width: 60,

                  fit: BoxFit.fill,
                  errorBuilder: (context, error, stackTrace) {
                    // print(error); //do something
                    return  SizedBox(
                      height: 55,
                      width: 55,
                    );
                  },

                  // width: screenWidth.width,
                ): Image.asset("assets/images/app_logo.png"),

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
                  ),),
              ],
            ),
          )
      ),
      onTap: () {
        BlocProvider.of<ServicesCubit>(context).checkDirectPay(
            service.id.toString(),
            service.nameAr,
            service.currentServiceProviderId.toString(),
            providerID,providerName,categoryID,categoryName,service.paymentType,
            context,service.ExceptionCase);
        // Navigator.push(
        //     context,
        //     MaterialPageRoute(
        //         builder: (context) => ServicesEnquiry(
        //             service.id.toString(), service.nameAr, service.currentServiceProviderId.toString())));
      },
    );
  }
}
