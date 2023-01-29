import 'package:flutter/material.dart';
import 'package:skycash/Ui/Screens/Home/Home.dart';
import 'package:skycash/Ui/Screens/SellersServices/SellersServicesCategory.dart';
import 'package:skycash/Ui/Utils/AppBarCustom.dart';
import 'package:skycash/Ui/Utils/GeneralInputField.dart';
import 'package:skycash/Ui/Utils/RoundedButton.dart';
import 'package:skycash/Utils/Colors/GeneralColor.dart';
import 'package:skycash/Utils/FontSizeFile.dart';
import 'package:skycash/Utils/Language/translation_strings.dart';

class TransferCredit extends StatefulWidget {
  @override
  _TransferCredit createState() => _TransferCredit();
}

class _TransferCredit extends State<TransferCredit> {
  TextEditingController centerNumController = TextEditingController();
  TextEditingController valueController = TextEditingController();
  TextEditingController notesController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery
        .of(context)
        .size
        .width;
    MediaQueryData mediaQuery = MediaQuery.of(context);
    double marginTop = mediaQuery.padding.top;
    return  Scaffold(

        backgroundColor: GeneralColor.wGrey,
        body: Column(children: [
          Container(
            margin: EdgeInsets.fromLTRB(0, marginTop, 0, 0),
            child: AppBarCustom(Translations.of(context)!.transferBalance, () {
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
                              text: Translations.of(context)!.centerNumber,
                              controller: centerNumController,
                              textInputType: TextInputType.number),
                        ),
                        Container(
                          margin: const EdgeInsets.fromLTRB(0, 10, 0, 10),
                          child: GeneralInputField(
                              text: Translations.of(context)!.amount,
                              controller: valueController,
                              textInputType: TextInputType.number),
                        ),
                        Container(
                          margin: const EdgeInsets.fromLTRB(0, 10, 0, 10),
                          child: GeneralInputField(
                              text: Translations.of(context)!.notes,
                              controller: notesController,
                              textInputType: TextInputType.text),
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
                        )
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
