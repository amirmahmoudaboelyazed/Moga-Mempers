import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mogapayment/Cubit/ReportsCubit/ReportsCubit.dart';
import 'package:mogapayment/Model/Body/ReportsBody/CreditMovementsReportBody.dart';
import 'package:mogapayment/Model/Response/ReportsResponse/GetMandoubRequestedCreditResponse.dart';
import 'package:mogapayment/Ui/Utils/Progress.dart';
import 'package:mogapayment/Ui/Widgets/Reports/CreditMovementsReportsTile.dart';
import 'package:mogapayment/Ui/Utils/AppBarCustom.dart';
import 'package:mogapayment/Utils/Colors/GeneralColor.dart';
import 'package:mogapayment/Utils/Language/translation_strings.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../../../Utils/FontSizeFile.dart';
import '../../../Ui/Utils/RoundedButton.dart';
import '../../../Utils/Common.dart';


class MandoubRequestedCreditResults extends StatefulWidget {
  List<Datum> data;
  CreditMovementsReportBody body;

  MandoubRequestedCreditResults(this.data, this.body);

  @override
  _MandoubRequestedCreditResults createState() =>
      _MandoubRequestedCreditResults(data);
}

class _MandoubRequestedCreditResults
    extends State<MandoubRequestedCreditResults> {
  List<Datum> data;

  _MandoubRequestedCreditResults(this.data);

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
                                      "الرصيد الحالي",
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
                                      data[index].credit.toString(),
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
                                      "الرصيد الأجل",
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
                                      "رصيد تم تحصيله من التجار",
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
                            Container(
                              margin: const EdgeInsets.fromLTRB(0, 0, 0, 10),
                              child: Row(
                                children: [
                                  SizedBox(
                                    width: (screenWidth / 2) - 40,
                                    child: Text(
                                      "رصيد تم تحصيلة",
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
                                      data[index].colectCredit.toString(),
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
                                      "رصيد تم اضافتة",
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
                                          .addedCreditToMandoub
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
                                      "رصيد تم تحويلة للتجار",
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
                            SizedBox(
                              width: screenWidth,
                              child: RoundedButton(
                                Translations.of(context)!.details,
                                () {
                                  _getDetails();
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

  _getDetails() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String userCode = prefs.getString(Common.UserCode) ?? "0";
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
