import 'package:mogapayment/Utils/Colors/GeneralColor.dart';
import 'package:mogapayment/Utils/Language/translation_strings.dart';
import 'package:flutter/material.dart';
import 'package:ndialog/ndialog.dart';
class Progress {
  static ProgressDialog? pr;

  static Future<void> show(BuildContext context) async {
    pr = ProgressDialog(
      context,
      blur: 0,
      dialogTransitionType: DialogTransitionType.Shrink,
      dismissable: false,
      message: const Text("Message"),
      onDismiss: () {
        print("Do something onDismiss");
      },
    );
    pr?.setLoadingWidget(
        CircularProgressIndicator(
      valueColor: AlwaysStoppedAnimation(GeneralColor.appColor),

        )
      // Image.asset("assets/images/moga_orange.png"),
    );
    pr?.setMessage(Text(Translations.of(context)!.waitMoments));
    pr?.show();
  }

  static Future<void> showPrint(BuildContext context) async {
    pr = ProgressDialog(
      context,
      blur: 0,
      dialogTransitionType: DialogTransitionType.Shrink,
      dismissable: false,
      message: const Text("Message"),
      onDismiss: () {
        print("Do something onDismiss");
      },
    );
    pr?.setLoadingWidget(
        CircularProgressIndicator(
          valueColor: AlwaysStoppedAnimation(GeneralColor.appColor),

        )
      // Image.asset("assets/images/moga_orange.png"),
    );
    pr?.setMessage(Text("جاري طباعة التقرير 🖨"));
    pr?.show();
  }


  static void dismiss() {
    pr?.dismiss();
  }
}
