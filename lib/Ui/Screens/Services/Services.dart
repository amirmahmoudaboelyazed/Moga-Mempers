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
    // data.forEach((element) {
    //   print('objectService:: ${element.nameAr}::${element.id}');
    // });
    double aspectRatio = 1.3;
    if (MediaQuery.of(context).size.height < 500) {
      aspectRatio = 1.0;
    }
    return Container(
      margin: const EdgeInsets.fromLTRB(0, 0, 0, 0),
      child: MediaQuery.removePadding(
        context: context,
        removeTop: true,
        child: ListView.builder(
          physics: const NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          itemCount: data.length,
          itemBuilder: (context, index) => ServiceTile(data[index], providerID,ProviderIcon, providerName,
              categoryID, categoryName),
        ),
      ),
      /*child: GridView(
          physics: const NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          // itemCount: data.length,
          padding: EdgeInsets.zero,
          children: [
            // render all the cards with *automatic child placement*
            for (var i = 0; i < data.length; i++)
              Stack(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      i % 2 == 0
                          ? Container(
                              width: 10,
                              height: 15,
                            )
                          : Container(
                              width: 10,
                              height: 15,
                            ),
                      Expanded(
                          child:  ServiceTile(data[i], providerID,ProviderIcon, providerName,
                              categoryID, categoryName),),
                      i % 2 == 1
                          ? Container(
                              width: 10,
                              height: 15,
                            )
                          : Container(
                              width: 10,
                              height: 15,
                            )
                    ],
                  ),
                  i % 2 == 1
                      ? i == data.length - 1
                      ? SizedBox()
                      : Transform.translate(
                    offset: lan=="ar"? const Offset(15, 125): const Offset(-15, 125),
                    child: CircleAvatar(

                      backgroundImage: AssetImage(
                        "assets/images/moga_orange.png",
                      ),
                      radius: 15,
                    ),
                  )
                      : SizedBox(),
                ],
              ),
          ],
          // itemBuilder: (context, index) => CategoryTile(data[index]),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2, childAspectRatio: aspectRatio),
        ),
      )*/
    );

    // return  Container(
    //   margin: const EdgeInsets.fromLTRB(5, 0, 5, 0),
    //   child: MediaQuery.removePadding(
    //     context: context,
    //     removeTop: true,
    //     child: GridView.builder(
    //       physics: const NeverScrollableScrollPhysics(),
    //       shrinkWrap: true,
    //       itemCount: data.length,
    //       itemBuilder: (context, index) =>ServiceTile(data[index],providerID,providerName,categoryID,categoryName),
    //       gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
    //           crossAxisCount: 2, childAspectRatio: aspectRatio),
    //     ),
    //   ),
    // );
  }
}
