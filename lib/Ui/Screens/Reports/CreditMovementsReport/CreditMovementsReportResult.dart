import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mogapayment/Model/Response/ReportsResponse/CreditMovementsReportResponse.dart';
import 'package:mogapayment/Ui/Utils/AppBarCustom.dart';
import 'package:mogapayment/Ui/Utils/RoundedButton.dart';
import 'package:mogapayment/Utils/Colors/GeneralColor.dart';
import 'package:mogapayment/Utils/Language/translation_strings.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../Cubit/ReportsCubit/ReportsCubit.dart';
import '../../../../Model/Body/ReportsBody/PrintBody.dart';
import '../../../../Utils/Common.dart';
import '../../../../Utils/FontSizeFile.dart';
import '../../../Utils/Progress.dart';
import 'CreditMovementsReportsTransferDetails.dart';

class CreditMovementsReportResult extends StatefulWidget {
  List<CreditMovementData> data;
  String userCode;

  CreditMovementsReportResult(this.data, this.userCode);

  @override
  _CreditMovementsReportResult createState() =>
      _CreditMovementsReportResult(data);
}

class _CreditMovementsReportResult extends State<CreditMovementsReportResult> {
  List<CreditMovementData> data;

  _CreditMovementsReportResult(this.data);

  TextEditingController transactionIdController = TextEditingController();

  List<CreditMovementData> operationIDList = [];
  List<CreditMovementData> searchedOperationList = [];
  List<CreditMovementData> visibleList = [];

  final ScrollController _scrollController = ScrollController();

  int pageSize = 10;
  int currentMax = 10;

  Timer? _debounce;
  bool reportsDisplay=false;

  @override
  void initState()  {
    super.initState();
    setData();
    _scrollController.addListener(_scrollListener);
    _initPrefs(); // 👈 استدعاء async method
  }
  Future<void> _initPrefs() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    reportsDisplay =
        prefs.getBool(Common.ReportsDisplay) ?? false;

    setState(() {}); // 👈 عشان تعمل rebuild بعد ما البيانات تيجي
  }
  setData() {
    operationIDList = data;
    searchedOperationList = data;

    visibleList = searchedOperationList.take(pageSize).toList();
    currentMax = pageSize;

    setState(() {});
  }

  void _scrollListener() {
    if (_scrollController.position.pixels ==
        _scrollController.position.maxScrollExtent) {
      loadMore();
    }
  }

  void loadMore() {
    if (currentMax >= searchedOperationList.length) return;

    currentMax += pageSize;

    visibleList = searchedOperationList.take(currentMax).toList();

    setState(() {});
  }

  searchByTransactionId(String transactionId) {
    if (transactionId.isEmpty) {
      searchedOperationList = operationIDList;
    } else {
      searchedOperationList = operationIDList
          .where((item) =>
      "${item.transactionId}".contains(transactionId) ||
          "${item.phoneNumber}".contains(transactionId))
          .toList();
    }

    visibleList = searchedOperationList.take(pageSize).toList();
    currentMax = pageSize;

    setState(() {});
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
              Translations.of(context)!.transactionsReports,
                  () {
                Navigator.pop(context);
              },
            ),
          ),

          /// SEARCH
          Container(
            margin: const EdgeInsets.fromLTRB(10, 4, 10, 4),
            decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.all(Radius.circular(12))),
            child: TextField(
              onChanged: (v) {
                if (_debounce?.isActive ?? false) _debounce!.cancel();

                _debounce = Timer(const Duration(milliseconds: 500), () {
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
              style: const TextStyle(color: Colors.black),
            ),
          ),

          /// LIST
          Expanded(
            child: Container(
              margin: const EdgeInsets.fromLTRB(15, 0, 15, 0),
              child: ListView.builder(
                controller: _scrollController,
                reverse: reportsDisplay,
                physics: const ClampingScrollPhysics(),
                itemCount: visibleList.length,
                itemBuilder: (context, index) {
                  final item = visibleList[index];

                  return Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                    margin: const EdgeInsets.fromLTRB(0, 10, 0, 5),
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      child: Column(
                        children: [
                          _rowItem(
                              screenWidth,
                              Translations.of(context)!.serviceName,
                              item.printServiceDetailes!.isEmpty
                                  ? "-"
                                  : item.serviceName ??
                                  item.printServiceDetailes![0].value ??
                                  ""),

                          _rowItem(screenWidth,
                              Translations.of(context)!.operationID,
                              item.transactionId.toString()),

                          _rowItem(
                              screenWidth,
                              Translations.of(context)!.date,
                              "${item.time!} ${item.date!}"),

                          _rowItem(screenWidth,
                              Translations.of(context)!.balanceBefore,
                              item.netBefore.toString()),

                          _rowItem(screenWidth,
                              Translations.of(context)!.amount,
                              "${item.amountInServiceProvider!}"),

                          _rowItem(screenWidth,
                              Translations.of(context)!.commission,
                              item.serviceCost.toString()),

                          _rowItem(screenWidth,
                              Translations.of(context)!.totalAmount,
                              item.amount.toString()),

                          _rowItem(screenWidth,
                              Translations.of(context)!.balanceAfter,
                              item.netAfter.toString()),

                          const SizedBox(height: 10),

                          SizedBox(
                            width: screenWidth,
                            child: RoundedButton(
                              Translations.of(context)!.details,
                                  () {
                                item.printServiceDetailes!.isEmpty
                                    ? _getDetails(item.transactionId)
                                    : item.printServiceDetailes![0].value ==
                                    "عملية تحويل رصيد" ||
                                    item.printServiceDetailes![0].value!
                                        .contains(
                                        "عملية تحويل رصيد من رصيد اجل لمندوب") ||
                                    item.printServiceDetailes![0].value ==
                                        "عملية ايداع رصيد" ||
                                    item.printServiceDetailes![0].value!
                                        .contains("مكن") ||
                                    (widget.userCode.isNotEmpty &&
                                        widget.userCode != "0")
                                    ? Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) =>
                                            CreditMovementsReportTransferDetails(
                                                item)))
                                    : _getDetails(item.transactionId);
                              },
                              GeneralColor.appColor,
                              GeneralColor.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _rowItem(double screenWidth, String title, String value) {
    return Container(
      margin: const EdgeInsets.fromLTRB(0, 0, 0, 5),
      child: Row(
        children: [
          SizedBox(
            width: (screenWidth / 2) - 40,
            child: Text(
              title,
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
          ),
          SizedBox(
            width: (screenWidth / 2) - 40,
            child: Text(
              value,
              style: TextStyle(
                color: GeneralColor.greyText,
                fontSize: FontSizeFile.xs_size,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }

  _getDetails(transactionId) {
    PrintBody body = PrintBody(transactionNumber: transactionId);

    Progress.show(context);

    BlocProvider.of<ReportsCubit>(context).reportDetails(
      context,
      "V1",
      body,
    );
  }
}

/*class CreditMovementsReportResult extends StatefulWidget {
  List<CreditMovementData> data;
  String userCode;

  CreditMovementsReportResult(this.data, this.userCode);

  @override
  _CreditMovementsReportResult createState() =>
      _CreditMovementsReportResult(data);
}

class _CreditMovementsReportResult extends State<CreditMovementsReportResult> {
  List<CreditMovementData> data;

  _CreditMovementsReportResult(this.data);

  TextEditingController transactionIdController = TextEditingController();
  List<CreditMovementData> operationIDList = [];
  List<CreditMovementData> searchedOperationList = [];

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

      // if(transactionId.isNotEmpty){
      //   searchedOperationList = operationIDList.where((item) => "${item.transactionId}".contains(transactionId)||"${item.phoneNumber}".contains(transactionId)).toList() ;
      // }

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
              Translations.of(context)!.transactionsReports,
              () {
                Navigator.pop(context);
              },
            ),
          ),
          Container(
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
          ),

          Expanded(
            child: Container(
              margin: const EdgeInsets.fromLTRB(15, 0, 15, 0),
              child: MediaQuery.removePadding(
                context: context,
                removeTop: true,
                child: ListView.builder(
                  reverse: true,
                  physics: const ClampingScrollPhysics(),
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
                                    Translations.of(context)!.serviceName,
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
                                    searchedOperationList[index].printServiceDetailes!.isEmpty?"-":   searchedOperationList[index].serviceName??searchedOperationList[index].printServiceDetailes![0].value??"",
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
                                    Translations.of(context)!.operationID,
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
                                    searchedOperationList[index].transactionId.toString(),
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
                                Container(
                                  width: (screenWidth / 2) - 40,
                                  child: Text(
                                    "${searchedOperationList[index].time!} ${searchedOperationList[index].date!}",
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
                                    Translations.of(context)!.balanceBefore,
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
                                    searchedOperationList[index].netBefore.toString(),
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
                                Container(
                                  width: (screenWidth / 2) - 40,
                                  child: Text(
                                    "${searchedOperationList[index].amountInServiceProvider!}",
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
                                    Translations.of(context)!.commission,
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
                                    searchedOperationList[index].serviceCost.toString(),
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
                                    Translations.of(context)!.totalAmount,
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
                                    searchedOperationList[index].amount.toString(),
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
                                Container(
                                  width: (screenWidth / 2) - 40,
                                  child: Text(
                                    Translations.of(context)!.balanceAfter,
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
                                    searchedOperationList[index].netAfter.toString(),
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
                                    searchedOperationList[index].printServiceDetailes!.isEmpty? _getDetails(searchedOperationList[index].transactionId) : searchedOperationList[index].printServiceDetailes![0].value == "عملية تحويل رصيد" ||
                                        searchedOperationList[index].printServiceDetailes![0].value!.contains(
                                        "عملية تحويل رصيد من رصيد اجل لمندوب") ||
                                        searchedOperationList[index].printServiceDetailes![0].value ==
                                        "عملية ايداع رصيد" ||
                                        searchedOperationList[index].printServiceDetailes![0].value!.contains("مكن") ||
                                    (widget.userCode.isNotEmpty && widget.userCode != "0")
                                    ? Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) =>
                                            CreditMovementsReportTransferDetails(searchedOperationList[index])))
                                    : _getDetails(searchedOperationList[index].transactionId);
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
          // Expanded(child: child),
        ],
      ),
    );
  }
  _getDetails(transactionId) {
    PrintBody body = PrintBody(transactionNumber: transactionId);
    Progress.show(context);
    BlocProvider.of<ReportsCubit>(context).reportDetails(
      context,
      "V1",
      body,

    );
  }
}*/
