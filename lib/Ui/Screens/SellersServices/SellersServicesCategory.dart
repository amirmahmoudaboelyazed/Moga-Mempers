import 'package:flutter/material.dart';
import 'package:mogapayment/Ui/Screens/SellersServices/CreditTransfer.dart';
import 'package:mogapayment/Ui/Screens/SellersServices/LinkCompanies/LinkedDevices.dart';
import 'package:mogapayment/Ui/Screens/SellersServices/Tickets/AddTicket.dart';
import 'package:mogapayment/Ui/Screens/SellersServices/UploadReceipt.dart';
import 'package:mogapayment/Ui/Utils/AppBarCustom.dart';
import 'package:mogapayment/Ui/Utils/Progress.dart';
import 'package:mogapayment/Utils/Colors/GeneralColor.dart';
import 'package:mogapayment/Utils/FontSizeFile.dart';
import 'package:mogapayment/Utils/Language/translation_strings.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../Repositry/SellersRepositry.dart';
import '../../../Utils/Common.dart';
import '../../Utils/UtilsFunctions.dart';
import '../Home/MainHome.dart';
import '../Settings/SettingsCategory.dart';
import 'AirTimeCreditTransfer.dart';
import 'CreateNewAgentUnderAgent.dart';
import 'FollowMachineResults.dart';
import 'Merchant/followMerchantBalances.dart';
import 'Merchant/marchantList.dart';
import 'TechnicalSupport.dart';
import 'followDeposit.dart';

class SellersServicesCategory extends StatefulWidget {
  @override
  _SellersServicesCategory createState() => _SellersServicesCategory();
}

class _SellersServicesCategory extends State<SellersServicesCategory> {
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
              Translations.of(context)!.sellersServices,
              () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => MainHome()));
              },
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  InkWell(
                    child: Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15.0),
                      ),
                      margin: const EdgeInsets.fromLTRB(20, 10, 20, 5),
                      child: Container(
                        padding: const EdgeInsets.all(15),
                        child: Center(
                          child: Text(
                            Translations.of(context)!.createNewAcc,
                            style: TextStyle(
                                color: GeneralColor.black,
                                fontWeight: FontWeight.w700,
                                fontSize: FontSizeFile.s_size),
                          ),
                        ),
                      ),
                    ),
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) =>
                                  CreateNewAgentUnderAgent()));
                    },
                  ),
                  InkWell(
                    child: Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15.0),
                      ),
                      margin: const EdgeInsets.fromLTRB(20, 10, 20, 5),
                      child: Container(
                        padding: const EdgeInsets.all(15),
                        child: Center(
                          child: Text(
                            Translations.of(context)!.uploadReceipt,
                            style: TextStyle(
                                color: GeneralColor.black,
                                fontWeight: FontWeight.w700,
                                fontSize: FontSizeFile.s_size),
                          ),
                        ),
                      ),
                    ),
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => UploadReceipt()));
                    },
                  ),
                  InkWell(
                    child: Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15.0),
                      ),
                      margin: const EdgeInsets.fromLTRB(20, 10, 20, 5),
                      child: Container(
                        padding: const EdgeInsets.all(15),
                        child: Center(
                          child: Text(
                            Translations.of(context)!.followDeposits,
                            style: TextStyle(
                                color: GeneralColor.black,
                                fontWeight: FontWeight.w700,
                                fontSize: FontSizeFile.s_size),
                          ),
                        ),
                      ),
                    ),
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => FollowDeposit()));
                    },
                  ),
                  InkWell(
                    child: Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15.0),
                      ),
                      margin: const EdgeInsets.fromLTRB(20, 10, 20, 5),
                      child: Container(
                        padding: const EdgeInsets.all(15),
                        child: Center(
                          child: Text(
                            Translations.of(context)!.listOfMerchants,
                            style: TextStyle(
                                color: GeneralColor.black,
                                fontWeight: FontWeight.w700,
                                fontSize: FontSizeFile.s_size),
                          ),
                        ),
                      ),
                    ),
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => MarchantList()));
                    },
                  ),
                  InkWell(
                    child: Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15.0),
                      ),
                      margin: const EdgeInsets.fromLTRB(20, 10, 20, 5),
                      child: Container(
                        padding: const EdgeInsets.all(15),
                        child: Center(
                          child: Text(
                            Translations.of(context)!.followMerchantBalances,
                            style: TextStyle(
                                color: GeneralColor.black,
                                fontWeight: FontWeight.w700,
                                fontSize: FontSizeFile.s_size),
                          ),
                        ),
                      ),
                    ),
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => FollowMerchantBalances()));
                    },
                  ),
                  InkWell(
                    child: Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15.0),
                      ),
                      margin: const EdgeInsets.fromLTRB(20, 10, 20, 5),
                      child: Container(
                        padding: const EdgeInsets.all(15),
                        child: Center(
                          child: Text(
                            Translations.of(context)!.addTicket,
                            style: TextStyle(
                                color: GeneralColor.black,
                                fontWeight: FontWeight.w700,
                                fontSize: FontSizeFile.s_size),
                          ),
                        ),
                      ),
                    ),
                    onTap: () {
                      Navigator.push(context,
                          MaterialPageRoute(builder: (context) => AddTicket()));
                    },
                  ),
                  InkWell(
                    child: Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15.0),
                      ),
                      margin: const EdgeInsets.fromLTRB(20, 10, 20, 5),
                      child: Container(
                        padding: const EdgeInsets.all(15),
                        child: Center(
                          child: Text(
                            Translations.of(context)!.transferBalance,
                            style: TextStyle(
                                color: GeneralColor.black,
                                fontWeight: FontWeight.w700,
                                fontSize: FontSizeFile.s_size),
                          ),
                        ),
                      ),
                    ),
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => TransferCredit(
                                    userCode: '',
                                    userName: '',
                                  )));
                    },
                  ),

                  InkWell(
                    child: Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15.0),
                      ),
                      margin: const EdgeInsets.fromLTRB(20, 10, 20, 5),
                      child: Container(
                        padding: const EdgeInsets.all(15),
                        child: Center(
                          child: Text(
                            Translations().airTimeCreditTransfer,
                            style: TextStyle(
                                color: GeneralColor.black,
                                fontWeight: FontWeight.w700,
                                fontSize: FontSizeFile.s_size),
                          ),
                        ),
                      ),
                    ),
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => AirTimeCreditTransfer(
                                    userCode: '',
                                    userName: '',
                                  )));
                    },
                  ),

                  InkWell(
                    child: Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15.0),
                      ),
                      margin: const EdgeInsets.fromLTRB(20, 10, 20, 5),
                      child: Container(
                        padding: const EdgeInsets.all(15),
                        child: Center(
                          child: Text(
                            Translations.of(context)!.followMachines,
                            style: TextStyle(
                                color: GeneralColor.black,
                                fontWeight: FontWeight.w700,
                                fontSize: FontSizeFile.s_size),
                          ),
                        ),
                      ),
                    ),
                    onTap: () {
                      getDetails();
                    },
                  ),
                  // InkWell(
                  //   child: Card(
                  //     shape: RoundedRectangleBorder(
                  //       borderRadius: BorderRadius.circular(15.0),
                  //     ),
                  //     margin: const EdgeInsets.fromLTRB(20, 10, 20, 5),
                  //     child: Container(
                  //       padding: const EdgeInsets.all(15),
                  //       child: Center(
                  //         child: Text(
                  //           Translations.of(context)!.agentsCredits,
                  //           style: TextStyle(
                  //               color: GeneralColor.black,
                  //               fontWeight: FontWeight.w700,
                  //               fontSize: FontSizeFile.s_size),
                  //         ),
                  //       ),
                  //     ),
                  //   ),
                  //   onTap: () {
                  //     Navigator.push(
                  //         context,
                  //         MaterialPageRoute(
                  //             builder: (context) => AgentsCredits()));
                  //   },
                  // ),
                  InkWell(
                    child: Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15.0),
                      ),
                      margin: const EdgeInsets.fromLTRB(20, 10, 20, 5),
                      child: Container(
                        padding: const EdgeInsets.all(15),
                        child: Center(
                          child: Text(
                            Translations.of(context)!.settings,
                            style: TextStyle(
                                color: GeneralColor.black,
                                fontWeight: FontWeight.w700,
                                fontSize: FontSizeFile.s_size),
                          ),
                        ),
                      ),
                    ),
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => SettingsCategory()));
                    },
                  ),
                 /* InkWell(
                    child: Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15.0),
                      ),
                      margin: const EdgeInsets.fromLTRB(20, 10, 20, 5),
                      child: Container(
                        padding: const EdgeInsets.all(15),
                        child: Center(
                          child: Text(
                            Translations.of(context)!.updateServices,
                            style: TextStyle(
                                color: GeneralColor.black,
                                fontWeight: FontWeight.w700,
                                fontSize: FontSizeFile.s_size),
                          ),
                        ),
                      ),
                    ),
                    onTap: () {
                      // Future.delayed(Duration.zero, () {
                      //   Navigator.pushAndRemoveUntil<dynamic>(
                      //     context,
                      //     MaterialPageRoute(
                      //       builder: (context) => MainHome(),
                      //     ),
                      //     (route) => true,
                      //   );
                      // });
                      ServicesProgress.show(context);
                      BlocProvider.of<HomeCubit>(context).getServices(context);
                    },
                  ),*/

                  InkWell(
                    child: Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15.0),
                      ),
                      margin: const EdgeInsets.fromLTRB(20, 10, 20, 5),
                      child: Container(
                        padding: const EdgeInsets.all(15),
                        child: Center(
                          child: Text(
                            Translations.of(context)!.TechnicalSupport,
                            style: TextStyle(
                                color: GeneralColor.black,
                                fontWeight: FontWeight.w700,
                                fontSize: FontSizeFile.s_size),
                          ),
                        ),
                      ),
                    ),
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => TechnicalSupport()));
                    },
                  ),
                  InkWell(
                    child: Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15.0),
                      ),
                      margin: const EdgeInsets.fromLTRB(20, 10, 20, 5),
                      child: Container(
                        padding: const EdgeInsets.all(15),
                        child: Center(
                          child: Text(
                            "ازالة التطبيق الوسيط",
                            style: TextStyle(
                                color: GeneralColor.black,
                                fontWeight: FontWeight.w700,
                                fontSize: FontSizeFile.s_size),
                          ),
                        ),
                      ),
                    ),
                    onTap: () async {
                      await Common.platform.invokeMethod('uninstall', []);
                    },
                  ),
                  InkWell(
                    child: Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15.0),
                      ),
                      margin: const EdgeInsets.fromLTRB(20, 10, 20, 5),
                      child: Container(
                        padding: const EdgeInsets.all(15),
                        child: Center(
                          child: Text(
                            Translations.of(context)!.linkApiCompany,
                            style: TextStyle(
                                color: GeneralColor.black,
                                fontWeight: FontWeight.w700,
                                fontSize: FontSizeFile.s_size),
                          ),
                        ),
                      ),
                    ),
                    onTap: ()  {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => LinkedDevices()));
                    },
                  ),
                  /*InkWell(
                    child: Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15.0),
                      ),
                      margin: const EdgeInsets.fromLTRB(20, 10, 20, 5),
                      child: Container(
                        padding: const EdgeInsets.all(15),
                        child: Center(
                          child: Text(
                            "تحديث تطبيق الطباعة",
                            style: TextStyle(
                                color: GeneralColor.black,
                                fontWeight: FontWeight.w700,
                                fontSize: FontSizeFile.s_size),
                          ),
                        ),
                      ),
                    ),
                    onTap: () async {
                      await Common.platform.invokeMethod('SelfUpdatePrinter', []);
                    },
                  ),*/
                  SizedBox(
                    height: 100,
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  getDetails() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String userCode = prefs.getString(Common.UserCode) ?? "0";
    Progress.show(context);
    getMachineDetailsApi(userCode).then((value) {
      print(value.data.length);
      Progress.dismiss();
      Navigator.push(
          context,
          MaterialPageRoute(
              builder: (context) => FollowMachineResults(
                    machines: value,
                  )));
    }).catchError((onError) {
      Progress.dismiss();
      UtilsFunctions.createToast(Translations.of(context)!.errorPleaseTryAgain);
      print(onError);
    });
  }
}
