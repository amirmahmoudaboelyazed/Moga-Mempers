import 'dart:io';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:mogapayment/Ui/Screens/Authoriation/Login.dart';
import 'package:mogapayment/Utils/Colors/GeneralColor.dart';
import 'package:mogapayment/Utils/Common.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite/sqflite.dart';

import '../../../Datebase/Datebase/datebase.dart';
import '../Home/MainHome.dart';

class Splash extends StatefulWidget {
  bool isLogin;

  Splash(this.isLogin);

  @override
  _Splash createState() => _Splash(isLogin);
}

class _Splash extends State<Splash> with SingleTickerProviderStateMixin{
  bool isLogin;

  _Splash(this.isLogin);
/*  late AnimationController _controller;
  late Animation<double> _rotationAnimation;
  late Animation<double> _positionAnimation;

  @override
  void initState() {
    super.initState();
    _deleteCacheDir();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 6),
    );

    // تحريك من تحت لفوق خلال أول 50% من الزمن
    _positionAnimation = Tween<double>(begin: 300, end: 0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.4, curve: Curves.easeOut),
      ),
    );

    // دوران خلال آخر 50%
    _rotationAnimation = Tween<double>(begin: 0, end: 3 * pi * 2).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.4, 1.0, curve: Curves.easeInOut),
      ),
    );

    _controller.forward();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          /// 🔹 Background image
          Positioned.fill(
            child: Image.asset(
              'assets/images/login_background.jpg',
              fit: BoxFit.cover,
            ),
          ),

          /// 🔹 Overlay
          Positioned.fill(
            child: Container(
              color: Colors.black.withOpacity(0.25),
            ),
          ),

          /// 🔹 Animated logo
          Center(
            child: AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                return Transform.translate(
                  offset: Offset(0, _positionAnimation.value),
                  child: Transform.rotate(
                    angle: _rotationAnimation.value,
                    child: CircleAvatar(
                      backgroundColor: Colors.white, // دايرة بيضا للوجو
                      radius: 100,
                      child: Image.asset(
                        "assets/images/app_logo.png",
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );


  }*/

  late AnimationController _controller;
  late Animation<double> _positionAnimation;
  late Animation<double> _bounceAnimation;

  @override
  void initState() {
    super.initState();
    _deleteCacheDir();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 6),
    );

    /// 🔹 1) الطلوع من تحت لفوق (زي ما هو)
    _positionAnimation = Tween<double>(begin: 300, end: 0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.4, curve: Curves.easeOut),
      ),
    );

    /// 🔹 2) Bounce عمودي بدل الـ Rotation (آخر 60%)
    _bounceAnimation = TweenSequence<double>([
      // نزول
      TweenSequenceItem(
        tween: Tween(begin: 0.0, end: 30.0)
            .chain(CurveTween(curve: Curves.easeIn)),
        weight: 1,
      ),
      // طلوع
      TweenSequenceItem(
        tween: Tween(begin: 30.0, end: 0.0)
            .chain(CurveTween(curve: Curves.easeOut)),
        weight: 1,
      ),
      // نزول أصغر
      TweenSequenceItem(
        tween: Tween(begin: 0.0, end: 15.0)
            .chain(CurveTween(curve: Curves.easeIn)),
        weight: 0.6,
      ),
      // استقرار
      TweenSequenceItem(
        tween: Tween(begin: 15.0, end: 0.0)
            .chain(CurveTween(curve: Curves.easeOut)),
        weight: 0.6,
      ),
    ]).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.4, 1.0),
      ),
    );

    _controller.forward();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: MediaQuery.removePadding(
        removeTop: true,
        context: context,
        child: Stack(
          children: [
            /// 🔹 Background image
            Positioned.fill(
              child: Image.asset(
                'assets/images/login_background.jpg',
                fit: BoxFit.cover,
              ),
            ),

            /// 🔹 Overlay
            Positioned.fill(
              child: Container(
                color: Colors.black.withOpacity(0.25),
              ),
            ),

            /// 🔹 Animated logo
            Center(
              child: AnimatedBuilder(
                animation: _controller,
                builder: (context, child) {
                  final offsetY =
                      _positionAnimation.value + _bounceAnimation.value;

                  return Transform.translate(
                    offset: Offset(0, offsetY),
                    child: CircleAvatar(
                      backgroundColor: Colors.white,
                      radius: 100,
                      child: Image.asset(
                        "assets/images/app_logo.png",
                        fit: BoxFit.contain,
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }


  Future<void> _deleteCacheDir() async {
    SharedPreferences _prefs = await SharedPreferences.getInstance();

    String currentVersion = _prefs.getString("AppVersion") ?? "";
    if (currentVersion == Common.VersionId) {
      Future.delayed(
          const Duration(seconds: 6),
          () => Navigator.pushAndRemoveUntil<dynamic>(
                context,
                MaterialPageRoute<dynamic>(builder: (BuildContext context) {
                  if (isLogin) {
                    return MainHome();
                  } else {
                    return Login();
                  }
                }),
                (route) => false,
              ));
    } else {
      await closeDatabaseConnections();
      await deleteDatabaseFile();
      _prefs.setString("AppVersion", Common.VersionId);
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

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
