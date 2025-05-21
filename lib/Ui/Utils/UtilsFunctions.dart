import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:intl/intl.dart';

class UtilsFunctions {
  static void createToast(String message) {
    Fluttertoast.showToast(
        msg: message.toString(),
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: Colors.black,
        textColor: Colors.white,
        fontSize: 16.0);
  }

  static String getCurrentDay() {
    final now = DateTime.now();
    final formatter = DateFormat(
        'dd-MM-yyyy', 'en'); // 👈 set locale to English
    return formatter.format(now);
  }



}
