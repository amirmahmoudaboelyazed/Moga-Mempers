import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skycash/Ui/Widgets/Home/CategoryTile.dart';
import 'package:skycash/Utils/Colors/GeneralColor.dart';

import 'package:skycash/Ui/Utils/AppBarCustom.dart';
import 'package:skycash/Ui/Utils/NetworkErrorFullPage.dart';
import 'package:skycash/Ui/Utils/UtilsFunctions.dart';
import 'package:skycash/Utils/Colors/GeneralColor.dart';
import 'package:skycash/Ui/Screens/Home/Home.dart';
import 'package:skycash/Cubit/HomeCubit/HomeCubit.dart';
import 'package:skycash/Datebase/Entity/Category.dart';

import 'package:skycash/Ui/Utils/NetworkErrorFullPage.dart';
import 'package:skycash/Ui/Utils/ProgressWidget.dart';
import 'package:skycash/Ui/Utils/UtilsFunctions.dart';
import 'package:skycash/Utils/FontSizeFile.dart';
import 'package:skycash/Utils/Language/translation_strings.dart';

class Categories extends StatefulWidget {
  @override
  _Categories createState() => _Categories();
}

class _Categories extends State<Categories> {
  @override
  Widget build(BuildContext context) {
    double marginTop = MediaQuery.of(context).padding.top;

    return Scaffold(
      backgroundColor: GeneralColor.white,
      body: Container(
        color: GeneralColor.white,
        child: Column(
          children: [
            Container(
              margin: EdgeInsets.fromLTRB(0, marginTop, 0, 10),
              child: AppBarCustom(
                Translations.of(context)!.services,
                () {
                  Navigator.push(
                      context, MaterialPageRoute(builder: (context) => Home()));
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
    );
  }

  setCategories(List<Category> data) {
    data = addFavItem(data);
    double aspectRatio = 0.75;
    if (MediaQuery.of(context).size.height < 500) {
      aspectRatio = 0.45;
    }
    return Container(
      margin: const EdgeInsets.fromLTRB(5, 0, 5, 0),
      child: MediaQuery.removePadding(
        context: context,
        removeTop: true,
        child: GridView.builder(
          physics: const NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          itemCount: data.length,
          itemBuilder: (context, index) => CategoryTile(data[index]),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3, childAspectRatio: aspectRatio),
        ),
      ),
    );
  }

  List<Category> addFavItem(List<Category> data) {
    List<Category> newList = [];
    Category category = Category(-1, Translations.of(context)!.favourite, "",
        "assets/images/star.png", -1);
    newList.add(category);
    for (int i = 0; i < data.length; i++) {
      newList.add(data[i]);
    }
    return newList;
  }
}
