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
                  fontSize: MediaQuery.of(context).size.height < 500? FontSizeFile.xxxs_size:FontSizeFile.m_size,
                  fontWeight: FontWeight.bold),
            ),
          )
        ],
      ),
    );
  }
}
