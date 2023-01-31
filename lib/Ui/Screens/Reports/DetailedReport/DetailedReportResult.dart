import 'package:flutter/material.dart';

import '../../../../Model/Response/ReportsResponse/DetailedReportResponse.dart';
import '../../../../Ui/Widgets/Reports/DetailedReportTile.dart';
import '../../../../Utils/Colors/GeneralColor.dart';
import '../../../../Utils/Language/translation_strings.dart';
import '../../../Utils/AppBarCustom.dart';
import 'DetailedReport.dart';

class DetailedReportResult extends StatefulWidget {
  List<Data> data;

  DetailedReportResult(this.data);

  @override
  _DetailedReportResult createState() => _DetailedReportResult(data);
}

class _DetailedReportResult extends State<DetailedReportResult> {
  List<Data> data;

  _DetailedReportResult(this.data);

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
              Translations.of(context)!.detailedReport,
                  () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (context) => DetailedReport()));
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
                        DetailsReportTile(data[index]),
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
