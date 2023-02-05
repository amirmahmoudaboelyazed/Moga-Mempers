import 'package:flutter/material.dart';
import 'package:skycash/Model/General/MainCategory.dart';
import 'package:skycash/Ui/Screens/Home/Home.dart';
import 'package:skycash/Ui/Screens/Reports/BillsReports/BillsReports.dart';
import 'package:skycash/Ui/Screens/Reports/CreditMovementsReport/CreditMovementsReport.dart';
import 'package:skycash/Ui/Screens/Reports/PendingBills.dart';
import 'package:skycash/Ui/Screens/SellersServices/AddTicket.dart';
import 'package:skycash/Ui/Screens/SellersServices/AgentsCredits.dart';
import 'package:skycash/Ui/Screens/SellersServices/CreditTransfer.dart';
import 'package:skycash/Ui/Screens/SellersServices/CreateNewAgentUnderAgent.dart';
import 'package:skycash/Ui/Screens/SellersServices/UploadReceipt.dart';
import 'package:skycash/Ui/Utils/AppBarCustom.dart';
import 'package:skycash/Ui/Widgets/Home/MainCategoryTile.dart';
import 'package:skycash/Utils/Colors/GeneralColor.dart';
import 'package:skycash/Utils/FontSizeFile.dart';
import 'package:skycash/Utils/Language/translation_strings.dart';

class SellersServicesCategory extends StatefulWidget {
  @override
  _SellersServicesCategory createState() => _SellersServicesCategory();
}

class _SellersServicesCategory extends State<SellersServicesCategory> {
  @override
  Widget build(BuildContext context) {
    MediaQueryData mediaQuery = MediaQuery.of(context);
    double marginTop = mediaQuery.padding.top;
    double aspectRatio = 1.3;
    if (MediaQuery.of(context).size.height < 500) {
      aspectRatio = 1.0;
    }
    List<MainCategory> data = getServices();
    return Scaffold(
      backgroundColor: GeneralColor.white,
      body: Column(
        children: [
          Container(
            margin: EdgeInsets.fromLTRB(0, marginTop, 0, 10),
            child: AppBarCustom(
              Translations.of(context)!.sellersServices,
              () {
                Navigator.push(
                    context, MaterialPageRoute(builder: (context) => Home()));
              },
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Container(
                    margin: const EdgeInsets.fromLTRB(10, 0, 10, 0),
                    child: MediaQuery.removePadding(
                      context: context,
                      removeTop: true,
                      child: GridView.builder(
                        physics: const NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        itemCount: data.length,
                        itemBuilder: (context, index) =>
                            MainCategoryTile(data[index]),
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2, childAspectRatio: aspectRatio),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  List<MainCategory> getServices() {
    List<MainCategory> list = [];
    list.add(MainCategory(
        name: Translations.of(context)!.createNewAcc,
        img: "assets/images/adduser.png"));
    list.add(MainCategory(
        name: Translations.of(context)!.changeLang,
        img: "assets/images/change.png"));
    list.add(MainCategory(
        name: Translations.of(context)!.printerSettings,
        img: "assets/images/printer2.png"));
    list.add(MainCategory(
        name: Translations.of(context)!.changePass,
        img: "assets/images/key.png"));
    list.add(MainCategory(
        name: Translations.of(context)!.updateApp,
        img: "assets/images/update.png"));


    return list;
  }
}
