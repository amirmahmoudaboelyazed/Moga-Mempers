import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mogapayment/Cubit/HomeCubit/HomeCubit.dart';
import 'package:mogapayment/Ui/Utils/Progress.dart';

import '../../../Datebase/Entity/Service.dart';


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
      color = Colors.blue;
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
          if (color == Colors.blue) {
            color = Colors.grey;
          } else {
            color = Colors.blue;
          }
        });
      },

      icon: ImageIcon(
        AssetImage("assets/images/like.png"),
        color: color,
        size: MediaQuery.of(context).size.height < 500?28:33,
      ),
      // icon: Icon(,
      //   color: color,
      //   size: 33,
      // ),
    );
  }

  updateFav(bool value) {
    Progress.show(context);
    BlocProvider.of<HomeCubit>(context)
        .updateFavStatus(context, service.id.toString(),value);
  }
}
