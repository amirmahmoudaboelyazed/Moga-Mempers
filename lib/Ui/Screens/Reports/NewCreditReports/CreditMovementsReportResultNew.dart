// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:mogapayment/Model/Body/ReportsBody/NewReports/CreditMovementsReportNewBody.dart';
// import 'package:mogapayment/Model/Response/ReportsResponse/CreditMovementsReportResponse.dart';
// import 'package:mogapayment/Ui/Utils/AppBarCustom.dart';
// import 'package:mogapayment/Ui/Utils/RoundedButton.dart';
// import 'package:mogapayment/Utils/Colors/GeneralColor.dart';
// import 'package:mogapayment/Utils/Language/translation_strings.dart';
//
// import '../../../../Cubit/ReportsCubit/ReportsCubit.dart';
// import '../../../../Model/Body/ReportsBody/PrintBody.dart';
// import '../../../../Utils/FontSizeFile.dart';
// import '../../../Utils/Progress.dart';
// import 'CreditMovementsReportsTransferDetailsNew.dart';
//
// class CreditMovementsReportResultNew extends StatefulWidget {
//   final String fromDate;
//   final String toDate;
//   final String userCode;
//   final String creditType;
//   List<CreditMovementData> data;
//   // CreditMovementsReportResultNew(
//   //      this.fromDate,
//   //      this.toDate,
//   //      this.userCode,
//   //      this.creditType,
//   //     );
//
//   @override
//   _CreditMovementsReportResultNew createState() =>
//       _CreditMovementsReportResultNew(
//     //    fromDate,
//     // toDate,
//     //   userCode,
//     // creditType
//       );
// }
//
// class _CreditMovementsReportResultNew
//     extends State<CreditMovementsReportResultNew> {
//   late ReportsCubit _cubit;
//   final ScrollController _scrollController = ScrollController();
//   // List<CreditMovementData> data;
//
//   TextEditingController transactionIdController = TextEditingController();
//   List<CreditMovementData> operationIDList = [];
//   List<CreditMovementData> searchedOperationList = [];
//
//
//   @override
//   void initState() {
//     int userCode=int.parse(widget.userCode.isEmpty ? "0" : widget.userCode);
//     int creditType=int.parse(widget.creditType);
//     CreditMovementsReportNewBody body = CreditMovementsReportNewBody(
//         dateFrom: widget.fromDate,
//         dateTo: widget.toDate,
//         userCode: userCode,
//         creditType: creditType,
//         skip: 1,
//         pageSize: 10);
//     _cubit = BlocProvider.of<ReportsCubit>(context);
//     _cubit.getCreditMovementReportsNew(context, body);
//
//     // 🚀 Listen to Scroll Position for Pagination
//     _scrollController.addListener(() {
//       if (_scrollController.position.pixels >=
//           _scrollController.position.maxScrollExtent - 200) {
//         _cubit.getCreditMovementReportsNew(context, body);
//       }
//     });
//     setData();
//     super.initState();
//   }
//
//   setData() {
//     setState(() {
//       operationIDList = data;
//       searchedOperationList = data;
//     });
//   }
//
//   searchByTransactionId(String transactionId) {
//     setState(() {
//       // if(transactionId.isNotEmpty){
//       //   searchedOperationList = operationIDList.where((item) => "${item.transactionId}".contains(transactionId)||"${item.phoneNumber}".contains(transactionId)).toList() ;
//       // }
//
//       transactionId.isNotEmpty
//           ? searchedOperationList = operationIDList
//               .where((item) =>
//                   "${item.transactionId}".contains(transactionId) ||
//                   "${item.phoneNumber}".contains(transactionId))
//               .toList()
//           : searchedOperationList = operationIDList;
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     MediaQueryData mediaQuery = MediaQuery.of(context);
//     double marginTop = mediaQuery.padding.top;
//     double screenWidth = MediaQuery.of(context).size.width;
//     return Scaffold(
//       backgroundColor: GeneralColor.white,
//       body: Column(
//         children: [
//           Container(
//             margin: EdgeInsets.fromLTRB(0, marginTop, 0, 10),
//             child: AppBarCustom(
//               Translations.of(context)!.transactionsReports,
//               () {
//                 Navigator.pop(context);
//               },
//             ),
//           ),
//           Container(
//             margin: const EdgeInsets.fromLTRB(10, 4, 10, 4),
//             decoration: const BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: BorderRadius.all(Radius.circular(12))),
//             child: TextField(
//                 onChanged: (v) {
//                   print(v);
//                   Future.delayed(Duration(milliseconds: 1500), () {
//                     searchByTransactionId(v);
//                   });
//                 },
//                 controller: transactionIdController,
//                 keyboardType: TextInputType.number,
//                 decoration: InputDecoration(
//                   hintText: Translations.of(context)!.operationID,
//                   border: OutlineInputBorder(
//                       borderSide: BorderSide(color: GeneralColor.appColor),
//                       borderRadius:
//                           const BorderRadius.all(Radius.circular(12))),
//                 ),
//                 textAlign: TextAlign.start,
//                 style: const TextStyle(color: Colors.black)),
//           ),
//
//           Expanded(
//             child: SingleChildScrollView(
//               physics: const ClampingScrollPhysics(),
//               child: Container(
//                 margin: const EdgeInsets.fromLTRB(15, 0, 15, 0),
//                 child: MediaQuery.removePadding(
//                   context: context,
//                   removeTop: true,
//                   child: ListView.builder(
//                     reverse: true,
//                     physics: const NeverScrollableScrollPhysics(),
//                     shrinkWrap: true,
//                     itemCount: searchedOperationList.length,
//                     itemBuilder: (context, index) => Card(
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(10.0),
//                       ),
//                       margin: const EdgeInsets.fromLTRB(0, 10, 0, 5),
//                       child: Container(
//                         padding: const EdgeInsets.all(10),
//                         child: Column(
//                           children: [
//                             Container(
//                               margin: const EdgeInsets.fromLTRB(0, 0, 0, 5),
//                               child: Row(
//                                 children: [
//                                   Container(
//                                     width: (screenWidth / 2) - 40,
//                                     child: Text(
//                                       Translations.of(context)!.serviceName,
//                                       style: TextStyle(
//                                           color: GeneralColor.black,
//                                           fontSize: FontSizeFile.xs_size,
//                                           fontWeight: FontWeight.bold),
//                                       textAlign: TextAlign.center,
//                                     ),
//                                   ),
//                                   Text(
//                                     ":",
//                                     style: TextStyle(
//                                       color: GeneralColor.black,
//                                       fontSize: FontSizeFile.xs_size,
//                                     ),
//                                     textAlign: TextAlign.center,
//                                   ),
//                                   Container(
//                                     width: (screenWidth / 2) - 40,
//                                     child: Text(
//                                       searchedOperationList[index]
//                                               .printServiceDetailes!
//                                               .isEmpty
//                                           ? "-"
//                                           : searchedOperationList[index]
//                                                   .ServiceName ??
//                                               searchedOperationList[index]
//                                                   .printServiceDetailes![0]
//                                                   .value ??
//                                               "",
//                                       style: TextStyle(
//                                         color: GeneralColor.greyText,
//                                         fontSize: FontSizeFile.xs_size,
//                                       ),
//                                       textAlign: TextAlign.center,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                             Container(
//                               margin: const EdgeInsets.fromLTRB(0, 0, 0, 5),
//                               child: Row(
//                                 children: [
//                                   Container(
//                                     width: (screenWidth / 2) - 40,
//                                     child: Text(
//                                       Translations.of(context)!.operationID,
//                                       style: TextStyle(
//                                           color: GeneralColor.black,
//                                           fontSize: FontSizeFile.xs_size,
//                                           fontWeight: FontWeight.bold),
//                                       textAlign: TextAlign.center,
//                                     ),
//                                   ),
//                                   Text(
//                                     ":",
//                                     style: TextStyle(
//                                       color: GeneralColor.black,
//                                       fontSize: FontSizeFile.xs_size,
//                                     ),
//                                     textAlign: TextAlign.center,
//                                   ),
//                                   Container(
//                                     width: (screenWidth / 2) - 40,
//                                     child: Text(
//                                       searchedOperationList[index]
//                                           .transactionId
//                                           .toString(),
//                                       style: TextStyle(
//                                         color: GeneralColor.greyText,
//                                         fontSize: FontSizeFile.xs_size,
//                                       ),
//                                       textAlign: TextAlign.center,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                             Container(
//                               margin: const EdgeInsets.fromLTRB(0, 0, 0, 5),
//                               child: Row(
//                                 children: [
//                                   Container(
//                                     width: (screenWidth / 2) - 40,
//                                     child: Text(
//                                       Translations.of(context)!.date,
//                                       style: TextStyle(
//                                           color: GeneralColor.black,
//                                           fontSize: FontSizeFile.xs_size,
//                                           fontWeight: FontWeight.bold),
//                                       textAlign: TextAlign.center,
//                                     ),
//                                   ),
//                                   Text(
//                                     ":",
//                                     style: TextStyle(
//                                       color: GeneralColor.black,
//                                       fontSize: FontSizeFile.xs_size,
//                                     ),
//                                     textAlign: TextAlign.center,
//                                   ),
//                                   Container(
//                                     width: (screenWidth / 2) - 40,
//                                     child: Text(
//                                       "${searchedOperationList[index].time!} ${searchedOperationList[index].date!}",
//                                       style: TextStyle(
//                                         color: GeneralColor.greyText,
//                                         fontSize: FontSizeFile.xs_size,
//                                       ),
//                                       textAlign: TextAlign.center,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                             Container(
//                               margin: const EdgeInsets.fromLTRB(0, 0, 0, 5),
//                               child: Row(
//                                 children: [
//                                   Container(
//                                     width: (screenWidth / 2) - 40,
//                                     child: Text(
//                                       Translations.of(context)!.balanceBefore,
//                                       style: TextStyle(
//                                           color: GeneralColor.black,
//                                           fontSize: FontSizeFile.xs_size,
//                                           fontWeight: FontWeight.bold),
//                                       textAlign: TextAlign.center,
//                                     ),
//                                   ),
//                                   Text(
//                                     ":",
//                                     style: TextStyle(
//                                       color: GeneralColor.black,
//                                       fontSize: FontSizeFile.xs_size,
//                                     ),
//                                     textAlign: TextAlign.center,
//                                   ),
//                                   Container(
//                                     width: (screenWidth / 2) - 40,
//                                     child: Text(
//                                       searchedOperationList[index]
//                                           .netBefore
//                                           .toString(),
//                                       style: TextStyle(
//                                         color: GeneralColor.greyText,
//                                         fontSize: FontSizeFile.xs_size,
//                                       ),
//                                       textAlign: TextAlign.center,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                             Container(
//                               margin: const EdgeInsets.fromLTRB(0, 0, 0, 5),
//                               child: Row(
//                                 children: [
//                                   Container(
//                                     width: (screenWidth / 2) - 40,
//                                     child: Text(
//                                       Translations.of(context)!.amount,
//                                       style: TextStyle(
//                                           color: GeneralColor.black,
//                                           fontSize: FontSizeFile.xs_size,
//                                           fontWeight: FontWeight.bold),
//                                       textAlign: TextAlign.center,
//                                     ),
//                                   ),
//                                   Text(
//                                     ":",
//                                     style: TextStyle(
//                                       color: GeneralColor.black,
//                                       fontSize: FontSizeFile.xs_size,
//                                     ),
//                                     textAlign: TextAlign.center,
//                                   ),
//                                   Container(
//                                     width: (screenWidth / 2) - 40,
//                                     child: Text(
//                                       "${searchedOperationList[index].amountInServiceProvider!}",
//                                       style: TextStyle(
//                                         color: GeneralColor.greyText,
//                                         fontSize: FontSizeFile.xs_size,
//                                       ),
//                                       textAlign: TextAlign.center,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                             Container(
//                               margin: const EdgeInsets.fromLTRB(0, 0, 0, 5),
//                               child: Row(
//                                 children: [
//                                   Container(
//                                     width: (screenWidth / 2) - 40,
//                                     child: Text(
//                                       Translations.of(context)!.commission,
//                                       style: TextStyle(
//                                           color: GeneralColor.black,
//                                           fontSize: FontSizeFile.xs_size,
//                                           fontWeight: FontWeight.bold),
//                                       textAlign: TextAlign.center,
//                                     ),
//                                   ),
//                                   Text(
//                                     ":",
//                                     style: TextStyle(
//                                       color: GeneralColor.black,
//                                       fontSize: FontSizeFile.xs_size,
//                                     ),
//                                     textAlign: TextAlign.center,
//                                   ),
//                                   Container(
//                                     width: (screenWidth / 2) - 40,
//                                     child: Text(
//                                       searchedOperationList[index]
//                                           .serviceCost
//                                           .toString(),
//                                       style: TextStyle(
//                                         color: GeneralColor.greyText,
//                                         fontSize: FontSizeFile.xs_size,
//                                       ),
//                                       textAlign: TextAlign.center,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                             Container(
//                               margin: const EdgeInsets.fromLTRB(0, 0, 0, 5),
//                               child: Row(
//                                 children: [
//                                   Container(
//                                     width: (screenWidth / 2) - 40,
//                                     child: Text(
//                                       Translations.of(context)!.totalAmount,
//                                       style: TextStyle(
//                                           color: GeneralColor.black,
//                                           fontSize: FontSizeFile.xs_size,
//                                           fontWeight: FontWeight.bold),
//                                       textAlign: TextAlign.center,
//                                     ),
//                                   ),
//                                   Text(
//                                     ":",
//                                     style: TextStyle(
//                                       color: GeneralColor.black,
//                                       fontSize: FontSizeFile.xs_size,
//                                     ),
//                                     textAlign: TextAlign.center,
//                                   ),
//                                   Container(
//                                     width: (screenWidth / 2) - 40,
//                                     child: Text(
//                                       searchedOperationList[index]
//                                           .amount
//                                           .toString(),
//                                       style: TextStyle(
//                                         color: GeneralColor.greyText,
//                                         fontSize: FontSizeFile.xs_size,
//                                       ),
//                                       textAlign: TextAlign.center,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                             Container(
//                               margin: const EdgeInsets.fromLTRB(0, 0, 0, 10),
//                               child: Row(
//                                 children: [
//                                   Container(
//                                     width: (screenWidth / 2) - 40,
//                                     child: Text(
//                                       Translations.of(context)!.balanceAfter,
//                                       style: TextStyle(
//                                           color: GeneralColor.black,
//                                           fontSize: FontSizeFile.xs_size,
//                                           fontWeight: FontWeight.bold),
//                                       textAlign: TextAlign.center,
//                                     ),
//                                   ),
//                                   Text(
//                                     ":",
//                                     style: TextStyle(
//                                       color: GeneralColor.black,
//                                       fontSize: FontSizeFile.xs_size,
//                                     ),
//                                     textAlign: TextAlign.center,
//                                   ),
//                                   Container(
//                                     width: (screenWidth / 2) - 40,
//                                     child: Text(
//                                       searchedOperationList[index]
//                                           .netAfter
//                                           .toString(),
//                                       style: TextStyle(
//                                         color: GeneralColor.greyText,
//                                         fontSize: FontSizeFile.xs_size,
//                                       ),
//                                       textAlign: TextAlign.center,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                             SizedBox(
//                               width: screenWidth,
//                               child: RoundedButton(
//                                 Translations.of(context)!.details,
//                                 () {
//                                   searchedOperationList[index]
//                                           .printServiceDetailes!
//                                           .isEmpty
//                                       ? _getDetails(searchedOperationList[index]
//                                           .transactionId)
//                                       : searchedOperationList[index]
//                                                       .printServiceDetailes![0]
//                                                       .value ==
//                                                   "عملية تحويل رصيد" ||
//                                               searchedOperationList[index]
//                                                   .printServiceDetailes![0]
//                                                   .value!
//                                                   .contains(
//                                                       "عملية تحويل رصيد من رصيد اجل لمندوب") ||
//                                               searchedOperationList[index]
//                                                       .printServiceDetailes![0]
//                                                       .value ==
//                                                   "عملية ايداع رصيد" ||
//                                               searchedOperationList[index]
//                                                   .printServiceDetailes![0]
//                                                   .value!
//                                                   .contains("مكن") ||
//                                               (widget.userCode.isNotEmpty &&
//                                                   widget.userCode != "0")
//                                           ? Navigator.push(
//                                               context,
//                                               MaterialPageRoute(
//                                                   builder: (context) =>
//                                                       CreditMovementsReportsTransferDetailsNew(
//                                                           searchedOperationList[
//                                                               index])))
//                                           : _getDetails(searchedOperationList[index].transactionId);
//                                 },
//                                 GeneralColor.appColor,
//                                 GeneralColor.white,
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           ),
//           // Expanded(child: child),
//         ],
//       ),
//     );
//   }
//
//   _getDetails(transactionId) {
//     PrintBody body = PrintBody(transactionNumber: transactionId);
//     Progress.show(context);
//     BlocProvider.of<ReportsCubit>(context).reportDetails(
//       context,
//       "V1",
//       body,
//     );
//   }
// }
