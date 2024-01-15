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
      backgroundColor: GeneralColor.white,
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
            itemCount: data!.length,
            itemBuilder: (context, index) => FavouriteTile(data[index])),
      ),
      /* child: GridView(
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
                      Expanded(child: FavouriteTile(data[i])),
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
                  i % 2 == 1? i == data.length - 1
                      ? SizedBox()
                      :
                       Transform.translate(
                          offset: lan == "ar"
                              ? const Offset(15, 125)
                              : const Offset(-15, 125),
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
        ),*/

    );

    //   Container(
    //   margin: const EdgeInsets.fromLTRB(10, 5, 10, 10),
    //   child: MediaQuery.removePadding(
    //     context: context,
    //     removeTop: true,
    //     child: ListView.builder(
    //       physics: const NeverScrollableScrollPhysics(),
    //       shrinkWrap: true,
    //       itemCount: list.length,
    //       itemBuilder: (context, index) => FavouriteTile(list[index]),
    //     ),
    //   ),
    // );
  }
}
