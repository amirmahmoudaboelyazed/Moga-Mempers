import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mogapayment/Cubit/HomeCubit/HomeCubit.dart';
import 'package:mogapayment/Ui/Utils/Progress.dart';

import '../../../Datebase/Entity/Service.dart';

class FavouriteSection2 extends StatefulWidget {
  final Service service;

  const FavouriteSection2(this.service, {Key? key}) : super(key: key);

  @override
  State<FavouriteSection2> createState() => _FavouriteSection2State();
}

class _FavouriteSection2State extends State<FavouriteSection2> {
  late bool isFav;

  @override
  void initState() {
    super.initState();
    isFav = widget.service.isFavourite;
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        _toggleFav();
      },
      child: Row(
        // mainAxisSize: MainAxisSize.min,
        children: [
          Checkbox(
            value: isFav,
            activeColor: Colors.blue,
            onChanged: (_) {
              _toggleFav();
            },
          ),

          const Text(
            "أضف الي المفضلة",
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  void _toggleFav() {
    bool newValue = !isFav;

    setState(() {
      isFav = newValue;
    });

    updateFav(newValue);
  }

  void updateFav(bool value) {
    // Progress.show(context);

    BlocProvider.of<HomeCubit>(context)
        .updateFavStatus(
      context,
      widget.service.id.toString(),
      value,
    );
  }
}