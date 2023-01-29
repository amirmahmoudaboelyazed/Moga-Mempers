import 'package:flutter/material.dart';
import 'package:skycash/Ui/Screens/SellersServices/SellersServicesCategory.dart';
import 'package:skycash/Ui/Utils/AppBarCustom.dart';
import 'package:skycash/Ui/Utils/GeneralInputField.dart';
import 'package:skycash/Ui/Utils/RoundedButton.dart';
import 'package:skycash/Utils/Colors/GeneralColor.dart';
import 'package:skycash/Utils/Language/translation_strings.dart';

class CreateNewAccount extends StatefulWidget {
  bool outSide;

  CreateNewAccount(this.outSide);

  @override
  _CreateNewAccount createState() => _CreateNewAccount(outSide);
}

class _CreateNewAccount extends State<CreateNewAccount> {
  bool outSide;

  _CreateNewAccount(this.outSide);

  TextEditingController clientNameController = TextEditingController();
  TextEditingController fullNameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController phoneNumberController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    MediaQueryData mediaQuery = MediaQuery.of(context);
    double marginTop = mediaQuery.padding.top;
    return Scaffold(
      backgroundColor: GeneralColor.wGrey,
      body: Column(children: [
        Container(
          margin: EdgeInsets.fromLTRB(0, marginTop, 0, 0),
          child: AppBarCustom(Translations.of(context)!.createNewAcc, () {
            Navigator.push(
                context, MaterialPageRoute(builder: (context) => SellersServicesCategory()));
          }),
        ),
        Expanded(
          child: SingleChildScrollView(
            child: Container(
              margin: const EdgeInsets.fromLTRB(20, 20, 20, 0),
              child: Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10.0),
                ),
                child: Container(
                  padding: const EdgeInsets.all(15),
                  child: Column(
                    children: [
                      Container(
                        margin: const EdgeInsets.fromLTRB(0, 10, 0, 10),
                        child: GeneralInputField(
                            text: Translations.of(context)!.clientName,
                            controller: clientNameController,
                            textInputType: TextInputType.text),
                      ),
                      Container(
                        margin: const EdgeInsets.fromLTRB(0, 10, 0, 10),
                        child: GeneralInputField(
                            text: Translations.of(context)!.fullNameClient,
                            controller: fullNameController,
                            textInputType: TextInputType.text),
                      ),
                      Container(
                        margin: const EdgeInsets.fromLTRB(0, 10, 0, 10),
                        child: GeneralInputField(
                            text: Translations.of(context)!.password,
                            controller: passwordController,
                            textInputType: TextInputType.text),
                      ),
                      Container(
                        margin: const EdgeInsets.fromLTRB(0, 10, 0, 10),
                        child: GeneralInputField(
                            text: Translations.of(context)!.phoneNum,
                            controller: phoneNumberController,
                            textInputType: TextInputType.number),
                      ),
                      Container(
                        margin: const EdgeInsets.fromLTRB(0, 20, 0, 10),
                        child: RoundedButton(
                          Translations.of(context)!.send,
                          () {
                            // _validate();
                          },
                          GeneralColor.appColor,
                          GeneralColor.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ]),
    );
  }
}
