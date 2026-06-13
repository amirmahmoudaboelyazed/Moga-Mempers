import 'package:flutter/material.dart';
import 'package:mogapayment/Ui/Utils/AppBarCustom.dart';
import 'package:mogapayment/Utils/Colors/GeneralColor.dart';
import 'package:mogapayment/Utils/Common.dart';
import 'package:mogapayment/Utils/Language/translation_strings.dart';

import '../../../Model/General/MainCategory.dart';
import '../../Widgets/SellersServices/GeneralTile.dart';

class ReportsCategory extends StatefulWidget {
  @override
  _ReportsCategory createState() => _ReportsCategory();
}



class _ReportsCategory extends State<ReportsCategory> {
  @override
  Widget build(BuildContext context) {
    double aspectRatio = .9;
    int itemsCount = 3;
    if (MediaQuery.of(context).size.height < 500) {
      aspectRatio = 1.2;
      itemsCount = 2;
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
              'تقاريري',
              () {
                Navigator.pop(context);
                // Navigator.push(
                //     context,
                //     MaterialPageRoute(
                //         builder: (context) => MainHome(false,"")));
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
                  crossAxisCount: itemsCount,
                  childAspectRatio: aspectRatio,
                  mainAxisSpacing: 5,
                  crossAxisSpacing: 5,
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
                            Translations.of(context)!.transactionsReports,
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
                              builder: (context) => CreditMovementsReport(
                                    userCode: '',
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
                            Translations.of(context)!
                                .transactionsReportsArchived,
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
                                  ArchivedCreditMovementsReport(
                                    userCode: '',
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
                            Translations.of(context)!.billsReports,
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
                              builder: (context) => BillsReports()));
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
                            Translations.of(context)!.billsReportsArchived,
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
                              builder: (context) => ArchicedBillsReports()));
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
                            Translations.of(context)!.pendingBills,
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
                              builder: (context) => PendingBills()));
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
                            Translations.of(context)!.printByBillNumber,
                            style: TextStyle(
                                color: GeneralColor.black,
                                fontWeight: FontWeight.w700,
                                fontSize: FontSizeFile.s_size),
                          ),
                        ),
                      ),
                    ),
                    onTap: () {
                      Navigator.push(context,
                          MaterialPageRoute(builder: (context) => BillsByID()));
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
                            Translations.of(context)!.RequestedCredit,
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
                                  ResellerRequestedCreditReport()));
                    },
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
                            Translations.of(context)!.showTickets,
                            style: TextStyle(
                                color: GeneralColor.black,
                                fontWeight: FontWeight.w700,
                                fontSize: FontSizeFile.s_size),
                          ),
                        ),
                      ),
                    ),
                    onTap: () {
                      Navigator.push(context,
                          MaterialPageRoute(builder: (context) => Tickets()));
                    },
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
                            Translations.of(context)!.dailyCredit,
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
                              builder: (context) => DailyCredit()));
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
                            Translations.of(context)!.detailedReport,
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
                              builder: (context) => DetailedReport()));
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
        name: Translations.of(context)!.printByBillNumber,
        img: "assets/images/search_by_number.png"));
    list.add(MainCategory(
        name: Translations.of(context)!.transactionsReports,
        img: "assets/images/212-removebg-preview.png"));

    Common.IsGomlaCashMerchant!?null :  list.add(MainCategory(
        name: "طباعه برقم العمليه",
        img: "assets/images/printById.png"));

    Common.IsGomlaCashMerchant!?null :   list.add(MainCategory(
        name: "اعادة طباعة كروت",
        img: "assets/images/rePrint.png"));
    // list.add(MainCategory(
    //     name: Translations.of(context)!.billsReports,
    //     img: "assets/images/bills_report.png"));
    // list.add(MainCategory(
    //     name: Translations.of(context)!.pendingBills,
    //     img: "assets/images/pending_transactions_report.png"));
    Common.IsGomlaCashMerchant!?null :  list.add(MainCategory(
        name: Translations.of(context)!.RequestedCredit,
        img: "assets/images/credit_report.png"));
    list.add(MainCategory(
        name: Translations.of(context)!.dailyCredit,
        img: "assets/images/daily_credit_report.png"));
  Common.IsGomlaCashMerchant!?null : list.add(MainCategory(
        name: Translations.of(context)!.detailedReport,
        img: "assets/images/detailed_credit_report.png"));
    // list.add(MainCategory(
    //     name: Translations.of(context)!.transactionsReportsArchived,
    //     img: "assets/images/archived_transactions_report.png"));
    // list.add(MainCategory(
    //     name: Translations.of(context)!.billsReportsArchived,
    //     img: "assets/images/archived_bills_report.png"));

    return list;
  }
}
