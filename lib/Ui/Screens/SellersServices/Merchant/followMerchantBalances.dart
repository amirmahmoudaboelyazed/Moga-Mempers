import 'package:flutter/material.dart';
import '../../../../Model/Response/SellersResponse/merchant_list_response.dart';
import '../../../../Repositry/SellersRepositry.dart';
import '../../../../Utils/Colors/GeneralColor.dart';
import '../../../../Utils/FontSizeFile.dart';
import '../../../../Utils/Language/translation_strings.dart';
import '../../../Utils/AppBarCustom.dart';
import '../../../Utils/RoundedButton.dart';
import '../../Reports/CreditMovementsReport/CreditMovementsReport.dart';
import 'marchentBalanceDetails.dart';

class FollowMerchantBalances extends StatefulWidget {
  @override
  _FollowMerchantBalances createState() => _FollowMerchantBalances();
}

class _FollowMerchantBalances extends State<FollowMerchantBalances> {
  MerchantListResponse? merchantListResponse;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getMerchantList();
  }

  @override
  Widget build(BuildContext context) {
    MediaQueryData mediaQuery = MediaQuery.of(context);
    double marginTop = mediaQuery.padding.top;
    double screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: GeneralColor.white,
      body: SafeArea(
        child: Column(
          children: [
            Container(
              margin: EdgeInsets.fromLTRB(0, 0, 0, 10),
              child: AppBarCustom(
                Translations.of(context)!.followMerchantBalances,
                () {
                  Navigator.pop(context);
                },
              ),
            ),
            Expanded(
              child: merchantListResponse == null
                  ? Center(
                      child: CircularProgressIndicator(),
                    )
                  : SingleChildScrollView(
                      physics: const ClampingScrollPhysics(),
                      child: Container(
                        margin: const EdgeInsets.fromLTRB(20, 0, 20, 0),
                        child: MediaQuery.removePadding(
                          context: context,
                          removeTop: true,
                          child: ListView.builder(
                            physics: const NeverScrollableScrollPhysics(),
                            shrinkWrap: true,
                            itemCount: merchantListResponse!.data.length,
                            itemBuilder: (context, index) => InkWell(
                              onTap: () {
                                Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) =>
                                            FollowMerchantBalancesDetails(
                                              data: merchantListResponse!
                                                  .data[index],
                                            )));
                              },
                              child: Card(
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10.0),
                                ),
                                margin: const EdgeInsets.fromLTRB(0, 10, 0, 5),
                                child: Container(
                                  padding: const EdgeInsets.all(10),
                                  child: Column(
                                    children: [
                                      Container(
                                        margin: const EdgeInsets.fromLTRB(
                                            0, 0, 0, 5),
                                        child: Row(
                                          children: [
                                            SizedBox(
                                              width: (screenWidth / 2) - 40,
                                              child: Text(
                                                Translations.of(context)!
                                                    .merchantName,
                                                style: TextStyle(
                                                    color: GeneralColor.black,
                                                    fontSize:
                                                        FontSizeFile.m_size,
                                                    fontWeight:
                                                        FontWeight.bold),
                                                textAlign: TextAlign.center,
                                              ),
                                            ),
                                            Text(
                                              ":",
                                              style: TextStyle(
                                                color: GeneralColor.black,
                                                fontSize: FontSizeFile.m_size,
                                              ),
                                              textAlign: TextAlign.center,
                                            ),
                                            SizedBox(
                                              width: (screenWidth / 2) - 40,
                                              child: Text(
                                                "${merchantListResponse!.data[index].firstName} ${merchantListResponse!.data[index].lastName}",
                                                style: TextStyle(
                                                  color: GeneralColor.black,
                                                  fontSize: FontSizeFile.m_size,
                                                ),
                                                textAlign: TextAlign.center,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Container(
                                        margin: const EdgeInsets.fromLTRB(
                                            0, 0, 0, 5),
                                        child: Row(
                                          children: [
                                            SizedBox(
                                              width: (screenWidth / 2) - 40,
                                              child: Text(
                                                Translations.of(context)!
                                                    .centerNumber,
                                                style: TextStyle(
                                                    color: GeneralColor.black,
                                                    fontSize:
                                                        FontSizeFile.m_size,
                                                    fontWeight:
                                                        FontWeight.bold),
                                                textAlign: TextAlign.center,
                                              ),
                                            ),
                                            Text(
                                              ":",
                                              style: TextStyle(
                                                color: GeneralColor.black,
                                                fontSize: FontSizeFile.m_size,
                                              ),
                                              textAlign: TextAlign.center,
                                            ),
                                            SizedBox(
                                              width: (screenWidth / 2) - 40,
                                              child: Text(
                                                "${merchantListResponse!.data[index].userCode}",
                                                style: TextStyle(
                                                  color: GeneralColor.black,
                                                  fontSize: FontSizeFile.m_size,
                                                ),
                                                textAlign: TextAlign.center,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      // Container(
                                      //   margin: const EdgeInsets.fromLTRB(
                                      //       0, 0, 0, 5),
                                      //   child: Row(
                                      //     mainAxisAlignment:
                                      //         MainAxisAlignment.center,
                                      //     children: [
                                      //       SizedBox(
                                      //         width: (screenWidth / 2) - 40,
                                      //         child: Text(
                                      //           Translations.of(context)!
                                      //               .currentBalance,
                                      //           style: TextStyle(
                                      //               color: GeneralColor.black,
                                      //               fontSize:
                                      //                   FontSizeFile.m_size,
                                      //               fontWeight:
                                      //                   FontWeight.bold),
                                      //           textAlign: TextAlign.center,
                                      //         ),
                                      //       ),
                                      //     ],
                                      //   ),
                                      // ),
                                      // Container(
                                      //   margin: const EdgeInsets.fromLTRB(
                                      //       0, 0, 0, 5),
                                      //   child: Row(
                                      //     children: [
                                      //       SizedBox(
                                      //         width: (screenWidth / 2) - 40,
                                      //         child: Text(
                                      //           Translations.of(context)!
                                      //               .creditCash,
                                      //           style: TextStyle(
                                      //               color: GeneralColor.black,
                                      //               fontSize:
                                      //                   FontSizeFile.m_size,
                                      //               fontWeight:
                                      //                   FontWeight.bold),
                                      //           textAlign: TextAlign.center,
                                      //         ),
                                      //       ),
                                      //       Text(
                                      //         ":",
                                      //         style: TextStyle(
                                      //           color: GeneralColor.black,
                                      //           fontSize: FontSizeFile.m_size,
                                      //         ),
                                      //         textAlign: TextAlign.center,
                                      //       ),
                                      //       SizedBox(
                                      //         width: (screenWidth / 2) - 40,
                                      //         child: Text(
                                      //           "${merchantListResponse!.data[index].cashCredit}",
                                      //           style: TextStyle(
                                      //             color: GeneralColor.black,
                                      //             fontSize: FontSizeFile.m_size,
                                      //           ),
                                      //           textAlign: TextAlign.center,
                                      //         ),
                                      //       ),
                                      //     ],
                                      //   ),
                                      // ),
                                      // Container(
                                      //   margin: const EdgeInsets.fromLTRB(
                                      //       0, 0, 0, 5),
                                      //   child: Row(
                                      //     children: [
                                      //       SizedBox(
                                      //         width: (screenWidth / 2) - 40,
                                      //         child: Text(
                                      //           Translations.of(context)!
                                      //               .credit,
                                      //           style: TextStyle(
                                      //               color: GeneralColor.black,
                                      //               fontSize:
                                      //                   FontSizeFile.m_size,
                                      //               fontWeight:
                                      //                   FontWeight.bold),
                                      //           textAlign: TextAlign.center,
                                      //         ),
                                      //       ),
                                      //       Text(
                                      //         ":",
                                      //         style: TextStyle(
                                      //           color: GeneralColor.black,
                                      //           fontSize: FontSizeFile.m_size,
                                      //         ),
                                      //         textAlign: TextAlign.center,
                                      //       ),
                                      //       SizedBox(
                                      //         width: (screenWidth / 2) - 40,
                                      //         child: Text(
                                      //           "${merchantListResponse!.data[index].serviceCredit}",
                                      //           style: TextStyle(
                                      //             color: GeneralColor.black,
                                      //             fontSize: FontSizeFile.m_size,
                                      //           ),
                                      //           textAlign: TextAlign.center,
                                      //         ),
                                      //       ),
                                      //     ],
                                      //   ),
                                      // ),
                                      // Row(
                                      //   children: [
                                      //     Expanded(
                                      //       child: Container(
                                      //         margin: const EdgeInsets.fromLTRB(
                                      //             0, 20, 0, 10),
                                      //         child: RoundedButton(
                                      //           Translations.of(context)!
                                      //               .transferBalance,
                                      //           () {
                                      //             Navigator.push(
                                      //                 context,
                                      //                 MaterialPageRoute(
                                      //                     builder: (context) =>
                                      //                         TransferCredit(
                                      //                           userName:
                                      //                               "${merchantListResponse!.data[index].firstName} ${merchantListResponse!.data[index].lastName}",
                                      //                           userCode: merchantListResponse!
                                      //                               .data[index]
                                      //                               .userCode
                                      //                               .toString(),
                                      //                         )));
                                      //           },
                                      //           GeneralColor.appColor,
                                      //           GeneralColor.white,
                                      //         ),
                                      //       ),
                                      //     ),
                                      //     SizedBox(
                                      //       width: 20,
                                      //     ),
                                      //     Expanded(
                                      //       child: Container(
                                      //         margin: const EdgeInsets.fromLTRB(
                                      //             0, 20, 0, 10),
                                      //         child: RoundedButton(
                                      //           Translations.of(context)!
                                      //               .transactionsReports,
                                      //           () {
                                      //             Navigator.push(
                                      //                 context,
                                      //                 MaterialPageRoute(
                                      //                     builder: (context) =>
                                      //                         CreditMovementsReport(
                                      //                           userCode: merchantListResponse!
                                      //                               .data[index]
                                      //                               .userCode
                                      //                               .toString(),
                                      //                         )));
                                      //           },
                                      //           GeneralColor.appColor,
                                      //           GeneralColor.white,
                                      //         ),
                                      //       ),
                                      //     )
                                      //   ],
                                      // )
                                    ],
                                  ),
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
      ),
    );
  }

  getMerchantList() {
    getMyAgentsApi().then((value) {
      setState(() {
        merchantListResponse = value;
        print(merchantListResponse!.data.length);
      });
    }).catchError((onError) {
      getMerchantList();
      print(onError);
    });
  }
}
