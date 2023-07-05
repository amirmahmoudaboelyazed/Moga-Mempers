import 'package:flutter/material.dart';
import 'package:skycash/Ui/Screens/Authoriation/Login.dart';
import 'package:skycash/Ui/Screens/Home/Home.dart';
import 'package:skycash/Utils/Colors/GeneralColor.dart';

import '../Home/MainHome.dart';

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
        const Duration(seconds: 4),
        () => Navigator.pushAndRemoveUntil<dynamic>(
          context,
          MaterialPageRoute<dynamic>(
            builder: (BuildContext context){
              if (isLogin) {
                return MainHome();
              } else {
                return Login();
              }
            }
          ),
              (route) => false,
        ));

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: GeneralColor.white,
      body: Center(
        child: Image.asset(
          "assets/images/progress.gif",
          // height: 125.0,
          // width: 125.0,
        ),
      ),
    );
  }
}
