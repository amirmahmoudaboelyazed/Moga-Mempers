import 'package:flutter/material.dart';
import 'package:mogapayment/Ui/Screens/SellersServices/GoldenPoints/GoldenPoints.dart';
import 'package:mogapayment/Ui/Utils/AppBarCustom.dart';
import 'package:mogapayment/Utils/Colors/GeneralColor.dart';
import 'package:mogapayment/Utils/Language/translation_strings.dart';

import '../../../../Model/Response/SellersResponse/GoldenPionts/GoldenPointsCreditMovementsReportResponse.dart';
import '../../../../Utils/FontSizeFile.dart';
class GoldenPointsReportsDetails extends StatefulWidget {
  List<GoldenPointsReportsData> data;


  GoldenPointsReportsDetails(this.data);

  @override
  _GoldenPointsReportsDetails createState() =>
      _GoldenPointsReportsDetails(data);
}

class _GoldenPointsReportsDetails extends State<GoldenPointsReportsDetails> {
  List<GoldenPointsReportsData> data;

  _GoldenPointsReportsDetails(this.data);

  TextEditingController transactionIdController = TextEditingController();
  List<GoldenPointsReportsData> operationIDList = [];
  List<GoldenPointsReportsData> searchedOperationList = [];

  @override
  void initState() {
    setData();
    super.initState();
  }

  setData() {
    setState(() {
      operationIDList = data;
      searchedOperationList = data;
    });
  }

  searchByTransactionId(String transactionId) {
    setState(() {

      transactionId.isNotEmpty
          ? searchedOperationList = operationIDList.where((item) => "${item.transactionId}".contains(transactionId)
          || "${item.phoneNumber}".contains(transactionId)).toList() : searchedOperationList = operationIDList;

    });
  }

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
              'تقارير نقاطي',
                  () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => GoldenPoints()));
              },
            ),
          ),
         /* Container(
            margin: const EdgeInsets.fromLTRB(10, 4, 10, 4),
            decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.all(Radius.circular(12))),
            child: TextField(
                onChanged: (v) {
                  print(v);
                  Future.delayed(Duration(milliseconds:1500), () {
                    searchByTransactionId(v);
                  });
                },
                controller: transactionIdController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  hintText: Translations.of(context)!.operationID,
                  border: OutlineInputBorder(
                      borderSide: BorderSide(color: GeneralColor.appColor),
                      borderRadius:
                      const BorderRadius.all(Radius.circular(12))),
                ),
                textAlign: TextAlign.start,
                style: const TextStyle(color: Colors.black)),
          ),*/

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
                    itemCount: searchedOperationList.length,
                    itemBuilder: (context, index) => Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                      margin: const EdgeInsets.fromLTRB(0, 10, 0, 5),
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        child: Column(
                          children: [
                            Container(
                              margin: const EdgeInsets.fromLTRB(0, 0, 0, 5),
                              child: Row(
                                children: [
                                  Container(
                                    width: (screenWidth / 2) - 40,
                                    child: Text(
                                      'العرض',
                                      style: TextStyle(
                                          color: GeneralColor.black,
                                          fontSize: FontSizeFile.xs_size,
                                          fontWeight: FontWeight.bold),
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                  Text(
                                    ":",
                                    style: TextStyle(
                                      color: GeneralColor.black,
                                      fontSize: FontSizeFile.xs_size,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                  Container(
                                    width: (screenWidth / 2) - 40,
                                    child: Text(
                                      data[index].pointsOffersName!,
                                      style: TextStyle(
                                        color: GeneralColor.greyText,
                                        fontSize: FontSizeFile.xs_size,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              margin: const EdgeInsets.fromLTRB(0, 0, 0, 5),
                              child: Row(
                                children: [
                                  Container(
                                    width: (screenWidth / 2) - 40,
                                    child: Text(
                                      'نوع العرض',
                                      style: TextStyle(
                                          color: GeneralColor.black,
                                          fontSize: FontSizeFile.xs_size,
                                          fontWeight: FontWeight.bold),
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                  Text(
                                    ":",
                                    style: TextStyle(
                                      color: GeneralColor.black,
                                      fontSize: FontSizeFile.xs_size,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                  Container(
                                    width: (screenWidth / 2) - 40,
                                    child: Text(
                                      data[index].offerType!,
                                      style: TextStyle(
                                        color: GeneralColor.greyText,
                                        fontSize: FontSizeFile.xs_size,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              margin: const EdgeInsets.fromLTRB(0, 0, 0, 5),
                              child: Row(
                                children: [
                                  Container(
                                    width: (screenWidth / 2) - 40,
                                    child: Text(
                                      'نقاط العرض',
                                      style: TextStyle(
                                          color: GeneralColor.black,
                                          fontSize: FontSizeFile.xs_size,
                                          fontWeight: FontWeight.bold),
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                  Text(
                                    ":",
                                    style: TextStyle(
                                      color: GeneralColor.black,
                                      fontSize: FontSizeFile.xs_size,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                  Container(
                                    width: (screenWidth / 2) - 40,
                                    child: Text(
                                      '${data[index].numberOfPoints!}',
                                      style: TextStyle(
                                        color: GeneralColor.greyText,
                                        fontSize: FontSizeFile.xs_size,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            Container(
                              margin: const EdgeInsets.fromLTRB(0, 0, 0, 5),
                              child: Row(
                                children: [
                                  Container(
                                    width: (screenWidth / 2) - 40,
                                    child: Text(
                                      'نوع العملية',
                                      style: TextStyle(
                                          color: GeneralColor.black,
                                          fontSize: FontSizeFile.xs_size,
                                          fontWeight: FontWeight.bold),
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                  Text(
                                    ":",
                                    style: TextStyle(
                                      color: GeneralColor.black,
                                      fontSize: FontSizeFile.xs_size,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                  Container(
                                    width: (screenWidth / 2) - 40,
                                    child: Text(
                                      '${data[index].creditProcessType!}',
                                      style: TextStyle(
                                        color: GeneralColor.greyText,
                                        fontSize: FontSizeFile.xs_size,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            Container(
                              margin: const EdgeInsets.fromLTRB(0, 0, 0, 5),
                              child: Row(
                                children: [
                                  Container(
                                    width: (screenWidth / 2) - 40,
                                    child: Text(
                                      'رصيد النقاط قبل',
                                      style: TextStyle(
                                          color: GeneralColor.black,
                                          fontSize: FontSizeFile.xs_size,
                                          fontWeight: FontWeight.bold),
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                  Text(
                                    ":",
                                    style: TextStyle(
                                      color: GeneralColor.black,
                                      fontSize: FontSizeFile.xs_size,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                  Container(
                                    width: (screenWidth / 2) - 40,
                                    child: Text(
                                      '${data[index].pointsBefore!}',
                                      style: TextStyle(
                                        color: GeneralColor.greyText,
                                        fontSize: FontSizeFile.xs_size,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            Container(
                              margin: const EdgeInsets.fromLTRB(0, 0, 0, 5),
                              child: Row(
                                children: [
                                  Container(
                                    width: (screenWidth / 2) - 40,
                                    child: Text(
                                      'رصيد النقاط بعد',
                                      style: TextStyle(
                                          color: GeneralColor.black,
                                          fontSize: FontSizeFile.xs_size,
                                          fontWeight: FontWeight.bold),
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                  Text(
                                    ":",
                                    style: TextStyle(
                                      color: GeneralColor.black,
                                      fontSize: FontSizeFile.xs_size,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                  Container(
                                    width: (screenWidth / 2) - 40,
                                    child: Text(
                                      '${data[index].pointsAfter!}',
                                      style: TextStyle(
                                        color: GeneralColor.greyText,
                                        fontSize: FontSizeFile.xs_size,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            Container(
                              margin: const EdgeInsets.fromLTRB(0, 0, 0, 5),
                              child: Row(
                                children: [
                                  Container(
                                    width: (screenWidth / 2) - 40,
                                    child: Text(
                                      'حالة العملية',
                                      style: TextStyle(
                                          color: GeneralColor.black,
                                          fontSize: FontSizeFile.xs_size,
                                          fontWeight: FontWeight.bold),
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                  Text(
                                    ":",
                                    style: TextStyle(
                                      color: GeneralColor.black,
                                      fontSize: FontSizeFile.xs_size,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                  Container(
                                    width: (screenWidth / 2) - 40,
                                    child: Text(
                                      '${data[index].transactionStatus!}',
                                      style: TextStyle(
                                        color: GeneralColor.greyText,
                                        fontSize: FontSizeFile.xs_size,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                ],
                              ),
                            ),


                          ],
                        ),
                      ),
                    ),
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
