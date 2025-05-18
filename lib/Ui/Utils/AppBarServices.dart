import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mogapayment/Ui/Widgets/Services/FavouriteSection.dart';
import 'package:mogapayment/Utils/Colors/GeneralColor.dart';

import '../../Cubit/ServicesCubit/ServicesCubit.dart';
import '../../Utils/FontSizeFile.dart';


class AppBarServices extends StatefulWidget {
  String serviceID;
  String title;
  Function() press;

  AppBarServices(this.serviceID, this.title, this.press);

  @override
  _AppBarServices createState() => _AppBarServices(serviceID, title, press);
}

class _AppBarServices extends State<AppBarServices> {
  String serviceID;
  String title;
  Function() press;
  Color color = Colors.grey;

  _AppBarServices(this.serviceID, this.title, this.press);

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      decoration: BoxDecoration(
        shape: BoxShape.rectangle,
        color: GeneralColor.appColor,
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(15.0),
          bottomRight: Radius.circular(15.0),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [

              IconButton(
                onPressed: press,
                icon:  Icon(
                  Icons.double_arrow_outlined,
                  color: Colors.white,
                  size: MediaQuery.of(context).size.height < 500?30:35,
                ),
              ),
              Container(
                child: Text(
                  title,
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: MediaQuery.of(context).size.height < 500? FontSizeFile.xxxs_size:FontSizeFile.xxs_size,
                      fontWeight: FontWeight.bold),
                ),
              )
            ],
          ),
          Container(

            child: BlocProvider(
              create: (_) =>
              ServicesCubit()..isFavouriteService(serviceID, context),
              child: BlocConsumer<ServicesCubit, ServicesState>(
                listener: (context, state) {},
                builder: (context, state) {
                  if (state is FavSuccessState) {
                    return FavouriteSection(state.service!);
                  } else {
                    return Container();
                  }
                },
              ),
            ),
          ),
        ],
      ),
    );
  }}
