import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart';
import 'package:syncfusion_flutter_core/theme.dart';

import '../../../Cubit/HomeCubit/HomeCubit.dart';
import '../../../Cubit/ServicesCubit/ServicesCubit.dart';
import '../../../Datebase/Entity/Service.dart';
import '../../../Utils/Colors/GeneralColor.dart';
import '../../../Utils/Language/translation_strings.dart';
import '../../Utils/AppBarCustom.dart';
import '../../Utils/NetworkErrorFullPage.dart';
import '../../Utils/ProgressWidget.dart';
import '../../Utils/RoundedButton.dart';
import '../../Utils/UtilsFunctions.dart';
import '../../Widgets/Services/FavouriteTile.dart';

class SearchByService extends StatefulWidget {
  @override
  _SearchByService createState() => _SearchByService();
}

class _SearchByService extends State<SearchByService> {
  TextEditingController serviceCode = TextEditingController();

  @override
  Widget build(BuildContext context) {
    double marginTop = MediaQuery.of(context).padding.top;
    double aspectRatio = 0.75;
    if (MediaQuery.of(context).size.height < 500) {
      aspectRatio = 0.45;
    }
    return Scaffold(
      backgroundColor: GeneralColor.white,
      body: Column(
        children: [
          Container(
            margin: EdgeInsets.fromLTRB(0, marginTop, 0, 10),
            child: AppBarCustom(
              Translations.of(context)!.payByServiceAndFawry,
              () {
                Navigator.pop(context);
              },
            ),
          ),
          Expanded(
            child: BlocProvider(
              create: (_) => HomeCubit()..getAllServices(context, ""),
              child: BlocConsumer<HomeCubit, HomeState>(
                listener: (context, state) {},
                builder: (context, state) {
                  HomeCubit homeCubit = HomeCubit.get(context);
                  return Container(
                      margin: const EdgeInsets.fromLTRB(5, 0, 5, 0),
                      child: MediaQuery.removePadding(
                        context: context,
                        removeTop: true,
                        child: Padding(
                          padding: const EdgeInsets.only(
                              left: 10, right: 10, top: 10, bottom: 10),
                          child: Column(
                            children: [
                              Container(
                                margin: const EdgeInsets.fromLTRB(10, 4, 10, 4),
                                decoration: const BoxDecoration(
                                    color: Colors.white,
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(12))),
                                child: TextField(
                                    onChanged: (v) {
                                      print(v);
                                      v == ""
                                          ? homeCubit.getAllServices(
                                              context, "")
                                          : null;
                                    },
                                    controller: serviceCode,
                                    keyboardType: TextInputType.text,
                                    decoration: InputDecoration(
                                      hintText:
                                          "${Translations.of(context)!.searchLabel}",
                                      border: OutlineInputBorder(
                                          borderSide: BorderSide(
                                              color: GeneralColor.appColor),
                                          borderRadius: const BorderRadius.all(
                                              Radius.circular(12))),
                                    ),
                                    textAlign: TextAlign.start,
                                    style:
                                        const TextStyle(color: Colors.black)),
                              ),
                              Container(
                                margin:
                                    const EdgeInsets.fromLTRB(10, 20, 10, 0),
                                child: RoundedButton(
                                    Translations.of(context)!.search, () {
                                  if (serviceCode.text.isEmpty) {
                                    UtilsFunctions.createToast(
                                        "ادخل اسم/كود الخدمة او كود فوري....");
                                  } else {
                                    homeCubit.getAllServices(
                                        context, serviceCode.text);
                                  }
                                }, GeneralColor.appColor, GeneralColor.white),
                              ),
                              SizedBox(
                                height: 10,
                              ),
                              state is FavouritesLoadState
                                  ? Center(
                                      child: CircularProgressIndicator(
                                        color: GeneralColor.appColor,
                                      ),
                                    )
                                  : homeCubit.searchedList.isEmpty
                                      ? Center(
                                          child: Text("لا يوجد خدمات متاحة"),
                                        )
                                      : Expanded(
                                          child: MyHomePage(
                                            data: homeCubit.searchedList,
                                            userCode: '',
                                          ),

                                          // child: Padding(
                                          //   padding: const EdgeInsets.only(
                                          //       top: 20, right: 0, left: 0),
                                          //   child: ListView.builder(
                                          //     shrinkWrap: true,
                                          //     itemCount: homeCubit.searchedList.length,
                                          //     itemBuilder: (context, index) =>
                                          //         FavouriteTile(
                                          //             homeCubit.searchedList[index]),
                                          //   ),
                                          // ),
                                        ),
                            ],
                          ),
                        ),
                      ));
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

// setServices(List<Service> list) {
//   double aspectRatio = 0.75;
//   if (MediaQuery.of(context).size.height < 500) {
//     aspectRatio = 0.45;
//   }
//   return Container(
//       margin: const EdgeInsets.fromLTRB(5, 0, 5, 0),
//       child: MediaQuery.removePadding(
//         context: context,
//         removeTop: true,
//         child: Padding(
//           padding:
//               const EdgeInsets.only(left: 10, right: 10, top: 10, bottom: 50),
//           child: Column(
//             children: [
//               Container(
//                 margin: const EdgeInsets.fromLTRB(10, 4, 10, 4),
//                 decoration: const BoxDecoration(
//                     color: Colors.white,
//                     borderRadius: BorderRadius.all(Radius.circular(12))),
//                 child: TextField(
//                     onChanged: (v) {
//                       print(v);
//                       searchByMerchant(v);
//                     },
//                     controller: serviceCode,
//                     decoration: InputDecoration(
//                       hintText: Translations.of(context)!.merchantName,
//                       border: OutlineInputBorder(
//                           borderSide:
//                               BorderSide(color: GeneralColor.appColor),
//                           borderRadius:
//                               const BorderRadius.all(Radius.circular(12))),
//                     ),
//                     textAlign: TextAlign.start,
//                     style: const TextStyle(color: Colors.black)),
//               ),
//               GridView.builder(
//                 shrinkWrap: true,
//                 gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//                     crossAxisCount: 3,
//                     crossAxisSpacing: 5,
//                     mainAxisExtent: 150,
//                     mainAxisSpacing: 5),
//                 physics: const NeverScrollableScrollPhysics(),
//                 itemCount: list.length,
//                 itemBuilder: (context, index) => FavouriteTile(list[index]),
//               ),
//             ],
//           ),
//         ),
//       ));
//
//   //   Container(
//   //   margin: const EdgeInsets.fromLTRB(10, 5, 10, 10),
//   //   child: MediaQuery.removePadding(
//   //     context: context,
//   //     removeTop: true,
//   //     child: ListView.builder(
//   //       physics: const NeverScrollableScrollPhysics(),
//   //       shrinkWrap: true,
//   //       itemCount: list.length,
//   //       itemBuilder: (context, index) => FavouriteTile(list[index]),
//   //     ),
//   //   ),
//   // );
// }
}

class MyHomePage extends StatefulWidget {
  List<Service> data;
  String userCode;

  MyHomePage({Key? key, required this.data, required this.userCode})
      : super(key: key);

  @override
  MyHomePageState createState() => MyHomePageState();
}

List<Employee> paginatedDataSource = [];

class MyHomePageState extends State<MyHomePage> {
  late EmployeeDataSource _employeeDataSource;

  @override
  void initState() {
    super.initState();
    _employeeDataSource = EmployeeDataSource(
        employees: widget.data, context: context, userCode: widget.userCode);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          return Column(
            children: [
              SizedBox(
                  height: constraints.maxHeight - 10,
                  width: constraints.maxWidth,
                  child: SfDataGridTheme(
                    data: SfDataGridThemeData(
                        gridLineColor: Colors.black, gridLineStrokeWidth: 1),
                    child: SfDataGrid(
                        gridLinesVisibility: GridLinesVisibility.both,
                        headerGridLinesVisibility: GridLinesVisibility.both,
                        // rowsPerPage: 10,
                        source: _employeeDataSource,
                        columnWidthMode: ColumnWidthMode.fill,
                        columns: getColumns),
                  )),
              // SizedBox(
              //   height: 60,
              //   width: constraints.maxWidth,
              //   child: SfDataPager(
              //     pageCount: widget.data.length.ceilToDouble(),
              //     delegate: _employeeDataSource,
              //     direction: Axis.horizontal,
              //   ),
              // )
            ],
          );
        },
      ),
    );
  }

  List<GridColumn> get getColumns {
    return <GridColumn>[
      GridColumn(
          columnName: 'data',
          width: 50,
          label: Container(
              color: GeneralColor.black,
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              alignment: Alignment.center,
              child: const Text(
                '#',
                style:
                    TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              ))),
      GridColumn(
          columnName: 'value',
          label: Container(
              color: GeneralColor.black,
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              alignment: Alignment.center,
              child: const Text(
                'الخدمة',
                style:
                    TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              ))),
    ];
  }
}

class EmployeeDataSource extends DataGridSource {
  EmployeeDataSource(
      {required List<Service> employees,
      required BuildContext context,
      required String userCode}) {
    buildDataGridRows(employees, context, userCode);
  }

  List<DataGridRow> _employeeData = [];

  @override
  List<DataGridRow> get rows => _employeeData;

  void buildDataGridRows(List<Service> employees, context, userCode) {
    int i = 1;
    _employeeData = employees
        .map<DataGridRow>((e) => DataGridRow(cells: [
              DataGridCell(
                  columnName: 'data',
                  value: InkWell(
                    onTap: () {
                      BlocProvider.of<ServicesCubit>(context).checkDirectPay(
                          e.id.toString(),
                          e.nameAr,
                          e.currentServiceProviderId.toString(),
                          "",
                          "",
                          "",
                          "",
                          e.paymentType,
                          context,
                          e.ExceptionCase,
                          e.ServiceVersion,
                          e.fieldsAutoUpdateEnabled,
                      );
                    },
                    child: Row(
                      children: [
                        Expanded(
                            child: Text(
                          "${i++}",
                          textAlign: TextAlign.center,
                        )),
                      ],
                    ),
                  )),
              DataGridCell(
                  columnName: 'value',
                  value: InkWell(
                    onTap: () {
                      BlocProvider.of<ServicesCubit>(context).checkDirectPay(
                          e.id.toString(),
                          e.nameAr,
                          e.currentServiceProviderId.toString(),
                          "",
                          "",
                          "",
                          "",
                          e.paymentType,
                          context,
                          e.ExceptionCase,
                          e.ServiceVersion,
                        e.fieldsAutoUpdateEnabled,);
                    },
                    child: Row(
                      children: [
                        Expanded(
                            child: Text(
                          e.nameAr.toString(),
                          textAlign: TextAlign.center,
                        )),
                      ],
                    ),
                  )),
            ]))
        .toList();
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

class Employee {
  Employee(this.id, this.name, this.designation, this.salary);

  final int id;
  final String name;
  final String designation;
  final int salary;
}
