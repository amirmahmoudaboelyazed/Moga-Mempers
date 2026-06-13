import 'dart:convert';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mogapayment/Cubit/ServicesCubit/ServicesCubit.dart';
import 'package:mogapayment/Ui/Utils/AppBarServices.dart';
import 'package:mogapayment/Ui/Utils/RoundedButton.dart';
import 'package:mogapayment/Ui/Utils/UtilsFunctions.dart';
import 'package:mogapayment/Utils/Colors/GeneralColor.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../Model/Body/CMBody/CMEnquiryBody.dart';
import '../../../../Utils/Common.dart';

class CMServicesEnquiry extends StatefulWidget {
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

  CMServicesEnquiry(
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
  _CMServicesEnquiry createState() => _CMServicesEnquiry(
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

class _CMServicesEnquiry extends State<CMServicesEnquiry> {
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
  int? serviceType;
  String machineSerial = "";

  _CMServicesEnquiry(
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
    print("inside CM Services");
    print(serviceName);
    MediaQueryData mediaQuery = MediaQuery.of(context);
    double marginTop = mediaQuery.padding.top;
    return categoryName=="NewProviders"?Column(
      children: [
        Container(
          margin: const EdgeInsets.fromLTRB(0, 50, 0, 10),
          width: mediaQuery.size.width / 2,
          child: RoundedButton(
            "أقرأ",
                () {
              Future.delayed(Duration(milliseconds: 500), () {
                validate("V2");
              });
            },
            GeneralColor.appColor,
            GeneralColor.white,
          ),
        )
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
                      Container(
                        margin: const EdgeInsets.fromLTRB(0, 50, 0, 10),
                        width: mediaQuery.size.width / 2,
                        child: RoundedButton(
                          "أقرأ",
                          () {
                            Future.delayed(Duration(milliseconds: 500), () {
                              validate("V1");
                            });
                          },
                          GeneralColor.appColor,
                          GeneralColor.white,
                        ),
                      )
                    ],
                  )),
            ),
          ],
        ),
      ),
    );
  }

  validate(version) async {
    DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
    AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
    String type = androidInfo.brand;
    SharedPreferences prefs = await SharedPreferences.getInstance();
    machineSerial = prefs.getString(Common.MachineSerial) ?? "machineSerial";
    print('CMServices: read${widget.cardType}' + type + Common.CM);

    await Common.platform
        .invokeMethod('read${widget.cardType}' + type + Common.CM)
        .then((value) async {
      isRead = false;
      switch (value["statusCode"]) {
        case 0:
          print('value["cardData"]: ${value["cardData"]}');
          String cardData = value["cardData"];
          // print('value["cardData"]B64: $cardData');
          List<Fields> listFields = [];
          Fields fields = Fields(key: 'Key1', value: cardData);
          listFields.add(fields);
          String? machineSerial = await Common.getMachineSerial();

          CMEnquiryBody cMRequestModel = CMEnquiryBody(
              fields: listFields,
              VersionID:Common.version,
              // currentServiceProviderId: 0,
              inqueryAmount: "0",
              serviceId: serviceID,
              serviceVersion: serviceVersion,
              MachineSerial: machineSerial,
              CardCount: '1');

          //debugPrint(
          //   'ENQUIRY BODY => ${jsonEncode(cMRequestModel.toJson())}',
          // );
          BlocProvider.of<ServicesCubit>(context).enquiryCMServices(
              context,
              version,
              cMRequestModel,
              serviceID,
              serviceName,
              paymentType,
              widget.cardType);
          break;

        default:
          if (value["message"].toString().contains("الكارت غير موجود") ||
              value["message"].toString().contains("UNSUPPORTED_CARD")) {
            Common.speak("insert_card");
          } else if (value["message"].toString().contains(
                  "يوجد شحنة بالكارت , من فضلك ادخل الكارت بالعداد و أعد المحاولة , حدث خطأ في قراءة الكارت") ||
              value["message"].toString().contains("CHARGE_EXIST")) {
            Common.speak("elc_card_has_charge");
          }

          UtilsFunctions.createToast(value["message"]);
          break;
      }
    }).catchError((onError) {
      setState(() {});
      print(onError);
    });
  }
}
