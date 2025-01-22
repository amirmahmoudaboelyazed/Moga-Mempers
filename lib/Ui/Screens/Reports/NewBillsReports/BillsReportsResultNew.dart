import 'package:flutter/material.dart';
import 'package:mogapayment/Model/Body/ReportsBody/NewReports/BillsReportsNewBody.dart';
import 'package:mogapayment/Model/Response/ReportsResponse/NewReports/BillsReportsNewResponse.dart';
import 'package:mogapayment/Ui/Utils/AppBarCustom.dart';
import 'package:mogapayment/Ui/Widgets/Reports/BillsReportsTileNew.dart';
import 'package:mogapayment/Utils/Colors/GeneralColor.dart';
import 'package:mogapayment/Utils/Language/translation_strings.dart';

class BillsReportsResultNew extends StatefulWidget {
  List<BillData> data;

  BillsReportsResultNew(this.data);

  @override
  _BillsReportsResultNew createState() => _BillsReportsResultNew(data);
}

class _BillsReportsResultNew extends State<BillsReportsResultNew> {
  List<BillData> data;

  _BillsReportsResultNew(this.data);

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
              Translations.of(context)!.billsReports,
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
                    itemBuilder: (context, index) => index == data.length - 1
                        ? _getReports()
                        : BillsReportsTileNew(data[index]),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  _getReports() {
    // BillsReportsNewBody body = BillsReportsNewBody(
    //     searchValue: ":",
    //     billSearchMethod: 0,
    //     billTransactionStatus: 2,
    //     dateFrom: fromDate,
    //     dateTo: toDate,
    //     skip: 0,
    //     pageSize: 10);
    // Progress.show(context);
    // BlocProvider.of<ReportsCubit>(context).getBillsReportsNew(context, body);
  }
}
