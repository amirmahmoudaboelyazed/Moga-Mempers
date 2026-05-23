import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mogapayment/Model/Response/AuthorizationResponse/LoginResponse.dart';
import 'package:mogapayment/Utils/Colors/GeneralColor.dart';

import '../../../Cubit/AuthorizationCubit/AuthCubit.dart';
import '../../../Utils/FontSizeFile.dart';

class DownloadServices extends StatefulWidget {
  final Data loginData;
  const DownloadServices({
    Key? key, required this.loginData,
  }) : super(key: key);

  @override
  _DownloadPhotos createState() => _DownloadPhotos();
}

class _DownloadPhotos extends State<DownloadServices> {


  @override
  void initState() {
    super.initState();
    BlocProvider.of<AuthCubit>(context).updateApp(context,widget.loginData);
  }

  Future<bool> _onWillPop() async {
    return (await showDialog(
      context: context,
      builder: (context) => new AlertDialog(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "خروج",
              style: TextStyle(color: Colors.red),
            ),
          ],
        ),
        content: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(
                child: Text(
                  "هل انت متأكد من المغادرة",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      color: Colors.black,
                      fontFamily: "Cairo",
                      fontWeight: FontWeight.bold),
                )),
          ],
        ),
        actions: <Widget>[
          new TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text("لا"),
          ),
          new TextButton(
            onPressed: () =>
            Platform.isAndroid ? SystemNavigator.pop() : exit(0),
            child: Text("نعم"),
          ),
        ],
      ),
    ));
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return WillPopScope(
      onWillPop: () => _onWillPop(),
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        body: Container(
          color: GeneralColor.white,
          width: screenWidth,
          height: screenHeight,
          child: SingleChildScrollView(
            child: Column(
              children: [
                Container(
                  margin: const EdgeInsets.fromLTRB(20, 90, 20, 20),
                  // decoration: BoxDecoration(
                  //   border: Border.all(width: 2, color: GeneralColor.appColor),
                  //   borderRadius: BorderRadius.circular(15.0),
                  // ),
                  child: Container(
                    padding: const EdgeInsets.fromLTRB(5, 0, 5, 25),
                    child: Column(
                      children: [
                        Container(
                          margin: const EdgeInsets.fromLTRB(0, 20, 0, 0),
                          child: Center(
                            child: Image.asset(
                              "assets/images/app_logo.png",
                              height: 150,
                              width: 250,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(
                  height: 20,
                ),





                Text(
                  "برجاء الانتظار حتي يتم تحميل بيانات الخدمات",
                  style: TextStyle(
                      color: GeneralColor.black,
                      fontSize: FontSizeFile.xs_size,
                      fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),




                Container(
                  child: Image.asset(
                    "assets/images/lo.gif",
                    height: 150,
                    width: 250,
                  ),
                ),






              ],
            ),
          ),
        ),
      ),
    );
  }


}
