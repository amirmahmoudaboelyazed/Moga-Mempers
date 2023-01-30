import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skycash/Cubit/HomeCubit/HomeCubit.dart';
import 'package:skycash/Ui/Utils/AppBarCustom.dart';
import 'package:skycash/Ui/Utils/NetworkErrorFullPage.dart';
import 'package:skycash/Ui/Utils/UtilsFunctions.dart';
import 'package:skycash/Ui/Widgets/Home/FavouriteTile.dart';
import 'package:skycash/Utils/Colors/GeneralColor.dart';
import 'package:skycash/Utils/Common.dart';
import 'package:skycash/Utils/FontSizeFile.dart';
import 'package:skycash/Utils/Language/translation_strings.dart';

import '../../../Datebase/Entity/Service.dart';
import '../../Utils/ProgressWidget.dart';
import '../Services/Categories.dart';

class Favourite extends StatefulWidget {
  @override
  _Favourite createState() => _Favourite();
}

class _Favourite extends State<Favourite> {
  @override
  Widget build(BuildContext context) {
    double marginTop = MediaQuery.of(context).padding.top;
    return Scaffold(
      backgroundColor: GeneralColor.white,
      body: Column(
        children: [
          Container(
            margin: EdgeInsets.fromLTRB(0, marginTop, 0, 10),
            child: AppBarCustom(
              Translations.of(context)!.favourite,
              () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (context) => Categories()));
              },
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              physics: const ClampingScrollPhysics(),
              child: BlocProvider(
                create: (_) => HomeCubit()..getFavServices(context),
                child: BlocConsumer<HomeCubit, HomeState>(
                  listener: (context, state) {},
                  builder: (context, state) {
                    if (state is FavouritesLoadState) {
                      return ProgressWidget();
                    } else if (state is FavouritesSuccessState) {
                      return setFav(state.services);
                    } else if (state is FavouritesErrorState) {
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

  setFav(List<Service> list) {
    return Container(
      margin: const EdgeInsets.fromLTRB(10, 5, 10, 10),
      child: MediaQuery.removePadding(
        context: context,
        removeTop: true,
        child: ListView.builder(
          physics: const NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          itemCount: list.length,
          itemBuilder: (context, index) => FavouriteTile(list[index]),
        ),
      ),
    );
  }
}
