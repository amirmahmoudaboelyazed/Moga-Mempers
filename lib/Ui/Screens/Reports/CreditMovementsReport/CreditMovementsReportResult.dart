import 'package:flutter/material.dart';
import 'package:skycash/Model/Response/ReportsResponse/CreditMovementsReportResponse.dart';
import 'package:skycash/Ui/Screens/Reports/CreditMovementsReport/CreditMovementsReport.dart';
import 'package:skycash/Ui/Widgets/Reports/CreditMovementsReportsTile.dart';
import 'package:skycash/Ui/Utils/AppBarCustom.dart';
import 'package:skycash/Utils/Colors/GeneralColor.dart';
import 'package:skycash/Utils/Language/translation_strings.dart';

class CreditMovementsReportResult extends StatefulWidget {
  List<Data> data;
  String userCode;

  CreditMovementsReportResult(this.data,this.userCode);

  @override
  _CreditMovementsReportResult createState() =>
      _CreditMovementsReportResult(data);
}

class _CreditMovementsReportResult extends State<CreditMovementsReportResult> {
  List<Data> data;

  _CreditMovementsReportResult(this.data);


  @override
  Widget build(BuildContext context) {
    MediaQueryData mediaQuery = MediaQuery.of(context);
    double marginTop = mediaQuery.padding.top;
    double screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: GeneralColor.white,
      body: Column(
        children: [
          Container(
            margin: EdgeInsets.fromLTRB(0, marginTop, 0, 10),
            child: AppBarCustom(
              Translations.of(context)!.transactionsReports,
                  () {
                Navigator.pop(context);
              },
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              physics: const ClampingScrollPhysics(),
              child: Container(
                margin: const EdgeInsets.fromLTRB(15, 0, 15, 0),
                child: MediaQuery.removePadding(
                  context: context,
                  removeTop: true,
                  child: ListView.builder(
                    reverse: true,
                    physics: const NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemCount: data.length,
                    itemBuilder: (context, index) =>
                        CreditMovementsReportsTile(data[index],widget.userCode),
                  ),
                ),
              ),
            ),
          ),
          // Expanded(child: child),
        ],
      ),
    );
  }
}
