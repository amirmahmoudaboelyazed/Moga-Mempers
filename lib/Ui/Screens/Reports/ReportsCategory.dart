import 'package:flutter/material.dart';
import 'package:skycash/Model/General/MainCategory.dart';
import 'package:skycash/Ui/Screens/Home/Home.dart';
import 'package:skycash/Ui/Screens/Reports/BillsReports/BillsReports.dart';
import 'package:skycash/Ui/Screens/Reports/CreditMovementsReport/CreditMovementsReport.dart';
import 'package:skycash/Ui/Screens/Reports/ViewReceipts.dart';
import 'package:skycash/Ui/Screens/Reports/DailyCredit/DailyCredits.dart';
import 'package:skycash/Ui/Screens/Reports/ReturnedReports/ReturnedReports.dart';
import 'package:skycash/Ui/Screens/Reports/Search/Search.dart';
import 'package:skycash/Ui/Screens/Reports/CollectedCommission.dart';
import 'package:skycash/Ui/Screens/Reports/PendingBills.dart';
import 'package:skycash/Ui/Screens/Reports/Tickets/Tickets.dart';
import 'package:skycash/Ui/Utils/AppBarCustom.dart';
import 'package:skycash/Ui/Widgets/Home/MainCategoryTile.dart';
import 'package:skycash/Utils/Colors/GeneralColor.dart';
import 'package:skycash/Utils/FontSizeFile.dart';
import 'package:skycash/Utils/Language/translation_strings.dart';

class ReportsCategory extends StatefulWidget {
  @override
  _ReportsCategory createState() => _ReportsCategory();
}

class _ReportsCategory extends State<ReportsCategory> {
  @override
  Widget build(BuildContext context) {
    MediaQueryData mediaQuery = MediaQuery.of(context);
    double marginTop = mediaQuery.padding.top;
    double aspectRatio = 1.3;
    if (MediaQuery.of(context).size.height < 500) {
      aspectRatio = 1.0;
    }
    List<MainCategory> data = getReports();
    return Scaffold(
      backgroundColor: GeneralColor.white,
      body: Column(
        children: [
          Container(
            margin: EdgeInsets.fromLTRB(0, marginTop, 0, 10),
            child: AppBarCustom(
              Translations.of(context)!.reports,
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

  List<MainCategory> getReports() {
    List<MainCategory> list = [];
    list.add(MainCategory(
        name: Translations.of(context)!.transactionsReports,
        img: "assets/images/invoice.png"));
    list.add(MainCategory(
        name: Translations.of(context)!.billsReports,
        img: "assets/images/report.png"));
    list.add(MainCategory(
        name: Translations.of(context)!.pendingBills,
        img: "assets/images/deadline.png"));
    list.add(MainCategory(
        name: Translations.of(context)!.dailyCredit,
        img: "assets/images/calendar2.png"));
    list.add(MainCategory(
        name: Translations.of(context)!.detailedReport,
        img: "assets/images/detailed.png"));

    return list;
  }
}
