import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mogapayment/Cubit/ReportsCubit/ReportsCubit.dart';
import 'package:mogapayment/Model/Body/ReportsBody/CreditMovementsReportBody.dart';
import 'package:mogapayment/Model/Response/ReportsResponse/ResellerRequestedCreditReportResponse.dart';
import 'package:mogapayment/Ui/Utils/AppBarCustom.dart';
import 'package:mogapayment/Utils/Colors/GeneralColor.dart';
import 'package:mogapayment/Utils/Language/translation_strings.dart';

import '../../../../../../Utils/FontSizeFile.dart';
import '../../../Utils/Progress.dart';
import '../../../Utils/RoundedButton.dart';

class ResellerRequestedCreditReportResults extends StatefulWidget {
  List<Datum> data;
  CreditMovementsReportBody body;

  ResellerRequestedCreditReportResults(this.data, this.body);

  @override
  _ResellerRequestedCreditReportResults createState() =>
      _ResellerRequestedCreditReportResults(data);
}

class _ResellerRequestedCreditReportResults
    extends State<ResellerRequestedCreditReportResults> {
  List<Datum> data;

  _ResellerRequestedCreditReportResults(this.data);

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
              Translations.of(context)!.RequestedCredit,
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
                                  SizedBox(
                                    width: (screenWidth / 2) - 40,
                                    child: Text(
                                      Translations.of(context)!.merchantCode,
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
                                  SizedBox(
                                    width: (screenWidth / 2) - 40,
                                    child: Text(
                                      "${data[index].userCode}",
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
                                  SizedBox(
                                    width: (screenWidth / 2) - 40,
                                    child: Text(
                                      Translations.of(context)!.merchantName,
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
                                  SizedBox(
                                    width: (screenWidth / 2) - 40,
                                    child: Text(
                                      data[index].fullName,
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
                                  SizedBox(
                                    width: (screenWidth / 2) - 40,
                                    child: Text(
                                      Translations.of(context)!.requestedCredit,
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
                                  SizedBox(
                                    width: (screenWidth / 2) - 40,
                                    child: Text(
                                      data[index].requestedCredit.toString(),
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
                                  SizedBox(
                                    width: (screenWidth / 2) - 40,
                                    child: Text(
                                      Translations.of(context)!.transferCreditToReseller,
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
                                  SizedBox(
                                    width: (screenWidth / 2) - 40,
                                    child: Text(
                                      data[index]
                                          .transferCreditToReseller
                                          .toString(),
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
                              margin: const EdgeInsets.fromLTRB(0, 0, 0, 10),
                              child: Row(
                                children: [
                                  SizedBox(
                                    width: (screenWidth / 2) - 40,
                                    child: Text(
                                      Translations.of(context)!.collectCreditFromReseller,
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
                                  SizedBox(
                                    width: (screenWidth / 2) - 40,
                                    child: Text(
                                      data[index]
                                          .colectCreditFromReseller
                                          .toString(),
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
                            SizedBox(
                              width: screenWidth,
                              child: RoundedButton(
                                Translations.of(context)!.details,
                                () {
                                  _getDetails(data[index].userCode.toString());
                                },
                                GeneralColor.appColor,
                                GeneralColor.white,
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

  _getDetails(userCode) {
    Progress.show(context);
    CreditMovementsReportBody body = CreditMovementsReportBody(
        dateFrom: widget.body.dateFrom,
        dateTo: widget.body.dateTo,
        userCode: userCode,
        creditType: widget.body.creditType);
    BlocProvider.of<ReportsCubit>(context)
        .getResellerRequestedCreditDetailedReport(context, body);
  }
}
