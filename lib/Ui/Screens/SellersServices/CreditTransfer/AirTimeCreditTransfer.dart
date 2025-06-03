import 'dart:convert';
import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:mogapayment/Model/Body/SellersBody/airTimeTransfer.dart';
import 'package:mogapayment/Model/Response/HomeResponse/credit_response.dart';
import 'package:mogapayment/Ui/Utils/AppBarCustom.dart';
import 'package:mogapayment/Ui/Utils/GeneralInputField.dart';
import 'package:mogapayment/Ui/Utils/RoundedButton.dart';
import 'package:mogapayment/Ui/Utils/UtilsFunctions.dart';
import 'package:mogapayment/Utils/Colors/GeneralColor.dart';
import 'package:mogapayment/Utils/Common.dart';
import 'package:mogapayment/Utils/FontSizeFile.dart';
import 'package:mogapayment/Utils/Language/translation_strings.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../Model/Body/SellersBody/transfer_body.dart';
import '../../../../Repositry/SellersRepositry.dart';
import '../../../Utils/Progress.dart';
import '../../Home/MainHome.dart';

class AirTimeCreditTransfer extends StatefulWidget {


  const AirTimeCreditTransfer(
      {Key? key, })
      : super(key: key);

  @override
  _AirTimeCreditTransfer createState() => _AirTimeCreditTransfer();
}

class _AirTimeCreditTransfer extends State<AirTimeCreditTransfer> {

  TextEditingController valueController = TextEditingController();
  TextEditingController notesController = TextEditingController();
  CreditResponse? creditResponse;


  @override
  void initState() {
    // TODO: implement initState
    super.initState();

  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    MediaQueryData mediaQuery = MediaQuery.of(context);
    double marginTop = mediaQuery.padding.top;
    return Scaffold(
      backgroundColor: GeneralColor.wGrey,
      body: Column(
          children: [
        Container(
          margin: EdgeInsets.fromLTRB(0, marginTop, 0, 0),
          child: AppBarCustom(Translations().airTimeCreditTransfer, () {
            Navigator.pop(context);
          }),
        ),
            SizedBox(height: 10,),
            Row(
              children: [
                Expanded(
                  child: Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15.0),
                    ),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 5),
                      child: Text(
                        Translations().transferCreditAlarm,
                        style: TextStyle(
                            color: GeneralColor.appColor,
                            fontSize: FontSizeFile.xs_size,
                            fontWeight: FontWeight.w600),),
                    ),
                  ),
                ),

              ],
            ),
        Container(
          margin: const EdgeInsets.fromLTRB(20, 20, 20, 0),
          child: Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10.0),
            ),
            child: Container(
              padding: const EdgeInsets.all(15),
              child: Column(
                children: [
                  Column(
                    children: [
                      Container(
                        margin:
                        const EdgeInsets.fromLTRB(0, 10, 0, 10),
                        child: GeneralInputField(
                          text: Translations.of(context)!.amount,
                          controller: valueController,
                          textInputType: TextInputType.number,
                          readOnly: false,
                        ),
                      ),
                      Container(
                        margin:
                        const EdgeInsets.fromLTRB(0, 20, 0, 10),
                        child: RoundedButton(
                          Translations.of(context)!.transferBalance,
                              () {
                            _validate();
                          },
                          GeneralColor.appColor,
                          GeneralColor.white,
                        ),
                      )
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ]),
    );
  }

  _validate() async {
    double amount=double.parse(valueController.text ) ;
    SharedPreferences prefs = await SharedPreferences.getInstance();
    if (prefs.getDouble(Common.CurrentServiceBalance)! < amount) {
      UtilsFunctions.createToast('عفوا رصيدك الحالي اقل من قيمة التحويل برجاء المتابعة مع الادارة');
    }else if (valueController.text.isEmpty) {
      UtilsFunctions.createToast(Translations.of(context)!.fillAllData);
    } else {
      Progress.show(context);
      AirTimeTransferBody transferBody = AirTimeTransferBody(
          amount: valueController.text,
          notes: 'رصيد خدمات');
      try {
        http.Response response = await airTimeCreditTransferApi(transferBody);
        int statusCode = response.statusCode;
        Progress.dismiss();
        if (statusCode == 200) {
          var parsed = json.decode(response.body);
          if (parsed["Code"] == 200) {
            UtilsFunctions.createToast(parsed["Message"]);
            Navigator.pop(context);
            Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                    builder: (context) => MainHome()));

          } else {
            UtilsFunctions.createToast(parsed["Message"]);
          }
        } else {
          UtilsFunctions.createToast(
              Translations.of(context)!.errorPleaseTryAgain);
        }
      } catch (ex) {
        Progress.dismiss();
        UtilsFunctions.createToast(
            Translations.of(context)!.errorPleaseTryAgain);
      }
    }
  }
  void _showCovertProgress() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        title: Center(child: const Text("عملية تحويل رصيد خدمات الي رصيد اير تايم")),
        content: Directionality(
            textDirection: TextDirection.rtl,
            child: Text(
                'سيتم مراجعة طلبك من قبل الادارة برجاء المتابعة لاحقا!!')),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              Future.delayed(const Duration(milliseconds: 1000), () {

                Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                        builder: (context) => MainHome()));
              });
            },
            child: const Text(
              "موافق",
              style: TextStyle(
                  color: Colors.red, fontSize: 14, fontWeight: FontWeight.w700),
            ),
          ),

        ],
      ),
    );
  }
}
