import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:mogapayment/Cubit/HomeCubit/HomeCubit.dart';
import 'package:mogapayment/Datebase/Entity/Category.dart';
import 'package:mogapayment/Ui/Screens/Home/MainHome.dart';
import 'package:mogapayment/Ui/Screens/Home/Menu.dart';
import 'package:mogapayment/Ui/Utils/NetworkErrorFullPage.dart';
import 'package:mogapayment/Ui/Utils/ProgressWidget.dart';
import 'package:mogapayment/Ui/Utils/UtilsFunctions.dart';
import 'package:mogapayment/Ui/Widgets/Home/CategoryTile.dart';
import 'package:mogapayment/Utils/Colors/GeneralColor.dart';
import 'package:mogapayment/Ui/Utils/Progress.dart';
import 'package:mogapayment/Utils/FontSizeFile.dart';
import 'package:mogapayment/Utils/Language/translation_strings.dart';

import '../../../Utils/Common.dart';
import '../../Utils/AppBarCustom.dart';

class Home extends StatefulWidget {
  @override
  _Home createState() => _Home();
}

class _Home extends State<Home> {
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey(); // Create a key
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
    double marginTop = MediaQuery.of(context).padding.top;

    return WillPopScope(
      onWillPop: () async {
        // Return false to disable the back button
        return false;
      },
      child: Scaffold(
        body: Container(
          color: GeneralColor.wGrey,
          child: Column(
            children: [
              Container(
                margin: EdgeInsets.fromLTRB(0, marginTop, 0, 10),
                child: AppBarCustom(
                  Translations.of(context)!.services,
                      () {
                    // Navigator.pop(context);
                        Navigator.push<dynamic>(
                          context,
                          MaterialPageRoute<dynamic>(
                            builder: (BuildContext context) => MainHome(),
                          ),

                        );
                      },
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  physics: const ClampingScrollPhysics(),
                  child: BlocProvider(
                    create: (_) => HomeCubit()..getLocalCategories(context),
                    child: BlocConsumer<HomeCubit, HomeState>(
                      listener: (context, state) {},
                      builder: (context, state) {
                        if (state is CategoriesLoadState) {
                          return ProgressWidget();
                        } else if (state is CategoriesSuccessState) {
                          return setCategories(state.dataList);
                        } else if (state is CategoriesErrorState) {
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
        ),
      ),
    );
  }

  // setCategories(List<Category> data) {
  //   data = addFavItem(data);
  //   double aspectRatio = 1.2;
  //   if (MediaQuery.of(context).size.height < 500) {
  //     aspectRatio = 1.0;
  //   }
  //   return Container(
  //     margin: const EdgeInsets.fromLTRB(5, 0, 5, 0),
  //     child: MediaQuery.removePadding(
  //       context: context,
  //       removeTop: true,
  //       child: GridView.builder(
  //         physics: const NeverScrollableScrollPhysics(),
  //         shrinkWrap: true,
  //         itemCount: data.length,
  //         itemBuilder: (context, index) => CategoryTile(data[index]),
  //         gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
  //             crossAxisCount: 2, childAspectRatio: aspectRatio),
  //       ),
  //     ),
  //   );
  // }

  setCategories(List<Category> data) {
    data = addFavItem(data);
    double aspectRatio = .73;
    int itemsCount=4;
    if (MediaQuery.of(context).size.height < 500) {
      aspectRatio = .45;
      itemsCount=3;
    }
    return Container(
      margin: const EdgeInsets.fromLTRB(0, 0, 0, 0),
      child: MediaQuery.removePadding(
        context: context,
        removeTop: true,
        child: GridView(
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
                        width: 5,
                        height: 5,
                      )
                          : Container(
                        width: 5,
                        height: 5,
                      ),
                      Expanded(child: CategoryTile(data[i])),
                      i % 2 == 1
                          ? Container(
                        width: 5,
                        height: 5,
                      )
                          : Container(
                        width:5,
                        height: 5,
                      )
                    ],
                  ),
                  // i % 2 == 1
                  //     ? i == data.length - 1
                  //     ? SizedBox()
                  //     : Transform.translate(
                  //   offset: lan == "ar"
                  //       ? const Offset(15, 100)
                  //       : const Offset(-15, 106),
                  //   child: CircleAvatar(
                  //     backgroundImage: AssetImage(
                  //       "assets/images/moga_orange.png",
                  //     ),
                  //     radius: 15,
                  //   ),
                  // )
                      // : SizedBox(),
                ],
              ),
          ],
          // itemBuilder: (context, index) => CategoryTile(data[index]),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: itemsCount, childAspectRatio: aspectRatio),
        ),
      ),
    );
  }

  List<Category> addFavItem(List<Category> data) {
    List<Category> newList = [];
    Category category = Category(-1, Translations.of(context)!.favourite, "",
        "assets/images/favorite.png", -1);
    newList.add(category);
    for (int i = 0; i < data.length; i++) {
      newList.add(data[i]);
    }
    return newList;
  }



}
