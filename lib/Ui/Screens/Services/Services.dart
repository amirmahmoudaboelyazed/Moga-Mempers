import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mogapayment/Cubit/HomeCubit/HomeCubit.dart';
import 'package:mogapayment/Cubit/ServicesCubit/ServicesCubit.dart';
import 'package:mogapayment/Datebase/Entity/Service.dart';
import 'package:mogapayment/Ui/Utils/AppBarCustom.dart';
import 'package:mogapayment/Ui/Utils/NetworkErrorFullPage.dart';
import 'package:mogapayment/Ui/Utils/UtilsFunctions.dart';
import 'package:mogapayment/Ui/Widgets/Services/ServiceTile.dart';
import 'package:mogapayment/Utils/Colors/GeneralColor.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../Utils/Common.dart';

class Services extends StatefulWidget {
  String providerID;
  String ProviderIcon;
  String providerName;
  String categoryID;
  String categoryName;


  Services(
      this.providerID,this.ProviderIcon, this.providerName, this.categoryID, this.categoryName);

  @override
  _Services createState() =>
      _Services(providerID,ProviderIcon, providerName, categoryID, categoryName);
}

class _Services extends State<Services> {
  String providerID;
  String ProviderIcon;
  String providerName;
  String categoryID;
  String categoryName;

  _Services(
      this.providerID,this.ProviderIcon, this.providerName, this.categoryID, this.categoryName);

  String lan = "";

  getLan() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      lan = prefs.getString(Common.LANGUAGE) ?? "ar";
    });
  }

  @override
  Widget build(BuildContext context) {
    getLan();
    MediaQueryData mediaQuery = MediaQuery.of(context);
    double marginTop = mediaQuery.padding.top;
    return WillPopScope(
      onWillPop: () async {
        // Return false to disable the back button
        return false;
      },
      child: Scaffold(
        backgroundColor: GeneralColor.wGrey,
        body: Column(
          children: [
            Container(
              margin: EdgeInsets.fromLTRB(0, marginTop, 0, 10),
              child: AppBarCustom(
                providerName,
                    () {
                  Navigator.pop(context);
                },
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                physics: const ClampingScrollPhysics(),
                child: BlocProvider(
                  create: (_) =>
                  ServicesCubit()..getLocalServices(providerID, context),

                  child: BlocConsumer<ServicesCubit, ServicesState>(
                    listener: (context, state) {},
                    builder: (context, state) {
                      if (state is ServicesSuccessState) {
                        return state.dataList.isNotEmpty ?
                        setServices(state.dataList) :
                        BlocProvider(
                          create: (_) =>
                          HomeCubit()..getUnsavedItems(context, providerID, 2),
                          child: Container()
                        );
                        // return setServices(state.dataList);
                      } else if (state is ErrorState) {
                        UtilsFunctions.createToast(state.message);
                        return NetworkErrorFullPage();
                      } else {
                        // return HomeCubit().getUnsavedItems(context, providerID, 2);
                        return Container();
                      }
                    },
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  setServices(List<Service> data) {
    final filteredData = data
        .where((e) => e.isMainService == true && e.isAllowedService == true)
        .toList();

    double aspectRatio = .8;
    int itemsCount=3;
    if (MediaQuery.of(context).size.height < 500) {
      aspectRatio = 1.2;
      itemsCount=2;
    }
    if (filteredData.length==1) {
      aspectRatio = .5;
      itemsCount=1;
    }
    return Container(
      margin: const EdgeInsets.fromLTRB(0, 0, 0, 0),
      child: MediaQuery.removePadding(
        context: context,
        removeTop: true,
        child:GridView(
          physics: const ClampingScrollPhysics (),
      shrinkWrap: true,
      // itemCount: data.length,
      padding: EdgeInsets.zero,
      children: [
        // render all the cards with *automatic child placement*
        for (var i = 0; i < filteredData.length; i++)
          Stack(
            children: [

              Row(
                children: [
                  Expanded(
                    child: ServiceTile(filteredData[i], providerID,ProviderIcon, providerName,
                        categoryID, categoryName),
                  ),
                ],
              ),

            ],
          ),
      ],
      // itemBuilder: (context, index) => CategoryTile(data[index]),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: itemsCount, childAspectRatio: aspectRatio),
    ),
        /*ListView.builder(
          physics: const NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          itemCount: data.length,
          itemBuilder: (context, index) => ServiceTile(data[index], providerID,ProviderIcon, providerName,
              categoryID, categoryName),
        ),*/
      ),



    );

  }
}
