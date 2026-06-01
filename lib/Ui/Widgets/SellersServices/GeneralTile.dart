import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mogapayment/Ui/Screens/Home/UpdateServices.dart';
import 'package:mogapayment/Ui/Screens/SellersServices/Deposits/followDeposit.dart';
import 'package:mogapayment/Ui/Screens/SellersServices/LinkCompanies/LinkNewDevice.dart';
import 'package:mogapayment/Ui/Screens/SellersServices/LinkCompanies/WebActivationCode.dart';
import 'package:mogapayment/Ui/Screens/SellersServices/Other/AddComplaint.dart';
import 'package:mogapayment/Ui/Screens/SellersServices/Other/UploadDeposit.dart';
import 'package:mogapayment/Utils/Colors/HexColor.dart';

import '../../../Cubit/HomeCubit/HomeCubit.dart';
import '../../../Model/General/MainCategory.dart';
import '../../../Utils/Colors/GeneralColor.dart';
import '../../../Utils/Common.dart';
import '../../../Utils/Language/translation_strings.dart';
import '../../Screens/Authoriation/DownloadPhotos.dart';
import '../../Screens/Reports/ArchivedBillsReports/ArchicedBillsReports.dart';
import '../../Screens/Reports/ArchivedCreditMovementsReport/ArchivedCreditMovementsReport.dart';
import '../../Screens/Reports/BillsByID/BillsByID.dart';
import '../../Screens/Reports/BillsReports/BillsReports.dart';
import '../../Screens/Reports/CreditMovementsReport/CreditMovementsReport.dart';
import '../../Screens/Reports/DailyCredit/DailyCredits.dart';
import '../../Screens/Reports/DetailedReport/DetailedReport.dart';
import '../../Screens/Reports/PendingBills.dart';
import '../../Screens/Reports/PrintByID.dart';
import '../../Screens/Reports/RePrintCardsReport/RePrintCardsReport.dart';
import '../../Screens/Reports/Tickets/Tickets.dart';
import '../../Screens/SellersServices/CreditTransfer/AirTimeCreditTransfer.dart';
import '../../Screens/SellersServices/CreditTransfer/CreditTransfer.dart';
import '../../Screens/SellersServices/Other/TechnicalSupport.dart';
import '../../Screens/SellersServices/TermBalance/ResellerRequestedCreditReport.dart';
import '../../Utils/NetworkHelper.dart';
import '../../Utils/ServicesProgress.dart';
import '../../Utils/UtilsFunctions.dart';

class GeneralTile extends StatefulWidget {
  MainCategory mainCategory;

  GeneralTile(this.mainCategory);

  @override
  _GeneralTileState createState() => _GeneralTileState(mainCategory);
}

class _GeneralTileState extends State<GeneralTile> {
  MainCategory mainCategory;

  _GeneralTileState(this.mainCategory);

  @override
  Widget build(BuildContext context) {
    return InkWell(
        child:
        // widget.mainCategory.name=="تحديث قائمة الايقونات" ?
        //     Column(
        //
        //       children: [
        //       Container(
        //         // width: MediaQuery.of(context).size.width * .20,
        //         height: MediaQuery.of(context).size.height * .15,
        //         padding: const EdgeInsets.all(10),
        //         margin: const EdgeInsets.fromLTRB(5, 0, 5, 5),
        //         decoration: BoxDecoration(
        //           color: Colors.white,
        //           border: Border.all(width: 1, color: GeneralColor.appColor),
        //           borderRadius: BorderRadius.circular(12),
        //         ),
        //         child: Column(
        //           crossAxisAlignment: CrossAxisAlignment.center,
        //           mainAxisAlignment: MainAxisAlignment.center,
        //           children: [
        //             Image.asset(
        //               mainCategory.img!,
        //               width: MediaQuery.of(context).size.width * .13,
        //               // height: MediaQuery.of(context).size.height * .15,
        //             ),
        //
        //             Row(
        //               children: [
        //                 Expanded(
        //
        //                     child: Text("تحديث قائمة الصور",style: TextStyle(color: HexColor("006079"),fontWeight: FontWeight.bold,),textAlign: TextAlign.center,)),
        //               ],
        //             )
        //           ],
        //         ),
        //       )
        //     ],)
        //     :
        Container(
          width: MediaQuery.of(context).size.width * .20,
          height: MediaQuery.of(context).size.height * .20,
          padding: const EdgeInsets.all(10),
          margin: const EdgeInsets.fromLTRB(5, 0, 5, 5),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(width: 1, color: GeneralColor.appColor),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Image.asset(
            mainCategory.img!,
            width: MediaQuery.of(context).size.width * .13,
            height: MediaQuery.of(context).size.height * .15,
          ),
        ),
        onTap: () {
          onTap(mainCategory.name!);
        });
  }

  onTap(String name) async {
    if (name == Translations.of(context)!.uploadDeposit) {
      Navigator.push(
          context, MaterialPageRoute(builder: (context) => UploadDeposit()));
    } else if (name == Translations.of(context)!.followDeposits) {
      Navigator.push(
          context, MaterialPageRoute(builder: (context) => FollowDeposit()));
    } else if (name == Translations.of(context)!.addComplaint) {
      Navigator.push(
          context, MaterialPageRoute(builder: (context) => AddComplaint()));
    } else if (name == Translations.of(context)!.showTickets) {
      Navigator.push(
          context, MaterialPageRoute(builder: (context) => Tickets()));
    } else if (name == Translations.of(context)!.TechnicalSupport) {
      Navigator.push(
          context, MaterialPageRoute(builder: (context) => TechnicalSupport()));
    } else if (name == 'ازالة تطبيق الطباعة') {
      await Common.platform.invokeMethod('uninstall', []);
    } else if (name == Translations.of(context)!.linkApiCompany) {
      Navigator.push(
          context, MaterialPageRoute(builder: (context) => LinkNewDevice()));
    } else if (name == 'تحويل رصيد للمندوب') {
      Navigator.push(
          context,
          MaterialPageRoute(
              builder: (context) => TransferCredit(
                    userCode: '',
                    userName: '',
                  )));
    } else if (name == 'شحن رصيد ايرتايم') {
      Navigator.push(context,
          MaterialPageRoute(builder: (context) => AirTimeCreditTransfer()));
    } else if (name == 'كود تفعيل الويب') {
      Navigator.push(context,
          MaterialPageRoute(builder: (context) => WebActivationCode()));
    } else if (name == 'تحديث قائمة الخدمات') {
      // final networkHelper = NetworkHelper();
      //
      // if (await networkHelper.isWifiConnected()) {
      //   ServicesProgress.show(context);
      //   BlocProvider.of<HomeCubit>(context).getServices(context);
      // } else {
      //   UtilsFunctions.createToast(
      //     "يجب تشغيل الواي فاي لتحديث الخدمات",
      //   );
      // }
      Navigator.pushAndRemoveUntil<dynamic>(
        context,
        MaterialPageRoute<dynamic>(
          builder: (BuildContext context) => UpdateServices(),
        ),
        (route) => false,
      );
    } else if (name == 'تحديث قائمة الايقونات') {
      // final networkHelper = NetworkHelper();
      //
      // if (await networkHelper.isWifiConnected()) {
      //   ServicesProgress.show(context);
      //   BlocProvider.of<HomeCubit>(context).getServices(context);
      // } else {
      //   UtilsFunctions.createToast(
      //     "يجب تشغيل الواي فاي لتحديث الخدمات",
      //   );
      // }
      // Navigator.pushAndRemoveUntil<dynamic>(
      //   context,
      //   MaterialPageRoute<dynamic>(
      //     builder: (BuildContext context) => DownloadPhotos(),
      //   ),
      //       (route) => false,
      // );

    } else if (name == Translations.of(context)!.printByBillNumber) {
      Navigator.push(
          context, MaterialPageRoute(builder: (context) => BillsByID()));
    } else if (name == Translations.of(context)!.transactionsReports) {
      Navigator.push(
          context,
          MaterialPageRoute(
              builder: (context) => CreditMovementsReport(
                    userCode: '',
                  )));
    }else if (name == "طباعه برقم العمليه") {
      Navigator.push(
          context,
          MaterialPageRoute(
              builder: (context) => PrintByID(
                  )));
    }else if (name == "اعادة طباعة كروت") {
      Navigator.push(
          context,
          MaterialPageRoute(
              builder: (context) => RePrintCardsReport(userCode: '',)));
    } else if (name == Translations.of(context)!.billsReports) {
      Navigator.push(
          context, MaterialPageRoute(builder: (context) => BillsReports()));
    } else if (name == Translations.of(context)!.transactionsReportsArchived) {
      Navigator.push(
          context,
          MaterialPageRoute(
              builder: (context) => ArchivedCreditMovementsReport(
                    userCode: '',
                  )));
    } else if (name == Translations.of(context)!.billsReportsArchived) {
      Navigator.push(context,
          MaterialPageRoute(builder: (context) => ArchicedBillsReports()));
    } else if (name == Translations.of(context)!.pendingBills) {
      Navigator.push(
          context, MaterialPageRoute(builder: (context) => PendingBills()));
    } else if (name == Translations.of(context)!.RequestedCredit) {
      Navigator.push(
          context,
          MaterialPageRoute(
              builder: (context) => ResellerRequestedCreditReport()));
    } else if (name == Translations.of(context)!.dailyCredit) {
      Navigator.push(
          context, MaterialPageRoute(builder: (context) => DailyCredit()));
    } else if (name == Translations.of(context)!.detailedReport) {
      Navigator.push(
          context, MaterialPageRoute(builder: (context) => DetailedReport()));
    }
  }
}
