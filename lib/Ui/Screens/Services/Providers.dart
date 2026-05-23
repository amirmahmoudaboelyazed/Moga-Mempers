import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mogapayment/Cubit/HomeCubit/HomeCubit.dart';
import 'package:mogapayment/Ui/Utils/ServicesProgress.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:mogapayment/Cubit/ServicesCubit/ServicesCubit.dart';
import 'package:mogapayment/Datebase/Entity/Provider.dart';
import 'package:mogapayment/Ui/Screens/Home/Home.dart';
import 'package:mogapayment/Ui/Utils/AppBarCustom.dart';
import 'package:mogapayment/Ui/Utils/NetworkErrorFullPage.dart';
import 'package:mogapayment/Ui/Utils/UtilsFunctions.dart';
import 'package:mogapayment/Utils/Colors/GeneralColor.dart';
import 'package:mogapayment/Ui/Widgets/Services/ProviderTile.dart';

import '../../../Utils/AppUrl.dart';
import '../../../Utils/Common.dart';
import '../../Widgets/Home/CategoryTile.dart';

class Providers extends StatefulWidget {
  String categoryID;
  String categoryName;

  Providers(this.categoryID, this.categoryName);

  @override
  _Providers createState() => _Providers(categoryID, categoryName);
}

class _Providers extends State<Providers> {
  String categoryID;
  String categoryName;

  _Providers(this.categoryID, this.categoryName);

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
    return Scaffold(
      backgroundColor: GeneralColor.wGrey,
      body: Column(
        children: [
          Container(
            margin: EdgeInsets.fromLTRB(0, marginTop, 0, 10),
            child: AppBarCustom(
              categoryName,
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
                ServicesCubit()
                  ..getLocalProviders(categoryID, context),
                child: BlocConsumer<ServicesCubit, ServicesState>(
                  listener: (context, state) {},
                  builder: (context, state) {
                    if (state is ProvidersSuccessState) {
                      return state.dataList.isNotEmpty ?
                       setProviders(state.dataList) :
                      BlocProvider(
                        create: (_) =>
                        HomeCubit()..getUnsavedItems(context, categoryID, 1),
                        child: BlocConsumer<ServicesCubit, ServicesState>(
                          listener: (context, state) {},
                          builder: (context, state) {
                            if (state is ProvidersSuccessState) {
                              return setProviders(state.dataList);
                            } else if (state is ErrorState) {
                              UtilsFunctions.createToast(state.message);
                              return NetworkErrorFullPage();
                            } else {
                              return Container();
                            }
                          },
                        ),
                      );
                    } else if (state is ErrorState) {
                      UtilsFunctions.createToast(state.message);
                      return NetworkErrorFullPage();
                    } else {
                      return Container();

                    }
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  setProviders(List<Provider> data) {

    double aspectRatio = .8;
    int itemsCount=3;
    if (MediaQuery.of(context).size.height < 500) {
      aspectRatio = 1.2;
      itemsCount=2;
    }
    if (data.length==1) {
      aspectRatio = .5;
      itemsCount=1;
    }
    return Container(
      child: MediaQuery.removePadding(
        context: context,
        removeTop: true,
        child: GridView(
          physics: const ClampingScrollPhysics(),
          shrinkWrap: true,
          // itemCount: data.length,
          padding: EdgeInsets.zero,
          children: [
            // render all the cards with *automatic child placement*
            for (var i = 0; i < data.length; i++)
              Stack(
                children: [
                  Row(
                    children: [
                      Expanded(child:  ProviderTile(data[i], categoryID, categoryName),),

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
            itemBuilder: (context, index) =>
                ProviderTile(data[index], categoryID, categoryName)),*/
      ),

    );

  }


}
