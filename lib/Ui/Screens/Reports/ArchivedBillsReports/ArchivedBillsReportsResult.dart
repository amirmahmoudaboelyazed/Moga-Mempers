import 'package:flutter/material.dart';
import 'package:mogapayment/Model/Response/ReportsResponse/BillsReportsResponse.dart';
import 'package:mogapayment/Ui/Screens/Reports/BillsReports/BillsReports.dart';
import 'package:mogapayment/Ui/Widgets/Reports/BillsReportsTile.dart';
import 'package:mogapayment/Ui/Utils/AppBarCustom.dart';
import 'package:mogapayment/Utils/Colors/GeneralColor.dart';
import 'package:mogapayment/Utils/Language/translation_strings.dart';

class ArchivedBillsReportsResult extends StatefulWidget {
  List<Data> data;

  ArchivedBillsReportsResult(this.data);

  @override
  _ArchivedBillsReportsResult createState() => _ArchivedBillsReportsResult(data);
}

class _ArchivedBillsReportsResult extends State<ArchivedBillsReportsResult> {
  List<Data> data;

  _ArchivedBillsReportsResult(this.data);

  @override
  Widget build(BuildContext context) {
    MediaQueryData mediaQuery = MediaQuery.of(context);
    double marginTop = mediaQuery.padding.top;
    double screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: GeneralColor.wGrey,
      body: Column(
        children: [
          Container(
            margin: EdgeInsets.fromLTRB(0, marginTop, 0, 10),
            child: AppBarCustom(
              Translations.of(context)!.billsReportsArchived,
              () {
                Navigator.pop(context);
              },
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              physics: const ClampingScrollPhysics(),
              child: Container(
                margin: const EdgeInsets.fromLTRB(20, 0, 20, 0),
                child: MediaQuery.removePadding(
                  context: context,
                  removeTop: true,
                  child: ListView.builder(
                    physics: const NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemCount: data.length,
                    itemBuilder: (context, index) =>
                        BillsReportsTile(data[index]),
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
