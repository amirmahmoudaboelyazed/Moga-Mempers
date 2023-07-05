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
      child: Container(
          decoration: BoxDecoration(
            border: Border.all(width: 2, color: GeneralColor.appColor),
            borderRadius: BorderRadius.circular(15.0),
          ),
          margin: const EdgeInsets.fromLTRB(5, 10, 5, 5),
          child: Container(
            padding: const EdgeInsets.fromLTRB(0, 5, 0, 0),
            child: Stack(
              children: [
                Align(
                    alignment: Alignment.topCenter,
                    child:
                    Image.network(
                      "https://${AppUrl.AppDomain}${service.icon}",
                      height: 70,
                      width: 70,
                      fit: BoxFit.fill,
                      errorBuilder: (context, error, stackTrace) {
                        // print(error); //do something
                        return const SizedBox(
                          height: 70,
                          width: 70,
                        );
                      },

                      // width: screenWidth.width,
                    )

                ),
                Container(
                  alignment: Alignment.center,
                  margin: const EdgeInsets.fromLTRB(5, 80, 5, 0),
                  child: Text(
                    service.nameAr,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        color: Colors.black,
                        fontSize: FontSizeFile.xxs_size,
                        fontWeight: FontWeight.w700),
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
            providerID,providerName,categoryID,categoryName,service.paymentType,
            context);
        // Navigator.push(
        //     context,
        //     MaterialPageRoute(
        //         builder: (context) => ServicesEnquiry(
        //             service.id.toString(), service.nameAr, service.currentServiceProviderId.toString())));
      },
    );
  }
}
