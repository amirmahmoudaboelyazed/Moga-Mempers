import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mogapayment/Cubit/ReportsCubit/ReportsCubit.dart';
import 'package:mogapayment/Model/Body/ReportsBody/PrintBody.dart';
import 'package:mogapayment/Model/Response/ReportsResponse/BillsByIdReportResponse.dart';
import 'package:mogapayment/Ui/Utils/AppBarCustom.dart';
import 'package:mogapayment/Ui/Utils/NetworkErrorWidget.dart';
import 'package:mogapayment/Ui/Utils/Progress.dart';
import 'package:mogapayment/Ui/Utils/ProgressWidget.dart';
import 'package:mogapayment/Ui/Utils/RoundedButton.dart';
import 'package:mogapayment/Ui/Utils/UtilsFunctions.dart';
import 'package:mogapayment/Utils/Colors/GeneralColor.dart';
import 'package:mogapayment/Utils/FontSizeFile.dart';
import 'package:mogapayment/Utils/Language/translation_strings.dart';

class PrintByID extends StatefulWidget {
  const PrintByID({Key? key}) : super(key: key);

  @override
  _BillsByID createState() => _BillsByID();
}

class _BillsByID extends State<PrintByID> {

  TextEditingController transactionIdController = TextEditingController();


  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    MediaQueryData mediaQuery = MediaQuery.of(context);
    double marginTop = mediaQuery.padding.top;
    double screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
        backgroundColor: GeneralColor.wGrey,
        body: Column(
          children: [
            Container(
              margin: EdgeInsets.fromLTRB(0, marginTop, 0, 0),
              child: AppBarCustom(
                "طباعة برقم العملية",
                    () {
                  Navigator.pop(context);
                },
              ),
            ),
            Container(
              margin: const EdgeInsets.fromLTRB(20, 10, 20, 0),
              child: Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10.0),
                ),
                child: Container(
                  padding: const EdgeInsets.all(15),
                  child: Column(
                    children: [
                      Column(
                        children: [
                          Container(
                            width: size.width,
                            child: Text(
                              "رقم العملية",
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: FontSizeFile.m_size,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            margin: const EdgeInsets.fromLTRB(2, 0, 2, 5),
                          ),
                          Container(
                            height: 50,
                            decoration: BoxDecoration(
                              color: GeneralColor.white,
                              borderRadius: BorderRadius.circular(10.0),
                              shape: BoxShape.rectangle,
                              border: Border.all(
                                  width: 2, color: GeneralColor.appColor),
                            ),
                            child: TextField(
                                controller: transactionIdController,
                                keyboardType: TextInputType.number,
                                decoration: InputDecoration(
                                  border: InputBorder.none,
                                ),
                                textAlign: TextAlign.center,
                                style: const TextStyle(color: Colors.black,fontWeight:FontWeight.w700) ),
                          ),
                        ],
                      ),
                      Container(
                        margin: const EdgeInsets.fromLTRB(0, 20, 0, 10),
                        child: RoundedButton(
                          Translations.of(context)!.print,
                              () {
                            if (transactionIdController.text.isEmpty) {
                              UtilsFunctions.createToast("برجاء ادخال رقم العملية");
                            } else {
                              PrintBody body = PrintBody(transactionNumber: transactionIdController.text);
                              Progress.showPrint(context);
                              BlocProvider.of<ReportsCubit>(context).printDetails(
                                context,
                                "V1",
                                body,
                              );
                            }
                          },
                          GeneralColor.appColor,
                          GeneralColor.white,
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ),
            // BlocBuilder<ReportsCubit, ReportsState>(
            //   builder: (context, state) {
            //     if (state is BillsByIDLoadState) {
            //       return ProgressWidget();
            //     }
            //     else if (state is BillsByIDSuccessState) {
            //       BillsByIdReportResponse billsByIDResponse=state.billsByIDResponse;
            //       return Expanded(
            //           child: ListView.builder(
            //             physics:  BouncingScrollPhysics(),
            //             shrinkWrap: true,
            //             itemCount: 1,
            //             itemBuilder: (context, index) =>InkWell(
            //               onTap: () {
            //                 _getDetails(billsByIDResponse.data!.transactionId);
            //               },
            //               // child: state.billsByIDResponse.data!.
            //             child:  Card(
            //                 shape: RoundedRectangleBorder(
            //                   borderRadius:
            //                   BorderRadius.circular(10.0),
            //                 ),
            //                 margin: const EdgeInsets.only(bottom: 5),
            //                 child: Container(
            //                   padding: const EdgeInsets.all(10),
            //                   child: Column(
            //                     children: [
            //                       Container(
            //                         margin: const EdgeInsets.fromLTRB(0, 0, 0, 5),
            //                         child: Row(
            //                           children: [
            //                             Container(
            //                               width: (screenWidth / 2) - 40,
            //                               child: Text(
            //                                 Translations.of(context)!.serviceName,
            //                                 style: TextStyle(
            //                                     color: GeneralColor.black,
            //                                     fontSize: FontSizeFile.xs_size,
            //                                     fontWeight: FontWeight.bold),
            //                                 textAlign: TextAlign.center,
            //                               ),
            //                             ),
            //                             Text(
            //                               ":",
            //                               style: TextStyle(
            //                                 color: GeneralColor.black,
            //                                 fontSize: FontSizeFile.xs_size,
            //                               ),
            //                               textAlign: TextAlign.center,
            //                             ),
            //                             Container(
            //                               width: (screenWidth / 2) - 40,
            //                               child: Text(
            //                                 "${billsByIDResponse.data!.ServiceName}",
            //                                 style: TextStyle(
            //                                   color: GeneralColor.greyText,
            //                                   fontSize: FontSizeFile.xs_size,
            //                                 ),
            //                                 textAlign: TextAlign.center,
            //                               ),
            //                             ),
            //                           ],
            //                         ),
            //                       ),
            //                       Container(
            //                         margin: const EdgeInsets.fromLTRB(0, 0, 0, 5),
            //                         child: Row(
            //                           children: [
            //                             Container(
            //                               width: (screenWidth / 2) - 40,
            //                               child: Text(
            //                                 Translations.of(context)!.operationID,
            //                                 style: TextStyle(
            //                                     color: GeneralColor.black,
            //                                     fontSize: FontSizeFile.xs_size,
            //                                     fontWeight: FontWeight.bold),
            //                                 textAlign: TextAlign.center,
            //                               ),
            //                             ),
            //                             Text(
            //                               ":",
            //                               style: TextStyle(
            //                                 color: GeneralColor.black,
            //                                 fontSize: FontSizeFile.xs_size,
            //                               ),
            //                               textAlign: TextAlign.center,
            //                             ),
            //                             Container(
            //                               width: (screenWidth / 2) - 40,
            //                               child: Text(
            //                                   "${billsByIDResponse.data!.transactionId}",
            //                                 style: TextStyle(
            //                                   color: GeneralColor.greyText,
            //                                   fontSize: FontSizeFile.xs_size,
            //                                 ),
            //                                 textAlign: TextAlign.center,
            //                               ),
            //                             ),
            //                           ],
            //                         ),
            //                       ),
            //                       Container(
            //                         margin: const EdgeInsets.fromLTRB(0, 0, 0, 5),
            //                         child: Row(
            //                           children: [
            //                             Container(
            //                               width: (screenWidth / 2) - 40,
            //                               child: Text(
            //                                 Translations.of(context)!.date,
            //                                 style: TextStyle(
            //                                     color: GeneralColor.black,
            //                                     fontSize: FontSizeFile.xs_size,
            //                                     fontWeight: FontWeight.bold),
            //                                 textAlign: TextAlign.center,
            //                               ),
            //                             ),
            //                             Text(
            //                               ":",
            //                               style: TextStyle(
            //                                 color: GeneralColor.black,
            //                                 fontSize: FontSizeFile.xs_size,
            //                               ),
            //                               textAlign: TextAlign.center,
            //                             ),
            //                             Container(
            //                               width: (screenWidth / 2) - 40,
            //                               child: Text(
            //                                 "${billsByIDResponse.data!.time}  ${billsByIDResponse.data!.date}",
            //                                 style: TextStyle(
            //                                   color: GeneralColor.greyText,
            //                                   fontSize: FontSizeFile.xs_size,
            //                                 ),
            //                                 textAlign: TextAlign.center,
            //                               ),
            //                             ),
            //                           ],
            //                         ),
            //                       ),
            //
            //                       Container(
            //                         margin: const EdgeInsets.fromLTRB(0, 0, 0, 5),
            //                         child: Row(
            //                           children: [
            //                             Container(
            //                               width: (screenWidth / 2) - 40,
            //                               child: Text(
            //                                 Translations.of(context)!.balanceBefore,
            //                                 style: TextStyle(
            //                                     color: GeneralColor.black,
            //                                     fontSize: FontSizeFile.xs_size,
            //                                     fontWeight: FontWeight.bold),
            //                                 textAlign: TextAlign.center,
            //                               ),
            //                             ),
            //                             Text(
            //                               ":",
            //                               style: TextStyle(
            //                                 color: GeneralColor.black,
            //                                 fontSize: FontSizeFile.xs_size,
            //                               ),
            //                               textAlign: TextAlign.center,
            //                             ),
            //                             Container(
            //                               width: (screenWidth / 2) - 40,
            //                               child: Text(
            //                                 "${billsByIDResponse.data!.netBefore}",
            //                                 style: TextStyle(
            //                                   color: GeneralColor.greyText,
            //                                   fontSize: FontSizeFile.xs_size,
            //                                 ),
            //                                 textAlign: TextAlign.center,
            //                               ),
            //                             ),
            //                           ],
            //                         ),
            //                       ),
            //                       Container(
            //                         margin: const EdgeInsets.fromLTRB(0, 0, 0, 5),
            //                         child: Row(
            //                           children: [
            //                             Container(
            //                               width: (screenWidth / 2) - 40,
            //                               child: Text(
            //                                 Translations.of(context)!.amount,
            //                                 style: TextStyle(
            //                                     color: GeneralColor.black,
            //                                     fontSize: FontSizeFile.xs_size,
            //                                     fontWeight: FontWeight.bold),
            //                                 textAlign: TextAlign.center,
            //                               ),
            //                             ),
            //                             Text(
            //                               ":",
            //                               style: TextStyle(
            //                                 color: GeneralColor.black,
            //                                 fontSize: FontSizeFile.xs_size,
            //                               ),
            //                               textAlign: TextAlign.center,
            //                             ),
            //                             Container(
            //                               width: (screenWidth / 2) - 40,
            //                               child: Text(
            //                                 "${billsByIDResponse.data!.amountInServiceProvider}",
            //                                 style: TextStyle(
            //                                   color: GeneralColor.greyText,
            //                                   fontSize: FontSizeFile.xs_size,
            //                                 ),
            //                                 textAlign: TextAlign.center,
            //                               ),
            //                             ),
            //                           ],
            //                         ),
            //                       ),
            //                       Container(
            //                         margin: const EdgeInsets.fromLTRB(0, 0, 0, 5),
            //                         child: Row(
            //                           children: [
            //                             Container(
            //                               width: (screenWidth / 2) - 40,
            //                               child: Text(
            //                                 Translations.of(context)!.commission,
            //                                 style: TextStyle(
            //                                     color: GeneralColor.black,
            //                                     fontSize: FontSizeFile.xs_size,
            //                                     fontWeight: FontWeight.bold),
            //                                 textAlign: TextAlign.center,
            //                               ),
            //                             ),
            //                             Text(
            //                               ":",
            //                               style: TextStyle(
            //                                 color: GeneralColor.black,
            //                                 fontSize: FontSizeFile.xs_size,
            //                               ),
            //                               textAlign: TextAlign.center,
            //                             ),
            //                             Container(
            //                               width: (screenWidth / 2) - 40,
            //                               child: Text(
            //                                 "${billsByIDResponse.data!.serviceCost}",
            //                                 style: TextStyle(
            //                                   color: GeneralColor.greyText,
            //                                   fontSize: FontSizeFile.xs_size,
            //                                 ),
            //                                 textAlign: TextAlign.center,
            //                               ),
            //                             ),
            //                           ],
            //                         ),
            //                       ),
            //                       Container(
            //                         margin: const EdgeInsets.fromLTRB(0, 0, 0, 5),
            //                         child: Row(
            //                           children: [
            //                             Container(
            //                               width: (screenWidth / 2) - 40,
            //                               child: Text(
            //                                 Translations.of(context)!.totalAmount,
            //                                 style: TextStyle(
            //                                     color: GeneralColor.black,
            //                                     fontSize: FontSizeFile.xs_size,
            //                                     fontWeight: FontWeight.bold),
            //                                 textAlign: TextAlign.center,
            //                               ),
            //                             ),
            //                             Text(
            //                               ":",
            //                               style: TextStyle(
            //                                 color: GeneralColor.black,
            //                                 fontSize: FontSizeFile.xs_size,
            //                               ),
            //                               textAlign: TextAlign.center,
            //                             ),
            //                             Container(
            //                               width: (screenWidth / 2) - 40,
            //                               child: Text(
            //                                 "${billsByIDResponse.data!.amount}",
            //                                 style: TextStyle(
            //                                   color: GeneralColor.greyText,
            //                                   fontSize: FontSizeFile.xs_size,
            //                                 ),
            //                                 textAlign: TextAlign.center,
            //                               ),
            //                             ),
            //                           ],
            //                         ),
            //                       ),
            //                       Container(
            //                         margin: const EdgeInsets.fromLTRB(0, 0, 0, 10),
            //                         child: Row(
            //                           children: [
            //                             Container(
            //                               width: (screenWidth / 2) - 40,
            //                               child: Text(
            //                                 Translations.of(context)!.balanceAfter,
            //                                 style: TextStyle(
            //                                     color: GeneralColor.black,
            //                                     fontSize: FontSizeFile.xs_size,
            //                                     fontWeight: FontWeight.bold),
            //                                 textAlign: TextAlign.center,
            //                               ),
            //                             ),
            //                             Text(
            //                               ":",
            //                               style: TextStyle(
            //                                 color: GeneralColor.black,
            //                                 fontSize: FontSizeFile.xs_size,
            //                               ),
            //                               textAlign: TextAlign.center,
            //                             ),
            //                             Container(
            //                               width: (screenWidth / 2) - 40,
            //                               child: Text(
            //                                 "${billsByIDResponse.data!.netAfter}",
            //                                 style: TextStyle(
            //                                   color: GeneralColor.greyText,
            //                                   fontSize: FontSizeFile.xs_size,
            //                                 ),
            //                                 textAlign: TextAlign.center,
            //                               ),
            //                             ),
            //                           ],
            //                         ),
            //                       ),
            //                       Container(
            //                         margin: const EdgeInsets.fromLTRB(5, 10, 5, 0),
            //                         child: Container(
            //                           height: 40,
            //                           width: screenWidth/2 ,
            //                           decoration: BoxDecoration(
            //                             color: GeneralColor.appColor,
            //                             borderRadius: BorderRadius.circular(10.0),
            //                           ),
            //                           child: Material(
            //                             color: Colors.transparent,
            //                             child: InkWell(
            //                               onTap: () {
            //                                 _getDetails(billsByIDResponse.data!.transactionId);
            //                               },
            //                               child: Center(
            //                                 child: Text(Translations.of(context)!.print,
            //                                     style: TextStyle(
            //                                       color: GeneralColor.white,
            //                                       fontSize: FontSizeFile.xs_size,
            //                                       fontWeight: FontWeight.w700,
            //                                     )),
            //                               ),
            //                             ),
            //                           ),
            //                         ),
            //                       ),
            //                       // SizedBox(
            //                       //   width: screenWidth,
            //                       //   child: RoundedButton(
            //                       //     Translations.of(context)!.details,
            //                       //         () {
            //                       //           billsByIDResponse.data!.printServiceDetailes!.isEmpty? _getDetails(searchedOperationList[index].transactionId) : searchedOperationList[index].printServiceDetailes![0].value == "عملية تحويل رصيد" ||
            //                       //           searchedOperationList[index].printServiceDetailes![0].value!.contains(
            //                       //               "عملية تحويل رصيد من رصيد اجل لمندوب") ||
            //                       //           searchedOperationList[index].printServiceDetailes![0].value ==
            //                       //               "عملية ايداع رصيد" ||
            //                       //           searchedOperationList[index].printServiceDetailes![0].value!.contains("مكن") ||
            //                       //           (widget.userCode.isNotEmpty && widget.userCode != "0")
            //                       //           ? Navigator.push(
            //                       //           context,
            //                       //           MaterialPageRoute(
            //                       //               builder: (context) =>
            //                       //                   CreditMovementsReportTransferDetails(searchedOperationList[index])))
            //                       //           : _getDetails(searchedOperationList[index].transactionId);
            //                       //     },
            //                       //     GeneralColor.appColor,
            //                       //     GeneralColor.white,
            //                       //   ),
            //                       // ),
            //                     ],
            //                   ),
            //                 ),
            //               )
            //         /*:
            //     Center(
            //                 child: Text(
            //                   "لا يوجد عملية بهذا الرقم ",
            //                   style: TextStyle(
            //                       color: GeneralColor.black,
            //                       fontSize: FontSizeFile.l_size,
            //                       fontWeight: FontWeight.bold),
            //                   textAlign: TextAlign.center,
            //                 ),
            //               ),*/
            //             )),
            //       );
            //       // ProfileTile(state.accountInfo.data!);
            //     }
            //
            //     else if (state is BillsByIDErrorState) {
            //       UtilsFunctions.createToast(state.message);
            //       return NetworkErrorWidget();
            //     } else {
            //       return Container();
            //     }
            //   },
            // )
          ],
        ));
  }
    _getDetails(transactionId) {
      PrintBody body = PrintBody(transactionNumber: transactionId);
    Progress.show(context);
    BlocProvider.of<ReportsCubit>(context).reportDetails(
      context,
      "V1",
      body, Translations.of(context)!.transactionsReports

    );
  }
}
