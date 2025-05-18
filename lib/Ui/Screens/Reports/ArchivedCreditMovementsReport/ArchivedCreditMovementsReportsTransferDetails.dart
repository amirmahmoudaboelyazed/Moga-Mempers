import 'package:flutter/material.dart';

import '../../../../Model/General/DetailsPayModel.dart';
import '../../../../Utils/Colors/GeneralColor.dart';
import '../../../../Utils/FontSizeFile.dart';
import '../../../../Utils/Language/translation_strings.dart';
import '../../../Utils/AppBarCustom.dart';
import '../../../../Model/Response/ReportsResponse/CreditMovementsReportResponse.dart';
import '../../../Widgets/Services/DetailsPayTile.dart';
import '../../SellersServices/Tickets/AddTicket.dart';


class ArchivedCreditMovementsReportsTransferDetails extends StatefulWidget {
  CreditMovementData data;

  ArchivedCreditMovementsReportsTransferDetails(this.data);

  @override
  _ArchivedCreditMovementsReportsTransferDetails createState() =>
      _ArchivedCreditMovementsReportsTransferDetails(data);
}

class _ArchivedCreditMovementsReportsTransferDetails
    extends State<ArchivedCreditMovementsReportsTransferDetails> {
  CreditMovementData data;

  _ArchivedCreditMovementsReportsTransferDetails(this.data);




  @override
  Widget build(BuildContext context) {
    MediaQueryData mediaQuery = MediaQuery.of(context);
    double marginTop = mediaQuery.padding.top;
    return Scaffold(
      backgroundColor: GeneralColor.wGrey,
      body: Column(
        children: [
          Container(
            margin: EdgeInsets.fromLTRB(0, marginTop, 0, 10),
            child: AppBarCustom(
              Translations.of(context)!.transactionsReportsArchived,
                  () {
                Navigator.pop(context);
                // Navigator.push(context,
                //     MaterialPageRoute(builder: (context) => BillsReports()));
              },
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              physics: const ClampingScrollPhysics(),
              child: Column(
                children: [
                  Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                    margin: const EdgeInsets.fromLTRB(15, 15, 15, 15),
                    child: showDetails(),
                  ),
                  InkWell(
                    child: Container(
                      height: 45,
                      width: mediaQuery.size.width - 60,
                      decoration: BoxDecoration(
                        color: GeneralColor.appColor,
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                      child: Material(
                        color: Colors.transparent,
                        child: InkWell(
                          onTap: () {
                            Navigator.push(context,
                                MaterialPageRoute(builder: (context) => AddTicket()));
                          },
                          child: Center(
                            child: Text(Translations.of(context)!.addComplaint,
                                style: TextStyle(
                                  color: GeneralColor.white,
                                  fontSize: FontSizeFile.xs_size,
                                  fontWeight: FontWeight.w700,
                                )),
                          ),
                        ),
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



  Widget showDetails() {
    List<DetailsPayModel> list = getListDetailsPay(false);

    return Container(
      padding: const EdgeInsets.fromLTRB(15, 15, 15, 15),
      child: MediaQuery.removePadding(
        context: context,
        removeTop: true,
        child: ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: list.length,
          itemBuilder: (context, index) => DetailsPayTile(list[index]),
        ),
      ),
    );
  }

  List<DetailsPayModel> getListDetailsPay(bool isPrint) {
    List<DetailsPayModel> list = [];

    if (data.printServiceDetailes != null &&
        data.printServiceDetailes!.isNotEmpty) {
      for (int i = 0; i < data.printServiceDetailes!.length; i++) {
        if (!data.printServiceDetailes!.elementAt(i).isSeperator!) {
          DetailsPayModel detailsPayModel = DetailsPayModel(
              key: data.printServiceDetailes!.elementAt(i).key,
              value: data.printServiceDetailes!.elementAt(i).value,
              isSeperator: data.printServiceDetailes!.elementAt(i).isSeperator);
          list.add(detailsPayModel);
        }
      }
    }

    double total = data.amount! + data.serviceCost!;

    DetailsPayModel detailsPayModel =
    DetailsPayModel(key: "", value: "", isSeperator: true);
    list.add(detailsPayModel);
    if (isPrint) {
      detailsPayModel = DetailsPayModel(
          key: Translations.of(context)!.operNumber,
          value: data.transactionId.toString(),
          isSeperator: false);
      list.add(detailsPayModel);
      
      detailsPayModel = DetailsPayModel(
          key: Translations.of(context)!.successProcess,
          value: "",
          isSeperator: false);

      list.add(detailsPayModel);
    }

    detailsPayModel = DetailsPayModel(
        key: Translations.of(context)!.amount,
        value: data.amount.toString(),
        isSeperator: false);
    list.add(detailsPayModel);

    detailsPayModel = DetailsPayModel(
        key: Translations.of(context)!.serviceCost,
        value: data.serviceCost.toString(),
        isSeperator: false);
    list.add(detailsPayModel);
    // detailsPayModel = DetailsPayModel(
    //     key: Translations.of(context)!.commission,
    //     value: data.commission.toString(),
    //     isSeperator: false);
    // list.add(detailsPayModel);
    detailsPayModel = DetailsPayModel(
        key: Translations.of(context)!.totalAmount,
        value: total.toString(),
        isSeperator: false);
    list.add(detailsPayModel);

    if (!isPrint) {
      detailsPayModel = DetailsPayModel(
          key: Translations.of(context)!.status,
          value: data.transactionStatus.toString(),
          isSeperator: false);
      list.add(detailsPayModel);

      detailsPayModel = DetailsPayModel(
          key: Translations.of(context)!.operNumber,
          value: data.transactionId.toString(),
          isSeperator: false);
      list.add(detailsPayModel);
    }

    return list;
  }

}
