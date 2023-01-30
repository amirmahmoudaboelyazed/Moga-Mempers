import 'package:flutter/material.dart';
import 'package:skycash/Ui/Screens/SellersServices/SellersServicesCategory.dart';
import 'package:skycash/Ui/Screens/Settings/SettingsCategory.dart';
import 'package:skycash/Ui/Utils/AppBarCustom.dart';
import 'package:skycash/Ui/Utils/GeneralInputField.dart';
import 'package:skycash/Ui/Utils/RoundedButton.dart';
import 'package:skycash/Utils/Colors/GeneralColor.dart';
import 'package:skycash/Utils/Language/translation_strings.dart';

class ChangePassword extends StatefulWidget {
  @override
  _ChangePassword createState() => _ChangePassword();
}

class _ChangePassword extends State<ChangePassword> {
  TextEditingController oldPassController = TextEditingController();
  TextEditingController newPassController = TextEditingController();
  TextEditingController retryNewPassController = TextEditingController();

  _ChangePassword();

  @override
  Widget build(BuildContext context) {
    MediaQueryData mediaQuery = MediaQuery.of(context);
    double marginTop = mediaQuery.padding.top;
    return Scaffold(
      backgroundColor: GeneralColor.white,
      body: Column(
        children: [
          Container(
            margin: EdgeInsets.fromLTRB(0, marginTop, 0, 10),
            child: AppBarCustom(
              Translations.of(context)!.changePass,
              () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => SellersServicesCategory()));
              },
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              child: Container(
                margin: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                decoration: BoxDecoration(
                  border: Border.all(width: 2, color: GeneralColor.appColor),
                  borderRadius: BorderRadius.circular(15.0),
                ),
                child: Container(
                  padding: const EdgeInsets.all(15),
                  child: Column(
                    children: [
                      Container(
                        margin: const EdgeInsets.fromLTRB(0, 10, 0, 10),
                        child: GeneralInputField(
                            text: Translations.of(context)!.oldPass,
                            controller: oldPassController,
                            textInputType: TextInputType.text),
                      ),
                      Container(
                        margin: const EdgeInsets.fromLTRB(0, 10, 0, 10),
                        child: GeneralInputField(
                            text: Translations.of(context)!.newPass,
                            controller: newPassController,
                            textInputType: TextInputType.text),
                      ),
                      Container(
                        margin: const EdgeInsets.fromLTRB(0, 10, 0, 10),
                        child: GeneralInputField(
                            text: Translations.of(context)!.retryPass,
                            controller: retryNewPassController,
                            textInputType: TextInputType.text),
                      ),
                      Container(
                        margin: const EdgeInsets.fromLTRB(0, 20, 0, 10),
                        child: RoundedButton(
                          Translations.of(context)!.change,
                          () {},
                          GeneralColor.appColor,
                          GeneralColor.white,
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
