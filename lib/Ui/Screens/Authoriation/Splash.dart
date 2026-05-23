import 'dart:io';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite/sqflite.dart';
import 'package:mogapayment/Ui/Screens/Authoriation/Login.dart';
import '../../../Utils/Common.dart';
import '../Home/MainHome.dart';
import '../../../Datebase/Datebase/datebase.dart';
import 'package:flutter/scheduler.dart';

class Splash extends StatefulWidget {
  final bool isLogin;

  Splash(this.isLogin);

  @override
  _Splash createState() => _Splash(isLogin);
}

class _Splash extends State<Splash> with SingleTickerProviderStateMixin {
  final bool isLogin;
  // late AnimationController _controller;
  // late Animation<double> _positionAnimation;
  // late Animation<double> _bounceAnimation;

  _Splash(this.isLogin);

  // @override
  // void initState() {
  //   super.initState();
  //
  //   // Animation Controller مع مدة أقصر عشان POS
  //   _controller = AnimationController(
  //     vsync: this,
  //     duration: const Duration(seconds: 2),
  //   );
  //
  //   _positionAnimation = Tween<double>(begin: 150, end: 0).animate(
  //     CurvedAnimation(parent: _controller, curve: Curves.easeOut),
  //   );
  //
  //   _bounceAnimation = TweenSequence<double>([
  //     TweenSequenceItem(tween: Tween(begin: 0.0, end: 15.0).chain(CurveTween(curve: Curves.easeIn)), weight: 1),
  //     TweenSequenceItem(tween: Tween(begin: 15.0, end: 0.0).chain(CurveTween(curve: Curves.easeOut)), weight: 1),
  //   ]).animate(
  //     CurvedAnimation(parent: _controller, curve: Interval(0.5, 1.0)),
  //   );
  //
  //   _controller.forward();
  //
  //   // بعد أول frame، نفحص النسخة والمسح
  //   SchedulerBinding.instance.addPostFrameCallback((_) => _checkVersionAndNavigate());
  // }
  AnimationController? _animationController;
  Animation<double>? _positionAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: Duration(milliseconds: 1500),
      vsync: this,
    );

    _positionAnimation = Tween<double>(begin: 1.0, end: 0.0).animate(
      CurvedAnimation(
        parent: _animationController!,
        curve: Interval(0.5, 1.0, curve: Curves.easeOutBack),
      ),
    );

    _animationController!.forward().then((_) {
      SchedulerBinding.instance.addPostFrameCallback((_) => _checkVersionAndNavigate());
    });
  }

  @override
  void dispose() {
    _animationController!.dispose();
    super.dispose();
  }
  Future<void> _checkVersionAndNavigate() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String currentVersion = prefs.getString("AppVersion") ?? "";

    if (currentVersion != Common.VersionId) {
      // مسح قاعدة البيانات القديمة فقط لو النسخة تغيرت
      await _deleteOldDatabase();
      prefs.setString("AppVersion", Common.VersionId);
      Common.logout();
      _navigateTo(Login());
    } else {
      // النسخة نفسها، ننقل مباشرة بعد 2 ثانية للـSplash animation
      // Future.delayed(const Duration(milliseconds: 2000), () {
        if (isLogin) {
          _navigateTo(MainHome());
        } else {
          _navigateTo(Login());
        }
      // });
    }
  }

  Future<void> _deleteOldDatabase() async {
    try {
      final database = await $FloorAppDatabase.databaseBuilder('app_database.db').build();
      await database.close();

      final dbPath = await getDatabasesPath();
      final dbFile = File('$dbPath/app_database.db');

      if (await dbFile.exists()) {
        await dbFile.delete();
        print('Database file deleted.');
      }
    } catch (e) {
      print('Error deleting old database: $e');
    }
  }

  void _navigateTo(Widget page) {
    Navigator.pushAndRemoveUntil<dynamic>(
      context,
      MaterialPageRoute<dynamic>(builder: (_) => page),
          (route) => false,
    );
  }

  // @override
  // void dispose() {
  //   _controller.dispose();
  //   super.dispose();
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.white,
        body: Center(
          child: AnimatedBuilder(
              animation: _animationController!,
              builder: (context, child) {
                return Transform.translate(
                  offset: Offset(0, _positionAnimation!.value * 1000),
                  child: CircleAvatar(
                      backgroundColor: Colors.white,
                      radius: 100,
                      child: Image.asset("assets/images/app_logo.png")),
                );
              }),
        ));


    //   Scaffold(
    //   body: Stack(
    //     children: [
    //       /// Background image
    //       Positioned.fill(
    //         child: Image.asset(
    //           'assets/images/login_background.jpg',
    //           fit: BoxFit.cover,
    //         ),
    //       ),
    //
    //       /// Overlay
    //       Positioned.fill(
    //         child: Container(color: Colors.black.withOpacity(0.25)),
    //       ),
    //
    //       /// Animated logo
    //       Center(
    //         child: AnimatedBuilder(
    //           animation: _controller,
    //           builder: (context, child) {
    //             final offsetY = _positionAnimation.value + _bounceAnimation.value;
    //             return Transform.translate(
    //               offset: Offset(0, offsetY),
    //               child: CircleAvatar(
    //                 backgroundColor: Colors.white,
    //                 radius: 80, // قللت الحجم شوي لتوفير RAM
    //                 child: Image.asset(
    //                   "assets/images/app_logo.png",
    //                   fit: BoxFit.contain,
    //                 ),
    //               ),
    //             );
    //           },
    //         ),
    //       ),
    //     ],
    //   ),
    // );
  }
}