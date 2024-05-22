import 'package:flutter/material.dart';
import 'package:mogapayment/Utils/Colors/GeneralColor.dart';
import 'package:mogapayment/Model/Response/ReportsResponse/RequestedCreditMovementsDetialesResponse.dart';

import '../../../../../../Utils/FontSizeFile.dart';
import '../../../../../../Utils/Language/translation_strings.dart';
import '../../../Utils/RoundedButton.dart';
import 'DetailsRequestedCredit.dart';

class ResellerRequestedCreditDetails extends StatefulWidget {
  List<Datum> data;

  ResellerRequestedCreditDetails(this.data);

  @override
  _ResellerRequestedCreditDetails createState() =>
      _ResellerRequestedCreditDetails(data);
}

class _ResellerRequestedCreditDetails
    extends State<ResellerRequestedCreditDetails> {
  List<Datum> data;

  _ResellerRequestedCreditDetails(this.data);

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    MediaQueryData mediaQuery = MediaQuery.of(context);
    double marginTop = mediaQuery.padding.top;
    return Scaffold(
      backgroundColor: GeneralColor.white,
      body: Column(
        children: [
          Container(
            margin: EdgeInsets.fromLTRB(0, marginTop, 0, 10),
            child: Container(
              height: 60,
              decoration: BoxDecoration(
                shape: BoxShape.rectangle,
                color: GeneralColor.appColor,
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(15.0),
                  bottomRight: Radius.circular(15.0),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      IconButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        icon: const Icon(
                          Icons.arrow_back,
                          color: Colors.white,
                        ),
                      ),
                      Container(
                        margin: const EdgeInsets.fromLTRB(0, 0, 0, 0),
                        child: Text(
                          Translations.of(context)!.details,
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: FontSizeFile.m_size,
                              fontWeight: FontWeight.bold),
                        ),
                      )
                    ],
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              physics: const ClampingScrollPhysics(),
              child: Column(
                children: [
                  Container(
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
                                  margin:
                                      const EdgeInsets.fromLTRB(0, 0, 0, 5),
                                  child: Row(
                                    children: [
                                      SizedBox(
                                        width: (screenWidth / 2) - 40,
                                        child: Text(
                                          Translations.of(context)!.date,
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
                                          "${data[index].date.toString().substring(0, 11)}",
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
                                // Container(
                                //   margin:
                                //       const EdgeInsets.fromLTRB(0, 0, 0, 5),
                                //   child: Row(
                                //     children: [
                                //       SizedBox(
                                //         width: (screenWidth / 2) - 40,
                                //         child: Text(
                                //           Translations.of(context)!.requestedCredit,
                                //           style: TextStyle(
                                //               color: GeneralColor.black,
                                //               fontSize: FontSizeFile.xs_size,
                                //               fontWeight: FontWeight.bold),
                                //           textAlign: TextAlign.center,
                                //         ),
                                //       ),
                                //       Text(
                                //         ":",
                                //         style: TextStyle(
                                //           color: GeneralColor.black,
                                //           fontSize: FontSizeFile.xs_size,
                                //         ),
                                //         textAlign: TextAlign.center,
                                //       ),
                                //       SizedBox(
                                //         width: (screenWidth / 2) - 40,
                                //         child: Text(
                                //           data[index]
                                //               .requestedCredit
                                //               .toString(),
                                //           style: TextStyle(
                                //             color: GeneralColor.greyText,
                                //             fontSize: FontSizeFile.xs_size,
                                //           ),
                                //           textAlign: TextAlign.center,
                                //         ),
                                //       ),
                                //     ],
                                //   ),
                                // ),
                                Container(
                                  margin:
                                      const EdgeInsets.fromLTRB(0, 0, 0, 5),
                                  child: Row(
                                    children: [
                                      SizedBox(
                                        width: (screenWidth / 2) - 40,
                                        child: Text(
                                          Translations.of(context)!.amount,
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
                                          data[index].amount.toString(),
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
                                  margin:
                                      const EdgeInsets.fromLTRB(0, 0, 0, 10),
                                  child: Row(
                                    children: [
                                      SizedBox(
                                        width: (screenWidth / 2) - 40,
                                        child: Text(
                                          Translations.of(context)!.status,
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
                                              .requestedCreditStatus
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
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: SizedBox(
                                    width: screenWidth - 40,
                                    child: RoundedButton(
                                      Translations.of(context)!.details,
                                          () {
                                            Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                    builder: (context) =>
                                                        DetailsRequestedCredit(data[index])));
                                      },
                                      GeneralColor.appColor,
                                      GeneralColor.white,
                                    ),
                                  ),
                                ),

                              ],
                            ),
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
}
