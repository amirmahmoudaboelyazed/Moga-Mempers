import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skycash/Cubit/HomeCubit/HomeCubit.dart';
import 'package:skycash/Model/General/MainCategory.dart';
import 'package:skycash/Ui/Utils/MainHeader.dart';
import 'package:skycash/Ui/Utils/Progress.dart';
import 'package:skycash/Ui/Widgets/Home/MainCategoryTile.dart';
import 'package:skycash/Utils/Colors/GeneralColor.dart';
import 'package:skycash/Utils/FontSizeFile.dart';
import 'package:skycash/Utils/Language/translation_strings.dart';

class Home extends StatefulWidget {
  @override
  _Home createState() => _Home();
}

class _Home extends State<Home> {
  @override
  Widget build(BuildContext context) {
    double aspectRatio = 1.3;
    if (MediaQuery.of(context).size.height < 500) {
      aspectRatio = 1.0;
    }
    List<MainCategory> data = getMainCategories();

    return Scaffold(
      backgroundColor: GeneralColor.white,
      body: Container(        color: GeneralColor.white,
        child: Column(
        children: [
          MainHeader(),
          Container(
            margin:const EdgeInsets.fromLTRB(10, 0, 10, 0),
            child: MediaQuery.removePadding(
              context: context,
              removeTop: true,
              child: GridView.builder(
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemCount: data.length,
                itemBuilder: (context, index) => MainCategoryTile(data[index]),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: aspectRatio),
              ),
            ),
          ),
        ],
      ),),
    );
  }

  List<MainCategory> getMainCategories() {
    List<MainCategory> list = [];
    list.add(MainCategory(
        name: Translations.of(context)!.services,
        img: "assets/images/creditcard.png"));
    list.add(MainCategory(
        name: Translations.of(context)!.reports,
        img: "assets/images/statistics.png"));
    list.add(MainCategory(
        name: Translations.of(context)!.sellersServices,
        img: "assets/images/users.png"));
    list.add(MainCategory(
        name: Translations.of(context)!.logout,
        img: "assets/images/logout.png"));
    return list;
  }
}
