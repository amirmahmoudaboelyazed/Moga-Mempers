import 'package:flutter/material.dart';
import 'package:skycash/Ui/Screens/Authoriation/Login.dart';
import 'package:skycash/Ui/Screens/Home/Home.dart';
import 'package:skycash/Ui/Screens/Home/Home.dart';
import 'package:skycash/Utils/Colors/GeneralColor.dart';

class Splash extends StatefulWidget {
  bool isLogin;

  Splash(this.isLogin);

  @override
  _Splash createState() => _Splash(isLogin);
}

class _Splash extends State<Splash> {
  bool isLogin;

  _Splash(this.isLogin);

  @override
  void initState() {
    super.initState();
    Future.delayed(
        const Duration(seconds: 7),
        () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) {
                if (isLogin) {
                  return Home();
                } else {
                  return Login();
                }
              }),
            ));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: GeneralColor.white,
      body: Center(child: Image.asset(
        "assets/images/progress.gif",
        height: 250.0,
        width: 250.0,
      ),),
    );
  }
}
