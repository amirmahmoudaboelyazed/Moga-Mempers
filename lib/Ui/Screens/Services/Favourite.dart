import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../Cubit/HomeCubit/HomeCubit.dart';
import '../../../Datebase/Entity/Service.dart';
import '../../../Utils/Colors/GeneralColor.dart';
import '../../../Utils/Common.dart';
import '../../../Utils/Language/translation_strings.dart';
import '../../Utils/AppBarCustom.dart';
import '../../Utils/NetworkErrorFullPage.dart';
import '../../Utils/ProgressWidget.dart';
import '../../Utils/UtilsFunctions.dart';
import '../../Widgets/Services/FavouriteTile.dart';

class Favourite extends StatefulWidget {
  @override
  _Favourite createState() => _Favourite();
}

class _Favourite extends State<Favourite> {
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
    return Scaffold(
      backgroundColor: GeneralColor.wGrey,
      body: Column(
        children: [
          Container(
            margin: EdgeInsets.fromLTRB(0, marginTop, 0, 10),
            child: AppBarCustom(
              Translations.of(context)!.favourite,
              () {
                Navigator.pop(context);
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

  setFav(List<Service> data) {
    final filteredData = data.where((e) => e.isMainService == true).toList();
    double aspectRatio = .8;
    int itemsCount = 3;
    if (MediaQuery.of(context).size.height < 500) {
      aspectRatio = 1.2;
      itemsCount = 2;
    }
    if (filteredData.length == 1) {
      aspectRatio = .5;
      itemsCount = 1;
    }
    return Container(
        margin: const EdgeInsets.fromLTRB(0, 0, 0, 0),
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
              for (var i = 0; i < filteredData.length; i++)
                Stack(
                  children: [
                    Row(
                      children: [
                        Expanded(child: FavouriteTile(filteredData[i])),
                      ],
                    ),
                  ],
                ),
            ],
            // itemBuilder: (context, index) => CategoryTile(data[index]),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: itemsCount, childAspectRatio: aspectRatio),
          ),
        )

        //   ListView.builder(
        //       physics: const NeverScrollableScrollPhysics(),
        //       shrinkWrap: true,
        //       itemCount: data.length,
        //       itemBuilder: (context, index) => FavouriteTile(data[index])),
        // ),

        );
  }
}
