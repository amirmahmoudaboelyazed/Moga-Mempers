import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:skycash/Cubit/HomeCubit/HomeCubit.dart';
import 'package:skycash/Model/General/MainCategory.dart';
import 'package:skycash/Ui/Screens/Authoriation/Login.dart';
import 'package:skycash/Ui/Screens/Reports/BillsReports/BillsReports.dart';
import 'package:skycash/Ui/Screens/Reports/CreditMovementsReport/CreditMovementsReport.dart';
import 'package:skycash/Ui/Screens/Reports/DailyCredit/DailyCredits.dart';
import 'package:skycash/Ui/Screens/Reports/PendingBills.dart';
import 'package:skycash/Ui/Screens/Reports/ReportsCategory.dart';
import 'package:skycash/Ui/Screens/SellersServices/CreateNewAgentUnderAgent.dart';
import 'package:skycash/Ui/Screens/SellersServices/SellersServicesCategory.dart';
import 'package:skycash/Ui/Screens/Settings/ChangeLanguage.dart';
import 'package:skycash/Ui/Screens/Settings/ChangePassword.dart';
import 'package:skycash/Ui/Screens/Settings/PrinterSettings.dart';
import 'package:skycash/Ui/Utils/Progress.dart';
import 'package:skycash/Utils/Common.dart';
import 'package:skycash/Utils/Language/translation_strings.dart';

import 'package:skycash/Utils/Colors/GeneralColor.dart';
import 'package:skycash/Utils/FontSizeFile.dart';
import 'package:skycash/Ui/Screens/Services/Categories.dart';

import '../../Screens/Reports/DetailedReport/DetailedReport.dart';

class MainCategoryTile extends StatefulWidget {
  MainCategory mainCategory;

  MainCategoryTile(this.mainCategory);

  @override
  _MainCategoryTile createState() => _MainCategoryTile(mainCategory);
}

class _MainCategoryTile extends State<MainCategoryTile> {
  MainCategory mainCategory;

  _MainCategoryTile(this.mainCategory);

  @override
  Widget build(BuildContext context) {
    return InkWell(
        child: Container(
            decoration: BoxDecoration(
              border: Border.all(width: 2, color: GeneralColor.appColor),
              borderRadius: BorderRadius.circular(15.0),
            ),
            margin: const EdgeInsets.fromLTRB(5, 10, 5, 5),
            child: Container(
              padding: const EdgeInsets.fromLTRB(0, 5, 0, 5),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    margin: const EdgeInsets.fromLTRB(0, 10, 0, 5),
                    child: Center(
                      child: Image.asset(
                        mainCategory.img!,
                        height: 50.0,
                        width: 50.0,
                      ),
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.fromLTRB(5, 0, 5, 5),
                    child: Text(
                      mainCategory.name!,
                      textAlign: TextAlign.center,
                      overflow: TextOverflow.visible,
                      style: TextStyle(
                          color: GeneralColor.appColor,
                          fontSize: FontSizeFile.xs_size,
                          fontWeight: FontWeight.w700),
                    ),
                  ),
                ],
              ),
            )),
        onTap: () {
          onTap(mainCategory.name!);
        });
  }

  onTap(String name) {
    if (name == Translations.of(context)!.services) {
      Navigator.push(
          context, MaterialPageRoute(builder: (context) => Categories()));
    } else if (name == Translations.of(context)!.reports) {
      Navigator.push(
          context, MaterialPageRoute(builder: (context) => ReportsCategory()));
    } else if (name == Translations.of(context)!.sellersServices) {
      Navigator.push(context,
          MaterialPageRoute(builder: (context) => SellersServicesCategory()));
    } else if (name == Translations.of(context)!.logout) {
      Common.logout();
      Navigator.push(context, MaterialPageRoute(builder: (context) => Login()));
    } else if (name == Translations.of(context)!.transactionsReports) {
      Navigator.push(context,
          MaterialPageRoute(builder: (context) => CreditMovementsReport()));
    } else if (name == Translations.of(context)!.billsReports) {
      Navigator.push(
          context, MaterialPageRoute(builder: (context) => BillsReports()));
    } else if (name == Translations.of(context)!.pendingBills) {
      Navigator.push(
          context, MaterialPageRoute(builder: (context) => PendingBills()));
    } else if (name == Translations.of(context)!.changeLang) {
      moveToLanguageSettings();
    } else if (name == Translations.of(context)!.printerSettings) {
      moveToPrinterSettings();
    } else if (name == Translations.of(context)!.changePass) {
      Navigator.push(
          context, MaterialPageRoute(builder: (context) => ChangePassword()));
    } else if (name == Translations.of(context)!.updateApp) {
      Progress.show(context);
      BlocProvider.of<HomeCubit>(context).getServices(context);
    }else if (name == Translations.of(context)!.dailyCredit) {
      Navigator.push(
          context, MaterialPageRoute(builder: (context) => DailyCredit()));
    }else if (name == Translations.of(context)!.detailedReport) {
      Navigator.push(
          context, MaterialPageRoute(builder: (context) => DetailedReport()));
    }else if (name == Translations.of(context)!.createNewAcc) {
      Navigator.push(
          context, MaterialPageRoute(builder: (context) => CreateNewAgentUnderAgent()));
    }
  }

  moveToPrinterSettings() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String printer = prefs.getString(Common.PrinterType) ?? "bluetooth";
    Navigator.push(context,
        MaterialPageRoute(builder: (context) => PrinterSettings(printer)));
  }

  moveToLanguageSettings() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String printer = prefs.getString(Common.LANGUAGE) ?? "ar";
    Navigator.push(context,
        MaterialPageRoute(builder: (context) => ChangeLanguage(printer)));
  }
}
