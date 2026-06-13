import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mogapayment/Ui/Screens/Home/Home.dart';
import 'package:mogapayment/Ui/Screens/Services/Favourite.dart';
import 'package:mogapayment/Ui/Screens/Services/ProvidersForCashMerchants.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:mogapayment/Model/Response/HomeResponse/BalanceResponse.dart'
as c3;
import '../../../Cubit/HomeCubit/HomeCubit.dart';
import '../../../Model/General/MainCategory.dart';
import '../../../Repositry/HomeRepositry.dart';
import '../../../Utils/Colors/GeneralColor.dart';
import '../../../Utils/Common.dart';
import '../../../Utils/FontSizeFile.dart';
import '../../../Utils/Language/translation_strings.dart';
import '../../Screens/Authoriation/Login.dart';
import '../../Screens/Reports/BillsReports/BillsReports.dart';
import '../../Screens/Reports/CreditMovementsReport/CreditMovementsReport.dart';
import '../../Screens/Reports/DailyCredit/DailyCredits.dart';
import '../../Screens/Reports/DetailedReport/DetailedReport.dart';
import '../../Screens/Reports/PendingBills.dart';
import '../../Screens/Reports/PrintByID.dart';
import '../../Screens/Reports/RePrintCardsReport/RePrintCardsReport.dart';
import '../../Screens/Reports/ReportsCategory.dart';
import '../../Screens/SellersServices/Agents/CreateNewAgentUnderAgent.dart';
import '../../Screens/SellersServices/CreditTransfer/CreditTransfer.dart';
import '../../Screens/SellersServices/CreditTransfer/CreditTransferCategory.dart';
import '../../Screens/SellersServices/Merchant/followMerchantBalances.dart';
import '../../Screens/SellersServices/Merchant/marchantList.dart';
import '../../Screens/SellersServices/SellersServicesCategory.dart';
import '../../Screens/Services/SearchByService.dart';
import '../../Screens/Settings/ChangeLanguage.dart';
import '../../Screens/Settings/ChangePassword.dart';
import '../../Screens/Settings/PrinterSettings.dart';
import '../../Utils/Progress.dart';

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
        child: Directionality(
          textDirection: TextDirection.rtl, // For RTL languages like Arabic
          child: Container(
              width: MediaQuery.of(context).size.width * .20,
              height: MediaQuery.of(context).size.height * .22,
              decoration: BoxDecoration(
                border: Border.all(width: 1, color: GeneralColor.appColor),
                borderRadius: BorderRadius.circular(15.0),
              ),
              margin: const EdgeInsets.fromLTRB(5, 0, 5, 5),
              child: Center(
                child: Image.asset(
                  mainCategory.img!,
                  width: MediaQuery.of(context).size.width * .17,
                  height: MediaQuery.of(context).size.height * .17,
                  fit: BoxFit.fill,
                ),
              )),
        ),
        onTap: () {
          onTap(mainCategory.name!);
        });
  }

  onTap(String name) async {
    if (name == Translations.of(context)!.services) {
      if (Common.IsGomlaCashMerchant != null) {
        if (Common.IsGomlaCashMerchant == true) {
          Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => ProvidersForCashMerchants()));
        } else {
          Navigator.push(
              context, MaterialPageRoute(builder: (context) => Home()));
        }
      } else {
        try {
          final response = await getBalanceApi();
          final statusCode = response.statusCode;
          if (statusCode == 200) {
            final localMap = Map<String, dynamic>.from(response.data);
            final balanceResponse = c3.BalanceResponse.fromJson(localMap);
            setState(() {
              Common.IsGomlaCashMerchant =
                  balanceResponse.data!.IsGomlaCashMerchant ?? false;
            });

            if (Common.IsGomlaCashMerchant == true) {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => ProvidersForCashMerchants()));
            } else {
              Navigator.push(
                  context, MaterialPageRoute(builder: (context) => Home()));
            }
          } else if (statusCode == 401) {
            Common.logout();
            Navigator.pushAndRemoveUntil<dynamic>(
              context,
              MaterialPageRoute<dynamic>(
                builder: (BuildContext context) => Login(),
              ),
              (route) => false,
            );
          } else {
            Navigator.push(
                context, MaterialPageRoute(builder: (context) => Home()));
          }
        } catch (ex) {
          Navigator.push(
              context, MaterialPageRoute(builder: (context) => Home()));
        }

      }
    } else if (name == 'تقاريري') {
      Navigator.push(
          context, MaterialPageRoute(builder: (context) => ReportsCategory()));
    } else if (name == Translations.of(context)!.favourite) {
      Navigator.push(
          context, MaterialPageRoute(builder: (context) => Favourite()));
    } else if (name == Translations.of(context)!.transferBalance) {
      Navigator.push(context,
          MaterialPageRoute(builder: (context) => CreditTransferCategory()));
    } else if (name == Translations.of(context)!.sellersServices) {
      Navigator.push(context,
          MaterialPageRoute(builder: (context) => SellersServicesCategory()));
    } else if (name == Translations.of(context)!.logout) {
      Common.logout();
      Navigator.pushAndRemoveUntil<dynamic>(
        context,
        MaterialPageRoute<dynamic>(
          builder: (BuildContext context) => Login(),
        ),
        (route) => false, //if you want to disable back feature set to false
      );
    } else if (name == Translations.of(context)!.transactionsReports) {
      Navigator.push(
          context,
          MaterialPageRoute(
              builder: (context) => CreditMovementsReport(
                    userCode: '',
                  )));
    } else if (name == "طباعه برقم العمليه") {
      Navigator.push(
          context, MaterialPageRoute(builder: (context) => PrintByID()));
    } else if (name == "اعادة طباعة كروت") {
      Navigator.push(
          context,
          MaterialPageRoute(
              builder: (context) => RePrintCardsReport(
                    userCode: '',
                  )));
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
    } else if (name == Translations.of(context)!.dailyCredit) {
      Navigator.push(
          context, MaterialPageRoute(builder: (context) => DailyCredit()));
    } else if (name == Translations.of(context)!.detailedReport) {
      Navigator.push(
          context, MaterialPageRoute(builder: (context) => DetailedReport()));
    } else if (name == Translations.of(context)!.createNewAcc) {
      Navigator.push(context,
          MaterialPageRoute(builder: (context) => CreateNewAgentUnderAgent()));
    } else if (name == Translations.of(context)!.listOfMerchants) {
      Navigator.push(
          context, MaterialPageRoute(builder: (context) => MarchantList()));
    } else if (name == Translations.of(context)!.followMerchantBalances) {
      Navigator.push(context,
          MaterialPageRoute(builder: (context) => FollowMerchantBalances()));
    } else if (name == Translations.of(context)!.payByFawry) {
      Navigator.push(
          context, MaterialPageRoute(builder: (context) => SearchByService()));
    } else if (name == 'دفع بالكود') {
      Navigator.push(
          context, MaterialPageRoute(builder: (context) => SearchByService()));
    } else if (name == Translations.of(context)!.transferBalance) {
      Navigator.push(
          context,
          MaterialPageRoute(
              builder: (context) => TransferCredit(
                    userCode: '',
                    userName: '',
                  )));
    }
  }

  moveToPrinterSettings() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String printer = prefs.getString(Common.PrinterType) ?? "mobiwire";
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
