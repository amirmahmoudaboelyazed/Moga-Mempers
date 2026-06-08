import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mogapayment/Cubit/ServicesCubit/ServicesCubit.dart';
import 'package:mogapayment/Model/Body/DamenBody/DamenEnquiryBody.dart';
import 'package:mogapayment/Ui/Utils/AppBarServices.dart';
import 'package:mogapayment/Ui/Utils/Progress.dart';
import 'package:mogapayment/Ui/Utils/RoundedButton.dart';
import 'package:mogapayment/Ui/Utils/UtilsFunctions.dart';
import 'package:mogapayment/Utils/Colors/GeneralColor.dart';
import 'package:mogapayment/Utils/Language/translation_strings.dart';
import 'package:platform_device_id/platform_device_id.dart';

import '../../../../Utils/Common.dart';

class DamenServicesEnquiry extends StatefulWidget {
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

  DamenServicesEnquiry(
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
  _DamenServicesEnquiry createState() => _DamenServicesEnquiry(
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

class _DamenServicesEnquiry extends State<DamenServicesEnquiry> {
  String serviceID;
  String serviceName;
  String currentProviderID;
  String providerID;
  String providerName;
  String categoryID;
  String categoryName;
  List<TextEditingController>? _controllers = [];
  int paymentType;
  String phone;
  int indexValue;
  TextEditingController amountController = TextEditingController();
  String cardId = "";
  String cardData = "";
  String companyId = "";
  bool isRead = false;
  int serviceVersion;

  _DamenServicesEnquiry(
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
    print("Service Id: $serviceID");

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

              DamenEnquiryBody damenEnquiryBody =
              DamenEnquiryBody(
                // currentServiceProviderId: 0,
                  inqueryAmount: "0",
                  MachineSerial: deviceId ?? "0000",
                  CardCount: '1',
                  serviceId: serviceID,
                  damenCard: DamenCard(
                    gasData: GasData(
                        CARD_ID: cardId,
                        COMPANY_ID: companyId,
                        CARD_BUFFER: cardData),
                  ),
                  serviceVersion: serviceVersion);

              Progress.show(context);
              BlocProvider.of<ServicesCubit>(context)
                  .enquiryDamenServices(
                  context,
                  "V1",
                  damenEnquiryBody,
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
    ) :Scaffold(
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
                // Navigator.push(
                //     context,
                //     MaterialPageRoute(
                //         builder: (context) => Services(providerID, providerName,
                //             categoryID, categoryName)));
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

                                DamenEnquiryBody damenEnquiryBody =
                                    DamenEnquiryBody(
                                        // currentServiceProviderId: 0,
                                        inqueryAmount: "0",
                                        MachineSerial: deviceId ?? "0000",
                                        CardCount: '1',
                                        serviceId: serviceID,
                                        damenCard: DamenCard(
                                          gasData: GasData(
                                              CARD_ID: cardId,
                                              COMPANY_ID: companyId,
                                              CARD_BUFFER: cardData),
                                        ),
                                        serviceVersion: serviceVersion);

                                Progress.show(context);
                                BlocProvider.of<ServicesCubit>(context)
                                    .enquiryDamenServices(
                                        context,
                                        "V1",
                                        damenEnquiryBody,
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
    print('DamenServices: read${widget.cardType}' + type+ Common.Damen);
    await Common.platform
        .invokeMethod('read${widget.cardType}' + type+ Common.Damen)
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
            cardData = value["cardData"];
            companyId = value["companyId"];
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
