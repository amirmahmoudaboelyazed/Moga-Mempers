import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:syncfusion_flutter_core/theme.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart';

import '../../../Cubit/HomeCubit/HomeCubit.dart';
import '../../../Cubit/ServicesCubit/ServicesCubit.dart';
import '../../../Datebase/Entity/Service.dart';
import '../../../Utils/Colors/GeneralColor.dart';
import '../../../Utils/Language/translation_strings.dart';
import '../../Utils/AppBarCustom.dart';
import '../../Utils/RoundedButton.dart';
import '../../Utils/UtilsFunctions.dart';

class SearchByService extends StatefulWidget {
  @override
  _SearchByService createState() => _SearchByService();
}

class _SearchByService extends State<SearchByService> {
  TextEditingController serviceCode = TextEditingController();

  bool isSearching = false;
  String lastSearchKey = "";

  @override
  Widget build(BuildContext context) {
    double marginTop = MediaQuery.of(context).padding.top;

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

                  return Padding(
                    padding: const EdgeInsets.all(10),
                    child: Column(
                      children: [
                        /// 🔍 Search field
                        Container(
                          margin: const EdgeInsets.symmetric(vertical: 4),
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            borderRadius:
                            BorderRadius.all(Radius.circular(12)),
                          ),
                          child: TextField(
                            controller: serviceCode,
                            keyboardType: TextInputType.text,
                            decoration: InputDecoration(
                              hintText: Translations.of(context)!.searchLabel,
                              border: OutlineInputBorder(
                                borderSide: BorderSide(
                                    color: GeneralColor.appColor),
                                borderRadius:
                                BorderRadius.all(Radius.circular(12)),
                              ),
                            ),
                            onChanged: (v) {
                              if (v.isEmpty) {
                                isSearching = false;
                                homeCubit.getAllServices(context, "");
                                setState(() {});
                              }
                            },
                          ),
                        ),

                        /// 🔎 Search button
                        Container(
                          margin: const EdgeInsets.only(top: 15),
                          child: RoundedButton(
                            Translations.of(context)!.search,
                                () {
                              if (serviceCode.text.isEmpty) {
                                UtilsFunctions.createToast(
                                    "ادخل اسم/كود الخدمة او كود فوري....");
                                return;
                              }

                              setState(() {
                                isSearching = true;
                                lastSearchKey = serviceCode.text;
                              });

                              homeCubit.getAllServices(
                                  context, serviceCode.text);
                            },
                            GeneralColor.appColor,
                            GeneralColor.white,
                          ),
                        ),

                        const SizedBox(height: 15),

                        /// ⏳ Loading
                        if (state is FavouritesLoadState)
                          CircularProgressIndicator(
                            color: GeneralColor.appColor,
                          )

                        /// ❌ Not found + Download button
                        else if (isSearching &&
                            homeCubit.searchedList.isEmpty)
                          Column(
                            children: [
                              const Text("لا يوجد خدمات متاحة"),
                              const SizedBox(height: 10),
                              RoundedButton(
                                "تحميل الخدمة",
                                    () {
                                  _downloadService(context);
                                },
                                GeneralColor.appColor,
                                GeneralColor.white,
                              ),
                            ],
                          )

                        /// ❌ Empty (initial)
                        else if (homeCubit.searchedList.isEmpty)
                            const Text("لا يوجد خدمات متاحة")

                          /// ✅ Result list
                          else
                            Expanded(
                              child: MyHomePage(
                                data: homeCubit.searchedList,
                                userCode: '',
                              ),
                            ),
                      ],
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

  /// ⬇ Download service from API
  void _downloadService(BuildContext context) {
    HomeCubit homeCubit = HomeCubit.get(context);

    homeCubit.downloadServiceFromApi(
      context: context,
      searchKey: lastSearchKey,
      onSuccess: () {
        UtilsFunctions.createToast("تم تحميل الخدمة بنجاح");

        isSearching = false;
        serviceCode.clear();

        homeCubit.getAllServices(context, "");
        setState(() {});
      },
      onError: (msg) {
        UtilsFunctions.createToast(msg ?? "فشل تحميل الخدمة");
      },
    );

  }
}

/* ================== DataGrid ================== */

class MyHomePage extends StatefulWidget {
  final List<Service> data;
  final String userCode;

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
    _employeeDataSource = EmployeeDataSource(
      employees: widget.data,
      context: context,
      userCode: widget.userCode,
    );
  }

  @override
  Widget build(BuildContext context) {
    return SfDataGridTheme(
      data: SfDataGridThemeData(
        gridLineColor: Colors.black,
        gridLineStrokeWidth: 1,
      ),
      child: SfDataGrid(
        gridLinesVisibility: GridLinesVisibility.both,
        headerGridLinesVisibility: GridLinesVisibility.both,
        source: _employeeDataSource,
        columnWidthMode: ColumnWidthMode.fill,
        columns: getColumns,
      ),
    );
  }

  List<GridColumn> get getColumns => [
    GridColumn(
      columnName: 'data',
      width: 50,
      label: _header('#'),
    ),
    GridColumn(
      columnName: 'value',
      label: _header('الخدمة'),
    ),
  ];

  Widget _header(String text) {
    return Container(
      color: GeneralColor.black,
      alignment: Alignment.center,
      child: Text(
        text,
        style:
        const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
      ),
    );
  }
}

class EmployeeDataSource extends DataGridSource {
  List<DataGridRow> _rows = [];

  EmployeeDataSource({
    required List<Service> employees,
    required BuildContext context,
    required String userCode,
  }) {
    int i = 1;
    _rows = employees.map((e) {
      return DataGridRow(cells: [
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
                e.fieldsAutoUpdateEnabled,e.ExceptionCase,
                  e.isNFCService

              );
            },
            child: Text("${i++}", textAlign: TextAlign.center),
          ),
        ),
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
                e.fieldsAutoUpdateEnabled,e.ExceptionCase,
                  e.isNFCService

              );
            },
            child: Text(e.nameAr, textAlign: TextAlign.center),
          ),
        ),
      ]);
    }).toList();
  }

  @override
  List<DataGridRow> get rows => _rows;

  @override
  DataGridRowAdapter buildRow(DataGridRow row) {
    return DataGridRowAdapter(
      cells: row.getCells().map((e) {
        return Container(
          alignment: Alignment.center,
          child: e.value,
        );
      }).toList(),
    );
  }
}
