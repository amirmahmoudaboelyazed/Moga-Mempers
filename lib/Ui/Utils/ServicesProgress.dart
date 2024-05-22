import 'package:mogapayment/Utils/Colors/GeneralColor.dart';
import 'package:mogapayment/Utils/Language/translation_strings.dart';
import 'package:flutter/material.dart';
import 'package:ndialog/ndialog.dart';
class ServicesProgress {
  static ProgressDialog? servicePr ;

  static Future<void> show(BuildContext context) async {
    servicePr = ProgressDialog(
      context,
      blur: 0,
      dialogTransitionType: DialogTransitionType.Shrink,
      dismissable: false,
      message: const Text("Message"),
      onDismiss: () {
        print("Do something onDismiss");
      },
    );
    servicePr?.setLoadingWidget(
        CircularProgressIndicator(
          valueColor: AlwaysStoppedAnimation(GeneralColor.appColor),

        )
      // Image.asset("assets/images/moga_orange.png"),
    );
    servicePr?.setMessage(Row(
      children: [
        Expanded(child: Text(Translations.of(context)!.servicesUpdate,textAlign: TextAlign.center,)),
      ],
    ));
    servicePr?.show();
  }

  static void dismiss() {
    servicePr?.dismiss();
  }
}
