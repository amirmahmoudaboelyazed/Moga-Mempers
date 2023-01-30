import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skycash/Cubit/HomeCubit/HomeCubit.dart';
import 'package:skycash/Cubit/ServicesCubit/ServicesCubit.dart';
import 'package:skycash/Datebase/Entity/Service.dart';
import 'package:skycash/Ui/Utils/Progress.dart';
import 'package:skycash/Utils/AppUrl.dart';
import 'package:skycash/Utils/Colors/GeneralColor.dart';
import 'package:skycash/Utils/FontSizeFile.dart';
import 'package:skycash/Utils/Language/translation_strings.dart';

class FavouriteSection extends StatefulWidget {
  Service service;

  FavouriteSection(this.service);

  @override
  _FavouriteSection createState() => _FavouriteSection(service);
}

class _FavouriteSection extends State<FavouriteSection> {
  Service service;
  Color color = Colors.grey;
  bool isFav = false;

  _FavouriteSection(this.service);

  @override
  void initState() {
    if (service.isFavourite) {
      color = Colors.yellow;
    }
    isFav = service.isFavourite;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: () {
        updateFav(!isFav);
        setState(() {
          isFav=!isFav;
          if (color == Colors.yellow) {
            color = Colors.grey;
          } else {
            color = Colors.yellow;
          }
        });
      },
      icon: Icon(
        Icons.star,
        color: color,
      ),
    );
  }

  updateFav(bool value) {
    Progress.show(context);
    BlocProvider.of<HomeCubit>(context)
        .updateFavStatus(context, service.id.toString(),value);
  }
}
