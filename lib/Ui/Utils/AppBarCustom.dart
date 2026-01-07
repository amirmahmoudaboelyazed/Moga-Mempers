import 'package:flutter/material.dart';
import 'package:mogapayment/Utils/Colors/GeneralColor.dart';
import 'package:mogapayment/Utils/FontSizeFile.dart';

class AppBarCustom extends StatefulWidget {
  String title;
  Function() press;

  AppBarCustom(this.title, this.press);

  @override
  _AppBarCustomState createState() => _AppBarCustomState(title, press);
}

class _AppBarCustomState extends State<AppBarCustom> {
  String title;
  Function() press;

  _AppBarCustomState(this.title, this.press);

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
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
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          IconButton(
            onPressed: press,
            icon: Icon(
              Icons.double_arrow_outlined,
              color: Colors.white,
              size: MediaQuery.of(context).size.height < 500 ? 30 : 35,
            ),
          ),

          Text(
            title,
            style: TextStyle(
              color: Colors.white,
              fontSize: MediaQuery.of(context).size.height < 500
                  ? FontSizeFile.xxxs_size
                  : FontSizeFile.xs_size,
              fontWeight: FontWeight.w700,
            ),
          ),

          const Spacer(),

          /// 🔹 App Logo Container
          Container(
            height: MediaQuery.of(context).size.height < 500 ? 36 : 42,
            width: MediaQuery.of(context).size.height < 500 ? 36 : 42,
            margin: EdgeInsets.only(left: 10),
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle, // ⭕ مدوّر
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.2),
                  blurRadius: 6,
                  offset: Offset(0, 3),
                ),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.all(5),
              child: Image.asset(
                'assets/images/app_logo.png',
                fit: BoxFit.contain,
                height:  MediaQuery.of(context).size.height < 500 ? 35 : 40,
                width:  MediaQuery.of(context).size.height < 500 ? 35 : 40,
              ),
            ),
          ),
        ],
      ),

    );
  }
}
