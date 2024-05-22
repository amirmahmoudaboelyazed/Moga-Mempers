import 'dart:io';

import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:restart_app/restart_app.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:mogapayment/Ui/Screens/Authoriation/Login.dart';
import 'package:mogapayment/Ui/Screens/Home/Home.dart';
import 'package:mogapayment/Utils/Colors/GeneralColor.dart';
import 'package:floor/floor.dart';
import 'package:mogapayment/Utils/Common.dart';
import 'package:sqflite/sqflite.dart';
import '../../../Datebase/Datebase/datebase.dart';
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
    _deleteCacheDir();
    // Future.delayed(
    //     const Duration(seconds: 4),
    //     () => Navigator.pushAndRemoveUntil<dynamic>(
    //           context,
    //           MaterialPageRoute<dynamic>(builder: (BuildContext context) {
    //             if (isLogin) {
    //               return MainHome(false,"");
    //             } else {
    //               return Login();
    //             }
    //           }),
    //           (route) => false,
    //         ));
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

  Future<void> _deleteCacheDir() async {
    SharedPreferences _prefs = await SharedPreferences.getInstance();

    String currentVersion = _prefs.getString("AppVersion") ?? "";
    if (currentVersion == Common.version) {
      Future.delayed(
          const Duration(seconds: 4),
          () => Navigator.pushAndRemoveUntil<dynamic>(
                context,
                MaterialPageRoute<dynamic>(builder: (BuildContext context) {
                  if (isLogin) {
                    return MainHome(false,"");
                  } else {
                    return Login();
                  }
                }),
                (route) => false,
              ));
    } else {
      await closeDatabaseConnections();
      await deleteDatabaseFile();
      _prefs.setString("AppVersion", Common.version);
      Common.logout();
      // _prefs.setString(Common.OldMessage, "");
      // _prefs.setString(Common.LoginName, "");
      // _prefs.setString(Common.Password, "");
      // _prefs.setBool(Common.isSave, false);
      Navigator.pushAndRemoveUntil<dynamic>(
        context,
        MaterialPageRoute<dynamic>(
          builder: (BuildContext context) => Login(),
        ),
        (route) => false,
      );
    }
  }

  Future<void> closeDatabaseConnections() async {
    final database =
        await $FloorAppDatabase.databaseBuilder('app_database.db').build();
    await database.close();
  }

  Future<void> deleteDatabaseFile() async {
    final dbPath = await getDatabasesPath();
    final dbFile = File('$dbPath/app_database.db');

    if (await dbFile.exists()) {
      await dbFile.delete();
      print('Database file deleted.');
    } else {
      print('Database file does not exist.');
    }
  }
}
