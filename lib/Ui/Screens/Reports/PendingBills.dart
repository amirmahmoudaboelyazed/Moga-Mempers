import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mogapayment/Cubit/ReportsCubit/ReportsCubit.dart';
import 'package:mogapayment/Model/Response/ReportsResponse/PendingBillsResponse.dart';
import 'package:mogapayment/Ui/Screens/Reports/ReportsCategory.dart';
import 'package:mogapayment/Ui/Widgets/Reports/PendingReportTile.dart';
import 'package:mogapayment/Ui/Utils/AppBarCustom.dart';
import 'package:mogapayment/Ui/Utils/NetworkErrorFullPage.dart';
import 'package:mogapayment/Ui/Utils/ProgressWidget.dart';
import 'package:mogapayment/Ui/Utils/UtilsFunctions.dart';
import 'package:mogapayment/Utils/Colors/GeneralColor.dart';
import 'package:mogapayment/Utils/Language/translation_strings.dart';

class PendingBills extends StatefulWidget {
  @override
  _PendingBills createState() => _PendingBills();
}

class _PendingBills extends State<PendingBills> {
  @override
  Widget build(BuildContext context) {
    MediaQueryData mediaQuery = MediaQuery.of(context);
    double marginTop = mediaQuery.padding.top;
    return Scaffold(
      backgroundColor: GeneralColor.wGrey,
      body: Column(
        children: [
          Container(
            margin: EdgeInsets.fromLTRB(0, marginTop, 0, 10),
            child: AppBarCustom(
              Translations.of(context)!.pendingBills,
              () {
                Navigator.pop(context);
              },
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              child: BlocProvider(
                create: (_) => ReportsCubit()..getPendingBills(context),
                child: BlocConsumer<ReportsCubit, ReportsState>(
                  listener: (context, state) {},
                  builder: (context, state) {
                    if (state is PendingBillsLoadState) {
                      return ProgressWidget();
                    } else if (state is PendingBillsSuccessState) {
                      return setBills(state.pendingBillsResponse.data!);
                    } else if (state is PendingBillsErrorState) {
                      UtilsFunctions.createToast(state.message);
                      return NetworkErrorFullPage();
                    } else {
                      return Container();
                    }
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
  setBills(List<Data> data) {
    return MediaQuery.removePadding(
      context: context,
      removeTop: true,
      child: ListView.builder(
        physics: const NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        itemCount: data.length,
        itemBuilder: (context, index) => PendingBillTile(data[index]),
      ),
    );
  }
}

