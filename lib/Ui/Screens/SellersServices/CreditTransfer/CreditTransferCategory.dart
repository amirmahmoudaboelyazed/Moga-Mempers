import 'package:flutter/material.dart';
import 'package:mogapayment/Ui/Utils/AppBarCustom.dart';
import 'package:mogapayment/Ui/Utils/Progress.dart';
import 'package:mogapayment/Utils/Colors/GeneralColor.dart';
import 'package:mogapayment/Utils/FontSizeFile.dart';
import 'package:mogapayment/Utils/Language/translation_strings.dart';

import '../../../../Model/General/MainCategory.dart';
import '../../../Widgets/SellersServices/GeneralTile.dart';
import '../../Home/MainHome.dart';
import 'AirTimeCreditTransfer.dart';
import 'CreditTransfer.dart';

class CreditTransferCategory extends StatefulWidget {
  @override
  _CreditTransferCategory createState() => _CreditTransferCategory();
}

class _CreditTransferCategory extends State<CreditTransferCategory> {

  @override
  Widget build(BuildContext context) {
    double aspectRatio = .8;
    if (MediaQuery.of(context).size.height < 500) {
      aspectRatio = 1.2;
    }
    List<MainCategory> data = getMainCategories();
    MediaQueryData mediaQuery = MediaQuery.of(context);
    double marginTop = mediaQuery.padding.top;
    return Scaffold(
      backgroundColor: GeneralColor.wGrey,
      body: Column(
        children: [
          Container(
            margin: EdgeInsets.fromLTRB(0, marginTop, 0, 10),
            child: AppBarCustom(
              Translations.of(context)!.transferBalance,
                  () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => MainHome()));
              },
            ),
          ),
          Container(
            margin: const EdgeInsets.fromLTRB(10, 10, 10, 0),
            child: MediaQuery.removePadding(
              context: context,
              removeTop: true,
              child: GridView.builder(
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemCount: data.length,
                itemBuilder: (context, index) => GeneralTile(data[index]),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: aspectRatio,
                  mainAxisSpacing: 20,
                  crossAxisSpacing: 20
                ),
              ),
            ),
          ),

         /* Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [

                  InkWell(
                    child: Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15.0),
                      ),
                      margin: const EdgeInsets.fromLTRB(20, 10, 20, 5),
                      child: Container(
                        padding: const EdgeInsets.all(15),
                        child: Center(
                          child: Text(
                            Translations.of(context)!.transferBalance,
                            style: TextStyle(
                                color: GeneralColor.black,
                                fontWeight: FontWeight.w700,
                                fontSize: FontSizeFile.s_size),
                          ),
                        ),
                      ),
                    ),
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) =>
                                  TransferCredit(
                                    userCode: '',
                                    userName: '',
                                  )));
                    },
                  ),

                  InkWell(
                    child: Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15.0),
                      ),
                      margin: const EdgeInsets.fromLTRB(20, 10, 20, 5),
                      child: Container(
                        padding: const EdgeInsets.all(15),
                        child: Center(
                          child: Text(
                            Translations().airTimeCreditTransfer,
                            style: TextStyle(
                                color: GeneralColor.black,
                                fontWeight: FontWeight.w700,
                                fontSize: FontSizeFile.s_size),
                          ),
                        ),
                      ),
                    ),
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) =>
                                  AirTimeCreditTransfer(
                                    userCode: '',
                                    userName: '',
                                  )));
                    },
                  ),

                  SizedBox(
                    height: 100,
                  )
                ],
              ),
            ),
          ),*/

        ],
      ),
    );
  }

  List<MainCategory> getMainCategories() {
    List<MainCategory> list = [];
    list.add(MainCategory(
        name: 'تحويل رصيد للمندوب',
        img: "assets/images/transfer_credit_to_agent.png"));
    list.add(MainCategory(
        name: 'شحن رصيد ايرتايم',
        img: "assets/images/charge_airtime_credit.png"));

    return list;
  }
}