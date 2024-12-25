import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mogapayment/Cubit/ServicesCubit/ServicesCubit.dart';
import 'package:mogapayment/Model/Body/DamenBody/DamenEnquiryBody.dart';
import 'package:mogapayment/Model/Body/FawryBody/FawryRequestModel.dart';
import 'package:mogapayment/Ui/Utils/AppBarServices.dart';
import 'package:mogapayment/Ui/Utils/Progress.dart';
import 'package:mogapayment/Ui/Utils/RoundedButton.dart';
import 'package:mogapayment/Ui/Utils/UtilsFunctions.dart';
import 'package:mogapayment/Utils/Colors/GeneralColor.dart';
import 'package:mogapayment/Utils/Language/translation_strings.dart';
import 'package:platform_device_id/platform_device_id.dart';

import '../../../../Utils/Common.dart';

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
    Common.speak("insert_card");
  }

  @override
  Widget build(BuildContext context) {
    // print("inside Damen Services");
    MediaQueryData mediaQuery = MediaQuery.of(context);
    double marginTop = mediaQuery.padding.top;
    return Scaffold(
      backgroundColor: GeneralColor.wGrey,
      body: Column(
        children: [
          Container(
            margin: EdgeInsets.fromLTRB(0, marginTop, 0, 10),
            child: AppBarServices(
              serviceID,
              serviceName,
                  () {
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
                            () {
                          setState(() {
                            isRead = true;
                          });

                          Future.delayed(Duration(milliseconds: 500), () {
                            validate();
                          });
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
                          String? deviceId =
                          await PlatformDeviceId.getDeviceId;

                          // DamenEnquiryBody damenEnquiryBody =
                          // DamenEnquiryBody(
                          //     currentServiceProviderId:
                          //     int.parse(currentProviderID),
                          //     inqueryAmount: "0",
                          //     MachineSerial: deviceId ?? "0000",
                          //     CardCount: '1',
                          //     serviceId: serviceID,
                          //     damenCard: DamenCard(
                          //       gasData: GasData(
                          //           CARD_ID: cardId,
                          //           COMPANY_ID: companyId,
                          //           CARD_BUFFER: cardData),
                          //     ),
                          //     serviceVersion: serviceVersion);
                          FawryRequestModel fawryRequestModel=
                          FawryRequestModel(
                            amount: "",
                            inqueryAmount: "",
                            paymentBillInfo: "",
                            serviceId: serviceID,
                             cardData: CardData(
                               billingAcct:companyId ,
                               cardMetadata:cardData ,
                               clientIdentifier:cardId ,
                               electrictyCompany: vendor,
                               eSCFBTList: [] ,
                               fawryExtraBillingAcctKey: FawryExtraBillingAcctKey(
                                 key1: sectorId,
                                 key2:meterId ,
                                 key3:meterFeedback
                               ),

                             ),
                              serviceVersion: serviceVersion
                          );

                          Progress.show(context);
                          BlocProvider.of<ServicesCubit>(context)
                              .enquiryFawryServices(
                              context,
                              "V1",
                              fawryRequestModel,
                              serviceID,
                              serviceName,
                              paymentType,
                              widget.cardType);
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
    );
  }

  validate() async {
    DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
    AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
    String type = androidInfo.brand;
    print('DamenServices: read${widget.cardType}' + type+ Common.Fawry);
    await Common.platform
        .invokeMethod('read${widget.cardType}' + type+ Common.Fawry)
        .then((value) {
      setState(() {
        isRead = false;
      });
      print("PosType $type");
      print(value["statusCode"]);
      print(value["cardId"]);
      print(value["cardData"]);
      print("message : " + value["message"]);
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
          });

          break;

        default:
          UtilsFunctions.createToast(value["message"]);

          if (value["message"].toString().contains("الكارت غير موجود")) {
            Common.speak("insert_card");
          } else if (value["message"].toString().contains(
              "يوجد شحنة بالكارت , من فضلك ادخل الكارت بالعداد و أعد المحاولة")) {
            Common.speak("elc_card_has_charge");
          }

          break;
      }
    }).catchError((onError) {
      setState(() {
        isRead = false;
      });
      print(onError);
    });
  }
}
