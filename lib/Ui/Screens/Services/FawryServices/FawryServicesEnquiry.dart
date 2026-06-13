import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mogapayment/Cubit/ServicesCubit/ServicesCubit.dart';
import 'package:mogapayment/Model/Body/FawryBody/FawryEnquiryBody.dart';
import 'package:mogapayment/Ui/Utils/AppBarServices.dart';
import 'package:mogapayment/Ui/Utils/Progress.dart';
import 'package:mogapayment/Ui/Utils/RoundedButton.dart';
import 'package:mogapayment/Ui/Utils/UtilsFunctions.dart';
import 'package:mogapayment/Utils/Colors/GeneralColor.dart';
import 'package:mogapayment/Utils/Language/translation_strings.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../Utils/Common.dart';
import 'FawryServiceManager.dart';

class FawryServicesEnquiry extends StatefulWidget {
  String serviceID;
  String serviceName;
  String currentProviderID;
  String providerID;
  String providerName;
  String categoryID;
  String categoryName;
  int paymentType;
  String phone;
  int indexValue;
  String cardType;
  int serviceVersion;

  FawryServicesEnquiry(
    this.serviceID,
    this.serviceName,
    this.currentProviderID,
    this.providerID,
    this.providerName,
    this.categoryID,
    this.categoryName,
    this.paymentType,
    this.phone,
    this.indexValue,
    this.cardType,
    this.serviceVersion,
  );

  @override
  _FawryServicesEnquiry createState() => _FawryServicesEnquiry(
        serviceID,
        serviceName,
        currentProviderID,
        providerID,
        providerName,
        categoryID,
        categoryName,
        paymentType,
        phone,
        indexValue,
        serviceVersion,
      );
}

class _FawryServicesEnquiry extends State<FawryServicesEnquiry> {
  String serviceID;
  String serviceName;
  String currentProviderID;
  String providerID;
  String providerName;
  String categoryID;
  String categoryName;
  int paymentType;
  String phone;
  int indexValue;
  TextEditingController amountController = TextEditingController();
  String cardId = "";
  String clientId = "";
  String companyId = "";
  String vendor = "";
  String cardData = "";
  String sectorId = "";
  String meterId = "";
  String meterFeedback = "";
  bool isRead = false;
  int serviceVersion;
  List<ESCFBTList> eSCFBTList=[];
  int? serviceType;
  String machineSerial="";

  _FawryServicesEnquiry(
    this.serviceID,
    this.serviceName,
    this.currentProviderID,
    this.providerID,
    this.providerName,
    this.categoryID,
    this.categoryName,
    this.paymentType,
    this.phone,
    this.indexValue,
    this.serviceVersion,
  );

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  init();

}

Future<void> init() async {
  print("inside Fawry Bind");
  Common.speak("insert_card");
  await FawryServiceManager.bind(); // مهم await

}


  @override
  Widget build(BuildContext context) {
    print("inside Fawry Services");
    MediaQueryData mediaQuery = MediaQuery.of(context);
    double marginTop = mediaQuery.padding.top;
    return categoryName=="NewProviders"?Column(
      children: [
        cardId.isEmpty ? Text("") : Text("رقم الكارت"),
        cardId.isEmpty ? Text("") : Text(cardId),
        isRead ? CircularProgressIndicator() : SizedBox(),
        cardId.isEmpty
            ? Container(
          margin: const EdgeInsets.fromLTRB(0, 50, 0, 10),
          width: mediaQuery.size.width / 2,
          child: RoundedButton(
            "أقرأ",
                () async {
              setState(() {
                isRead = true;
              });

              await validate();
              // Future.delayed(Duration(milliseconds: 500), () {
              //   validate();
              // });
            },
            GeneralColor.appColor,
            GeneralColor.white,
          ),
        )
            : Container(
          margin: const EdgeInsets.fromLTRB(0, 50, 0, 10),
          width: mediaQuery.size.width / 2,
          child: RoundedButton(
            Translations.of(context)!.enquiry,
                () async {
              String? machineSerial =
              await Common.getMachineSerial();
              FawryEnquiryBody fawryRequestModel =
              FawryEnquiryBody(
                  amount: "0",
                  inqueryAmount: "0",
                  paymentBillInfo: "0",
                  serviceId: serviceID,
                  VersionID:Common.version,
                  machineSerial: machineSerial,
                  cardData: CardData(
                    billingAcct: cardId,
                    cardMetadata: cardData,
                    clientIdentifier: clientId,
                    electricityCompany: companyId,
                    ServiceType: serviceType!,

                    eSCFBTList:
                    eSCFBTList,
                    fawryExtraBillingAcctKey:
                    FawryExtraBillingAcctKey(
                        key1: vendor,
                        key2: sectorId,
                        key3: meterId),
                  ),
                  serviceVersion: serviceVersion);

              Progress.show(context);
              BlocProvider.of<ServicesCubit>(context)
                  .enquiryFawryServices(
                  context,
                  "V2",
                  fawryRequestModel,
                  serviceID,
                  serviceName,
                  paymentType,
                  widget.cardType,"","");
              setState(() {
                cardId="";
              });
            },
            GeneralColor.appColor,
            GeneralColor.white,
          ),
        ),
      ],
    ) :WillPopScope(
      onWillPop: () async {
        // Return false to disable the back button
        return false;
      },
      child: Scaffold(
        backgroundColor: GeneralColor.wGrey,
        body: Column(
          children: [
            Container(
              margin: EdgeInsets.fromLTRB(0, marginTop, 0, 10),
              child: AppBarServices(
                serviceID,
                serviceName,
                () async {
                  Navigator.pop(context);
                },
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                  physics: const ClampingScrollPhysics(),
                  child: Column(
                    children: [
                      cardId.isEmpty ? Text("") : Text("رقم الكارت"),
                      cardId.isEmpty ? Text("") : Text(cardId),
                      isRead ? CircularProgressIndicator() : SizedBox(),
                      cardId.isEmpty
                          ? Container(
                              margin: const EdgeInsets.fromLTRB(0, 50, 0, 10),
                              width: mediaQuery.size.width / 2,
                              child: RoundedButton(
                                "أقرأ",
                                () async {
                                  setState(() {
                                    isRead = true;
                                  });

                                  await validate();
                                  // Future.delayed(Duration(milliseconds: 500), () {
                                  //   validate();
                                  // });
                                },
                                GeneralColor.appColor,
                                GeneralColor.white,
                              ),
                            )
                          : Container(
                              margin: const EdgeInsets.fromLTRB(0, 50, 0, 10),
                              width: mediaQuery.size.width / 2,
                              child: RoundedButton(
                                Translations.of(context)!.enquiry,
                                () async {
                                  String? machineSerial =
                                  await Common.getMachineSerial();
                                  FawryEnquiryBody fawryRequestModel =
                                      FawryEnquiryBody(
                                          amount: "0",
                                          inqueryAmount: "0",
                                          paymentBillInfo: "0",
                                          serviceId: serviceID,
                                          machineSerial: machineSerial,
                                          VersionID:Common.version,
                                          cardData: CardData(
                                            billingAcct: cardId,
                                            cardMetadata: cardData,
                                            clientIdentifier: clientId,
                                            electricityCompany: companyId,
                                            ServiceType: serviceType!,

                                            eSCFBTList:
                                            eSCFBTList,
                                            fawryExtraBillingAcctKey:
                                                FawryExtraBillingAcctKey(
                                                    key1: vendor,
                                                    key2: sectorId,
                                                    key3: meterId),
                                          ),
                                          serviceVersion: serviceVersion);

                                  Progress.show(context);
                                  BlocProvider.of<ServicesCubit>(context)
                                      .enquiryFawryServices(
                                          context,
                                          "V1",
                                          fawryRequestModel,
                                          serviceID,
                                          serviceName,
                                          paymentType,
                                          widget.cardType,"","");
                                },
                                GeneralColor.appColor,
                                GeneralColor.white,
                              ),
                            ),
                    ],
                  )),
            ),
          ],
        ),
      ),
    );
  }

  List<ESCFBTList>? checkMeterFeedback(String feedback) {
    // Log feedback
    //debugPrint("** Feedback: $feedback");
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    if (feedback.length < 1024) {
      eSCFBTList.add(ESCFBTList(key: "ESCFBT01", value: feedback));
      //debugPrint("** Feedb length 1024: $feedback");
    } else {
      int chunksNum = (feedback.length / 1024).ceil();

      for (int i = 1; i <= chunksNum; i++) {
        String meterFeedbackKey = "ESCFBT0$i";
        int chunkLength = i * 1024;
        int previousChunkLength = (i - 1) * 1024;

        if (chunkLength > feedback.length) {
          chunkLength = feedback.length;
        }

        String chunkData = feedback.substring(previousChunkLength, chunkLength);
        //debugPrint("** Feedback: $meterFeedbackKey$chunkData");

        eSCFBTList.add(ESCFBTList(key: meterFeedbackKey, value: chunkData));
      }

    }

    eSCFBTList.add(ESCFBTList(key: "IMEI", value: "330-709-423"));
    eSCFBTList.add(
        ESCFBTList(key: "PosSerialNumber", value: machineSerial));
    eSCFBTList.add(ESCFBTList(key: "AppVer", value: Common.AppVersion));

    eSCFBTList.forEach((element) {
      print("eSCFBTList: ${element.key} ** ${element.value}" );
    });
    return eSCFBTList;
  }

  validate() async {
    DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
    AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
    String type = androidInfo.brand;
    SharedPreferences prefs = await SharedPreferences.getInstance();
    machineSerial=prefs.getString(Common.MachineSerial)?? "machineSerial";
    print('machineSerial:: $machineSerial');

    switch (widget.cardType) {
      case "Electricity":
        serviceType = 1;
        break;
      case "Water":
        serviceType = 2;
        break;
      case "Gas":
        serviceType = 3;
        break;
    }
    print('FawryServices: read${widget.cardType}' + type + Common.Fawry);
    await Common.platform
        .invokeMethod('read${widget.cardType}' + type + Common.Fawry)
        .then((value) async {
      setState(() {
        isRead = false;
      });
      print("PosType $type");
      print(value["statusCode"]);
      print(value["cardId"]);
      print(value["cardData"]);
      switch (value["statusCode"]) {
        case 200:
          setState(() {
            cardId = value["cardId"];
            clientId = value["clientId"];
            companyId = value["companyId"];
            vendor = value["vendor"];
            cardData = value["cardData"];
            sectorId = value["sectorId"];
            meterId = value["meterId"];
            meterFeedback = value["meterFeedback"];
            isRead = false;
            eSCFBTList!=checkMeterFeedback(meterFeedback);
          });

          break;

        default:
          if (value["message"].toString().contains("الكارت غير موجود")||value["message"].toString().contains("UNSUPPORTED_CARD")) {
            Common.speak("insert_card");
          } else if (value["message"].toString().contains("يوجد شحنة بالكارت , من فضلك ادخل الكارت بالعداد و أعد المحاولة , حدث خطأ في قراءة الكارت")||
              value["message"].toString().contains("CHARGE_EXIST")) {
            Common.speak("elc_card_has_charge");
          }

          UtilsFunctions.createToast(value["message"]);
          break;
      }
    }).catchError((onError) {
      setState(() {
        isRead = false;
      });
      print(onError);
    });
  }


  @override
  void dispose() {
    FawryServiceManager.unbind();
    super.dispose();

  }


}
