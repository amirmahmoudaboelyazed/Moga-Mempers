import 'package:flutter/material.dart';
import 'package:mogapayment/Model/General/DetailsPayModel.dart';
import 'package:mogapayment/Model/Response/ReportsResponse/BillsReportsResponse.dart';
import 'package:mogapayment/Model/Response/ReportsResponse/NewReports/BillsReportsNewResponse.dart';
import 'package:mogapayment/Ui/Screens/Reports/BillsReports/BillsReports.dart';
import 'package:mogapayment/Ui/Utils/AppBarCustom.dart';
import 'package:mogapayment/Ui/Widgets/Services/DetailsPayTile.dart';
import 'package:mogapayment/Utils/Colors/GeneralColor.dart';
import 'package:mogapayment/Utils/Language/translation_strings.dart';

class BillsReportsDetailsNew extends StatefulWidget {
  BillData data;

  BillsReportsDetailsNew(this.data);

  @override
  _BillsReportsDetailsNew createState() => _BillsReportsDetailsNew(data);
}

class _BillsReportsDetailsNew extends State<BillsReportsDetailsNew> {
  BillData data;

  _BillsReportsDetailsNew(this.data);

  @override
  Widget build(BuildContext context) {
    List<DetailsPayModel> list = getListDetailsPay();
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
              child: Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15.0),
                ),
                margin: const EdgeInsets.fromLTRB(15, 15, 15, 15),
                child: Container(
                  padding: const EdgeInsets.fromLTRB(15, 15, 15, 15),
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      MediaQuery.removePadding(
                        context: context,
                        removeTop: true,
                        child: ListView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: list.length,
                          itemBuilder: (context, index) =>
                              DetailsPayTile(list[index]),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
  List<DetailsPayModel> getListDetailsPay() {
    List<DetailsPayModel> list = [];

    double total = data.amount! + data.serviceCost!;
    DetailsPayModel detailsPayModel = DetailsPayModel(
        key: Translations.of(context)!.serviceName, value: data.serviceName.toString());
    list.add(detailsPayModel);



     detailsPayModel = DetailsPayModel(
        key: Translations.of(context)!.amount, value: data.amount.toString());
    list.add(detailsPayModel);
    detailsPayModel = DetailsPayModel(
        key: Translations.of(context)!.serviceCost,
        value: data.serviceCost.toString());
    list.add(detailsPayModel);
    detailsPayModel = DetailsPayModel(
        key: Translations.of(context)!.commission,
        value: data.commission.toString());
    list.add(detailsPayModel);
    detailsPayModel = DetailsPayModel(
        key: Translations.of(context)!.totalAmount, value: total.toString());
    list.add(detailsPayModel);   detailsPayModel = DetailsPayModel(
        key: Translations.of(context)!.status, value: data.transactionStatus.toString());
    list.add(detailsPayModel);

    if (data.printServiceDetailes!.isNotEmpty) {
      for (int i = 0; i < data.printServiceDetailes!.length; i++) {
        detailsPayModel = DetailsPayModel(
            key: data.printServiceDetailes!.elementAt(i).key,
            value: data.printServiceDetailes!.elementAt(i).value);
        list.add(detailsPayModel);
      }
    }
    return list;
  }

}
