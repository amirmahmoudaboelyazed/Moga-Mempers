import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mogapayment/Model/Response/ReportsResponse/CreditMovementsReportResponse.dart';
import 'package:mogapayment/Ui/Utils/AppBarCustom.dart';
import 'package:mogapayment/Ui/Utils/RoundedButton.dart';
import 'package:mogapayment/Utils/Colors/GeneralColor.dart';
import 'package:mogapayment/Utils/Language/translation_strings.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:syncfusion_flutter_core/theme.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart';
import '../../../../Cubit/ReportsCubit/ReportsCubit.dart';
import '../../../../Model/Body/ReportsBody/PrintBody.dart';
import '../../../../Utils/Common.dart';
import '../../../../Utils/FontSizeFile.dart';
import '../../../Utils/Progress.dart';
import '../../../Utils/UtilsFunctions.dart';


class RePrintCardsReportResult extends StatefulWidget {
  List<CreditMovementData> data;

  String userCode;

  RePrintCardsReportResult(this.data, this.userCode);

  @override
  _CreditMovementsReportResult createState() =>
      _CreditMovementsReportResult(data);
}

class _CreditMovementsReportResult extends State<RePrintCardsReportResult> {
  List<CreditMovementData> data;
  TextEditingController phone = TextEditingController();
  List<CreditMovementData> list = [];
  List<CreditMovementData> searchedList = [];

  setData() {
    setState(() {
      list = data;
      searchedList = data;
    });
  }

  searchByPhone(String phone) {
    if (phone.isNotEmpty) {
      searchedList = list
          .where((item) => item.transactionId.toString().contains(phone))
          .toList();

      // log(searchedList.length.toString());
      // log(list.length.toString());

      // if (searchedList.isEmpty) {
      //   searchedList = list
      //       .where((item) =>
      //           "${item.userCode}".toLowerCase().contains(phone.toLowerCase()))
      //       .toList();
      // }
    } else {
      searchedList = list;
    }

    setState(() {});
  }

  _CreditMovementsReportResult(this.data);

  GlobalKey<ScaffoldState> scaffoldKey = GlobalKey();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    setData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: GeneralColor.white,
      body: SafeArea(
        child: Column(
          children: [
            AppBarCustom(
              "اعادة طباعة كروت",
              () {
                Navigator.pop(context);
              },
            ),
            Container(
              margin: const EdgeInsets.fromLTRB(10, 4, 10, 4),
              decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.all(Radius.circular(12))),
              child: TextField(
                  onChanged: (v) {
                    print(v);
                    searchByPhone(v);
                  },
                  controller: phone,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    contentPadding: EdgeInsets.only(
                        top: 10, right: 10, left: 2, bottom: 10),
                    hintText: "رقم العملية",
                    border: OutlineInputBorder(
                        borderSide: BorderSide(color: GeneralColor.appColor),
                        borderRadius:
                            const BorderRadius.all(Radius.circular(12))),
                  ),
                  textAlign: TextAlign.start,
                  style: const TextStyle(color: Colors.black)),
            ),
            Expanded(
                child: searchedList.isEmpty
                    ? Text("لا يوجد تقارير متاحه")
                    : MyHomePage(
                        data: searchedList,
                        userCode: widget.userCode,
                      ))
          ],
        ),
      ),
    );
  }
}

class MyHomePage extends StatefulWidget {
  List<CreditMovementData> data;
  String userCode;

  MyHomePage({Key? key, required this.data, required this.userCode})
      : super(key: key);

  @override
  MyHomePageState createState() => MyHomePageState();
}

class MyHomePageState extends State<MyHomePage> {
  late EmployeeDataSource _employeeDataSource;

  @override
  void initState() {
    super.initState();
    // print("here");
  }

  @override
  Widget build(BuildContext context) {
    _employeeDataSource = EmployeeDataSource(
        employees: widget.data, context: context, userCode: widget.userCode);
    return LayoutBuilder(
      builder: (context, constraints) {
        return Column(
          children: [
            SizedBox(
                height: constraints.maxHeight - 60,
                width: constraints.maxWidth,
                child: SfDataGridTheme(
                  data: SfDataGridThemeData(
                      gridLineColor: Colors.black, gridLineStrokeWidth: 1),
                  child: SfDataGrid(
                      gridLinesVisibility: GridLinesVisibility.both,
                      headerGridLinesVisibility: GridLinesVisibility.both,
                      rowsPerPage: 10,
                      rowHeight: 60,
                      source: _employeeDataSource,
                      columnWidthMode: ColumnWidthMode.fill,
                      columns: getColumns),
                )),
            SizedBox(
              height: 60,
              width: constraints.maxWidth,
              child: SfDataPager(
                pageCount: (widget.data.length / 10).ceilToDouble(),
                delegate: _employeeDataSource,
                direction: Axis.horizontal,
              ),
            )
          ],
        );
      },
    );
  }

  List<GridColumn> get getColumns {
    return <GridColumn>[
      GridColumn(
          columnName: 'data',
          width: 180,
          label: Container(
              color: GeneralColor.appColor,
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              alignment: Alignment.center,
              child: const Text(
                'البيانات',
                style:
                    TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              ))),
      GridColumn(
          columnName: 'value',
          label: Container(
              color: GeneralColor.appColor,
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              alignment: Alignment.center,
              child: const Text(
                'القيمة',
                style:
                    TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              ))),
      GridColumn(
          columnName: 'status',
          label: Container(
              color: GeneralColor.appColor,
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              alignment: Alignment.center,
              child: const Text(
                'الحالة',
                style:
                    TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                overflow: TextOverflow.ellipsis,
              ))),
      GridColumn(
          columnName: 'print',
          label: Container(
              color: GeneralColor.appColor,
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              alignment: Alignment.center,
              child: const Text(
                'طباعة',
                style:
                    TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                overflow: TextOverflow.ellipsis,
              ))),
    ];
  }
}

class EmployeeDataSource extends DataGridSource {
  EmployeeDataSource(
      {required List<CreditMovementData> employees,
      required BuildContext context,
      required String userCode}) {
    buildDataGridRows(employees, context, userCode);
  }

  List<DataGridRow> _employeeData = [];

  @override
  List<DataGridRow> get rows => _employeeData;

  void buildDataGridRows(
      List<CreditMovementData> employees, context, userCode) {
    _employeeData = employees
        .map<DataGridRow>((e) => DataGridRow(cells: [
              DataGridCell(
                  columnName: 'data',
                  value: InkWell(
                    onTap: () {
                      _getDetails(e.transactionId, context);
                    },
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        e.transactionStatus == "مرفوضه" ||
                                e.transactionStatus == "مسترجعه"
                            ? Row(
                                children: [
                                  Expanded(
                                    child: FittedBox(
                                      fit: BoxFit.scaleDown,
                                      child: Text(
                                          "${e.printServiceDetailes!.isEmpty ? "-" : e.ServiceName == null ? e.printServiceDetailes![0].value : e.ServiceName}",
                                          style: TextStyle(
                                              decoration:
                                                  TextDecoration.lineThrough,
                                              color: Colors.red)),
                                    ),
                                  ),
                                ],
                              )
                            : Row(
                                children: [
                                  Expanded(
                                    child: FittedBox(
                                      fit: BoxFit.scaleDown,
                                      child: Text(
                                        "${e.printServiceDetailes!.isEmpty ? "-" : e.ServiceName == null ? e.printServiceDetailes![0].value : e.ServiceName}",
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                        Text(
                          "${e.time!.substring(0, 5)} ${e.date}",
                          style: TextStyle(
                              color: e.transactionStatus == "مرفوضه" ||
                                      e.transactionStatus == "مسترجعه"
                                  ? Colors.red
                                  : Colors.black),
                        ),
                        Row(
                          children: [
                            Expanded(
                              child: Center(
                                child: Text( "${e.printServiceDetailes!.isEmpty ?e.transactionId :  e.printServiceDetailes!.length<3?e.transactionId : e.printServiceDetailes![2].value!.trim()}",
                                    style: TextStyle(
                                        color: e.transactionStatus == "مرفوضه" ||
                                                e.transactionStatus == "مسترجعه"
                                            ? Colors.red
                                            : Colors.black)),
                              ),
                            ),
                          ],
                        ),


                        // Row(
                        //   children: [
                        //     Expanded(
                        //       child: FittedBox(
                        //         fit: BoxFit.scaleDown,
                        //         child: Text( "${"الرصيد قبل : "}${e.netBefore}",
                        //             style: TextStyle(
                        //                 color: e.transactionStatus == "مرفوضه" ||
                        //                     e.transactionStatus == "مسترجعه"
                        //                     ? Colors.red
                        //                     : Colors.black)),
                        //       ),
                        //     ),
                        //   ],
                        // ),  Row(
                        //   children: [
                        //     Expanded(
                        //       child: FittedBox(
                        //         fit: BoxFit.scaleDown,
                        //         child: Text( "${"الرصيد بعد : "}${e.netAfter}",
                        //             style: TextStyle(
                        //
                        //                 color: e.transactionStatus == "مرفوضه" ||
                        //                     e.transactionStatus == "مسترجعه"
                        //                     ? Colors.red
                        //                     : Colors.black)),
                        //       ),
                        //     ),
                        //   ],
                        // ),





                      ],
                    ),
                  )),
              DataGridCell(
                  columnName: 'value',
                  value: InkWell(
                    onTap: () {
                      _getDetails(e.transactionId, context);
                    },
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: FittedBox(
                                fit: BoxFit.scaleDown,
                                child: Text(
                                  "${e.amountInServiceProvider}",
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(
                          height: 3,
                        ),
                        Center(
                          child: Container(
                            decoration: BoxDecoration(
                              color: GeneralColor.appColor,
                              borderRadius: BorderRadius.circular(5),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.only(
                                  left: 2, right: 2, top: 3, bottom: 3),
                              child: FittedBox(
                                fit: BoxFit.scaleDown,
                                child: Text(
                                  "${e.serviceCost}",
                                  style: TextStyle(color: Colors.white),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  )),
              DataGridCell(
                  columnName: 'status',
                  value: InkWell(
                    onTap: () {
                     _getDetails(e.transactionId, context);
                    },
                    child: Image.asset(
                      e.transactionStatus == "مرفوضه" ||
                              e.transactionStatus == "مسترجعه"
                          ? "assets/images/wrong.png"
                          : e.transactionStatus == "معلقه" ||
                                  e.transactionStatus == "قيدالفحص"
                              ? "assets/images/wait.png"
                              : "assets/images/correct.png",
                      width: 30,
                      height: 30,
                    ),
                  )),
              DataGridCell(
                  columnName: 'print',
                  value: InkWell(
                    onTap: () {
                      e.printServiceDetailes!.isEmpty
                          ? _canPrint(e.transactionId, context)
                          : e.printServiceDetailes![0].value ==
                                      "عملية تحويل رصيد" ||
                                  e.printServiceDetailes![0].value ==
                                      "عملية تخفيض رصيد" ||
                                  e.printServiceDetailes![0].value ==
                                      "عملية استرجاع رصيد" ||
                                  e.printServiceDetailes![0].value!.contains(
                                      "عملية تحويل رصيد من رصيد اجل لمندوب") ||
                                  e.printServiceDetailes![0].value ==
                                      "عملية ايداع رصيد" ||
                                  e.printServiceDetailes![0].value!
                                      .contains("مكن") ||
                                  e.transactionStatus == "مسترجعه" ||
                                  (userCode.isNotEmpty && userCode != "0")
                              ? UtilsFunctions.createToast(
                                  "غير مسموح بطباعة هذه العملية")
                              : _canPrint(e.transactionId, context);
                    },
                    child: Image.asset(
                      e.printServiceDetailes!.isEmpty
                          ? "assets/images/canPrint.png"
                          : e.printServiceDetailes![0].value ==
                                      "عملية تحويل رصيد" ||
                                  e.printServiceDetailes![0].value ==
                                      "عملية تخفيض رصيد" ||
                                  e.printServiceDetailes![0].value ==
                                      "عملية استرجاع رصيد" ||
                                  e.printServiceDetailes![0].value!.contains(
                                      "عملية تحويل رصيد من رصيد اجل لمندوب") ||
                                  e.printServiceDetailes![0].value ==
                                      "عملية ايداع رصيد" ||
                                  e.printServiceDetailes![0].value!
                                      .contains("مكن") ||
                                  e.transactionStatus == "مسترجعه" ||
                                  (userCode.isNotEmpty && userCode != "0") ||
                                  e.transactionStatus == "مرفوضه" ||
                                  e.transactionStatus == "مسترجعه" ||
                                  e.transactionStatus == "قيدالفحص"
                              ? "assets/images/cannotPrint.png"
                              : "assets/images/canPrint.png",
                      width: 30,
                      height: 30,
                    ),
                  )),
            ]))
        .toList();
  }

  _getDetails(transactionId, context) {
    PrintBody body = PrintBody(transactionNumber: transactionId);
    Progress.show(context);
    BlocProvider.of<ReportsCubit>(context).reportDetails(
      context,
      "V1",
      body,"اعادة طباعة كروت"
    );
  }

  _canPrint(transactionId, context) {
    PrintBody body = PrintBody(transactionNumber: transactionId);
    Progress.showPrint(context);
    BlocProvider.of<ReportsCubit>(context).printDetails(
      context,
      "V1",
      body,
    );
  }

  @override
  DataGridRowAdapter buildRow(DataGridRow row) {
    return DataGridRowAdapter(
        cells: row.getCells().map<Widget>((e) {
      return Container(
        alignment: Alignment.center,
        padding: const EdgeInsets.symmetric(horizontal: 8.0),
        child: e.value,
      );
    }).toList());
  }
}
