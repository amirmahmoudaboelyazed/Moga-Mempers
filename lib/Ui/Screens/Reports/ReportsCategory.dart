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
      backgroundColor: GeneralColor.wGrey,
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
                    margin:const EdgeInsets.fromLTRB(10, 0, 10, 0),
                    child: MediaQuery.removePadding(
                      context: context,
                      removeTop: true,
                      child: GridView.builder(
                        physics: const NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        itemCount: data.length,
                        itemBuilder: (context, index) => MainCategoryTile(data[index]),
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            childAspectRatio: aspectRatio),
                      ),
                    ),
                  ),

                  // InkWell(
                  //   child: Card(
                  //     shape: RoundedRectangleBorder(
                  //       borderRadius: BorderRadius.circular(15.0),
                  //     ),
                  //     margin: const EdgeInsets.fromLTRB(20, 10, 20, 5),
                  //     child: Container(
                  //       padding: const EdgeInsets.all(15),
                  //       child: Center(
                  //         child: Text(
                  //           Translations.of(context)!.transactionsReports,
                  //           style: TextStyle(
                  //               color: GeneralColor.black,
                  //               fontWeight: FontWeight.w700,
                  //               fontSize: FontSizeFile.s_size),
                  //         ),
                  //       ),
                  //     ),
                  //   ),
                  //   onTap: () {
                  //     Navigator.push(
                  //         context,
                  //         MaterialPageRoute(
                  //             builder: (context) => CreditMovementsReport()));
                  //   },
                  // ),
                  // InkWell(
                  //   child: Card(
                  //     shape: RoundedRectangleBorder(
                  //       borderRadius: BorderRadius.circular(15.0),
                  //     ),
                  //     margin: const EdgeInsets.fromLTRB(20, 10, 20, 5),
                  //     child: Container(
                  //       padding: const EdgeInsets.all(15),
                  //       child: Center(
                  //         child: Text(
                  //           Translations.of(context)!.billsReports,
                  //           style: TextStyle(
                  //               color: GeneralColor.black,
                  //               fontWeight: FontWeight.w700,
                  //               fontSize: FontSizeFile.s_size),
                  //         ),
                  //       ),
                  //     ),
                  //   ),
                  //   onTap: () {
                  //     Navigator.push(
                  //         context,
                  //         MaterialPageRoute(
                  //             builder: (context) => BillsReports()));
                  //   },
                  // ),
                  // InkWell(
                  //   child: Card(
                  //     shape: RoundedRectangleBorder(
                  //       borderRadius: BorderRadius.circular(15.0),
                  //     ),
                  //     margin: const EdgeInsets.fromLTRB(20, 10, 20, 5),
                  //     child: Container(
                  //       padding: const EdgeInsets.all(15),
                  //       child: Center(
                  //         child: Text(
                  //           Translations.of(context)!.pendingBills,
                  //           style: TextStyle(
                  //               color: GeneralColor.black,
                  //               fontWeight: FontWeight.w700,
                  //               fontSize: FontSizeFile.s_size),
                  //         ),
                  //       ),
                  //     ),
                  //   ),
                  //   onTap: () {
                  //     Navigator.push(
                  //         context,
                  //         MaterialPageRoute(
                  //             builder: (context) => PendingBills()));
                  //   },
                  // ),
                  // InkWell(
                  //   child: Card(
                  //     shape: RoundedRectangleBorder(
                  //       borderRadius: BorderRadius.circular(15.0),
                  //     ),
                  //     margin: const EdgeInsets.fromLTRB(20, 10, 20, 5),
                  //     child: Container(
                  //       padding: const EdgeInsets.all(15),
                  //       child: Center(
                  //         child: Text(
                  //           Translations.of(context)!.collectedCommission,
                  //           style: TextStyle(
                  //               color: GeneralColor.black,
                  //               fontWeight: FontWeight.w700,
                  //               fontSize: FontSizeFile.s_size),
                  //         ),
                  //       ),
                  //     ),
                  //   ),
                  //   onTap: () {
                  //     Navigator.push(
                  //         context,
                  //         MaterialPageRoute(
                  //             builder: (context) => CollectedCommission()));
                  //   },
                  // ),
                  // InkWell(
                  //   child: Card(
                  //     shape: RoundedRectangleBorder(
                  //       borderRadius: BorderRadius.circular(15.0),
                  //     ),
                  //     margin: const EdgeInsets.fromLTRB(20, 10, 20, 5),
                  //     child: Container(
                  //       padding: const EdgeInsets.all(15),
                  //       child: Center(
                  //         child: Text(
                  //           Translations.of(context)!.showReceipts,
                  //           style: TextStyle(
                  //               color: GeneralColor.black,
                  //               fontWeight: FontWeight.w700,
                  //               fontSize: FontSizeFile.s_size),
                  //         ),
                  //       ),
                  //     ),
                  //   ),
                  //   onTap: () {
                  //     Navigator.push(
                  //         context,
                  //         MaterialPageRoute(
                  //             builder: (context) => ViewReceipts()));
                  //   },
                  // ),
                  // InkWell(
                  //   child: Card(
                  //     shape: RoundedRectangleBorder(
                  //       borderRadius: BorderRadius.circular(15.0),
                  //     ),
                  //     margin: const EdgeInsets.fromLTRB(20, 10, 20, 5),
                  //     child: Container(
                  //       padding: const EdgeInsets.all(15),
                  //       child: Center(
                  //         child: Text(
                  //           Translations.of(context)!.search,
                  //           style: TextStyle(
                  //               color: GeneralColor.black,
                  //               fontWeight: FontWeight.w700,
                  //               fontSize: FontSizeFile.s_size),
                  //         ),
                  //       ),
                  //     ),
                  //   ),
                  //   onTap: () {
                  //     Navigator.push(
                  //         context,
                  //         MaterialPageRoute(
                  //             builder: (context) => Search()));
                  //   },
                  // ),
                  // InkWell(
                  //   child: Card(
                  //     shape: RoundedRectangleBorder(
                  //       borderRadius: BorderRadius.circular(15.0),
                  //     ),
                  //     margin: const EdgeInsets.fromLTRB(20, 10, 20, 5),
                  //     child: Container(
                  //       padding: const EdgeInsets.all(15),
                  //       child: Center(
                  //         child: Text(
                  //           Translations.of(context)!.showTickets,
                  //           style: TextStyle(
                  //               color: GeneralColor.black,
                  //               fontWeight: FontWeight.w700,
                  //               fontSize: FontSizeFile.s_size),
                  //         ),
                  //       ),
                  //     ),
                  //   ),
                  //   onTap: () {
                  //     Navigator.push(
                  //         context,
                  //         MaterialPageRoute(
                  //             builder: (context) => Tickets()));
                  //   },
                  // ),
                  // InkWell(
                  //   child: Card(
                  //     shape: RoundedRectangleBorder(
                  //       borderRadius: BorderRadius.circular(15.0),
                  //     ),
                  //     margin: const EdgeInsets.fromLTRB(20, 10, 20, 5),
                  //     child: Container(
                  //       padding: const EdgeInsets.all(15),
                  //       child: Center(
                  //         child: Text(
                  //           Translations.of(context)!.returnedReports,
                  //           style: TextStyle(
                  //               color: GeneralColor.black,
                  //               fontWeight: FontWeight.w700,
                  //               fontSize: FontSizeFile.s_size),
                  //         ),
                  //       ),
                  //     ),
                  //   ),
                  //   onTap: () {
                  //     Navigator.push(
                  //         context,
                  //         MaterialPageRoute(
                  //             builder: (context) => ReturnedReports()));
                  //   },
                  // ),
                  // InkWell(
                  //   child: Card(
                  //     shape: RoundedRectangleBorder(
                  //       borderRadius: BorderRadius.circular(15.0),
                  //     ),
                  //     margin: const EdgeInsets.fromLTRB(20, 10, 20, 5),
                  //     child: Container(
                  //       padding: const EdgeInsets.all(15),
                  //       child: Center(
                  //         child: Text(
                  //           Translations.of(context)!.dailyCredit,
                  //           style: TextStyle(
                  //               color: GeneralColor.black,
                  //               fontWeight: FontWeight.w700,
                  //               fontSize: FontSizeFile.s_size),
                  //         ),
                  //       ),
                  //     ),
                  //   ),
                  //   onTap: () {
                  //     Navigator.push(
                  //         context,
                  //         MaterialPageRoute(
                  //             builder: (context) => DailyCredit()));
                  //   },
                  // ),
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

    return list;
  }

}
