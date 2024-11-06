import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mogapayment/Cubit/ServicesCubit/ServicesCubit.dart';
import 'package:mogapayment/Model/Body/ServicesBody/EnquiryBody.dart' as en;
import 'package:mogapayment/Model/Body/ServicesBody/PaymentBody.dart';
import 'package:mogapayment/Model/General/DetailsPayModel.dart';
import 'package:mogapayment/Model/Response/ServicesResponse/EnquiryResponse.dart';
import 'package:mogapayment/Model/Body/ServicesBody/EnquiryBody.dart' as c1;
import 'package:mogapayment/Ui/Screens/Home/Home.dart';
import 'package:mogapayment/Ui/Screens/Services/PaymentDetails.dart';
import 'package:mogapayment/Ui/Utils/AppBarCustom.dart';
import 'package:mogapayment/Ui/Utils/GeneralInputField.dart';
import 'package:mogapayment/Ui/Utils/Progress.dart';
import 'package:mogapayment/Ui/Utils/RoundedButton.dart';
import 'package:mogapayment/Ui/Utils/UtilsFunctions.dart';
import 'package:mogapayment/Ui/Widgets/Services/DetailsPayTile.dart';
import 'package:mogapayment/Utils/Colors/GeneralColor.dart';
import 'package:mogapayment/Utils/Common.dart';
import 'package:mogapayment/Utils/FontSizeFile.dart';
import 'package:mogapayment/Utils/Language/translation_strings.dart';
import 'package:mogapayment/Model/Response/ServicesResponse/PaymentResponse.dart'
    as c2;
import 'package:mogapayment/Model/Response/ServicesResponse/CalculateFessResponse.dart'
    as CF;

import '../../../Repositry/ServicesRepositry.dart';

class ServicesPayment extends StatefulWidget {
  String serviceID;

  String serviceName;
  Data data;
  List<c1.Fields> fields;
  int? currentServiceProviderId;
  int paymentType;

  // en.KhalesElectricityCard khalesElectricityCard;
  String CardCount;
  String cardType;
  int serviceVersion;

  ServicesPayment(
    this.serviceID,
    this.serviceName,
    this.data,
    this.fields,
    this.currentServiceProviderId,
    this.paymentType,
    // this.khalesElectricityCard,
    this.CardCount,
    this.cardType,
    this.serviceVersion,
  );

  @override
  _ServicesPayment createState() => _ServicesPayment(
      serviceID,
      serviceName,
      data,
      fields,
      currentServiceProviderId,
      paymentType,
      CardCount,
      serviceVersion);
}

class _ServicesPayment extends State<ServicesPayment> {
  String serviceID;
  String serviceName;
  Data data;
  bool enabled = true;
  List<c1.Fields> fields;
  int? currentServiceProviderId;
  int paymentType;
  String CardCount;
  int serviceVersion;
  List<String> bilRefNumbers = [];

  _ServicesPayment(
      this.serviceID,
      this.serviceName,
      this.data,
      this.fields,
      this.currentServiceProviderId,
      this.paymentType,
      this.CardCount,
      this.serviceVersion);

  @override
  Widget build(BuildContext context) {
    List<DetailsPayModel> list = getListDetailsPay();
    MediaQueryData mediaQuery = MediaQuery.of(context);
    double marginTop = mediaQuery.padding.top;
    double screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: GeneralColor.wGrey,
      body: Column(
        children: [
          Container(
            margin: EdgeInsets.fromLTRB(0, marginTop, 0, 10),
            child: AppBarCustom(
              serviceName,
              () {
                Navigator.pop(context);
              },
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              physics: const ClampingScrollPhysics(),
              child: Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15.0),
                ),
                margin: const EdgeInsets.fromLTRB(15, 15, 15, 15),
                child: Container(
                  padding: const EdgeInsets.fromLTRB(15, 15, 15, 15),
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      MediaQuery.removePadding(
                        context: context,
                        removeTop: true,
                        child: ListView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: list.length,
                          itemBuilder: (context, index) =>
                              DetailsPayTile(list[index]),
                        ),
                      ),
                      paymentType == 1 || paymentType == 5
                          ? Container(
                              margin: const EdgeInsets.fromLTRB(0, 20, 0, 5),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  InkWell(
                                    child: Container(
                                      height: 50,
                                      width: (screenWidth / 2) - 40,
                                      decoration: BoxDecoration(
                                        color: GeneralColor.appColor,
                                        borderRadius:
                                            BorderRadius.circular(10.0),
                                      ),
                                      child: Material(
                                        color: Colors.transparent,
                                        child: InkWell(
                                          onTap: () {
                                            validate(data.amount.toString());
                                          },
                                          child: Center(
                                            child: Text(
                                                Translations.of(context)!.pay,
                                                style: TextStyle(
                                                  color: GeneralColor.white,
                                                  fontSize:
                                                      FontSizeFile.xs_size,
                                                  fontWeight: FontWeight.w700,
                                                )),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  InkWell(
                                    child: Container(
                                      height: 50,
                                      width: (screenWidth / 2) - 40,
                                      decoration: BoxDecoration(
                                        color: GeneralColor.wGrey,
                                        borderRadius:
                                            BorderRadius.circular(10.0),
                                      ),
                                      child: Material(
                                        color: Colors.transparent,
                                        child: InkWell(
                                          onTap: () {
                                            _showDialogUpdate(context);
                                          },
                                          child: Center(
                                            child: Text(
                                                Translations.of(context)!
                                                    .update,
                                                style: TextStyle(
                                                  color: GeneralColor.appColor,
                                                  fontSize:
                                                      FontSizeFile.xs_size,
                                                  fontWeight: FontWeight.w700,
                                                )),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            )
                          : Container(
                              margin: const EdgeInsets.fromLTRB(0, 20, 0, 5),
                              child: RoundedButton(
                                Translations.of(context)!.pay,
                                () {
                                  validate(data.amount.toString());
                                },
                                GeneralColor.appColor,
                                GeneralColor.white,
                              ),
                            ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  List<DetailsPayModel> getListDetailsPay() {
    List<DetailsPayModel> list = [];

    double total = (data.amount! + data.serviceCost!) * double.parse(CardCount);
    if (data.billDetailes != null) {
      for (int i = 0; i < data.billDetailes!.length; i++) {
        if (!data.billDetailes!.elementAt(i).isSeperator!) {
          DetailsPayModel detailsPayModel = DetailsPayModel(
              key: data.billDetailes!.elementAt(i).key,
              value: data.billDetailes!.elementAt(i).value);
          list.add(detailsPayModel);
        }
      }
    }

    if (paymentType == 4) {
      DetailsPayModel detailsPayModel =
          DetailsPayModel(key: Translations.of(context)!.num, value: CardCount);
      list.add(detailsPayModel);
    } else {}
    DetailsPayModel detailsPayModel = DetailsPayModel(
        key: Translations.of(context)!.amount, value: data.amount.toString());
    list.add(detailsPayModel);
    detailsPayModel = DetailsPayModel(
        key: Translations.of(context)!.serviceCost,
        value: data.serviceCost.toString());
    list.add(detailsPayModel);
    // detailsPayModel = DetailsPayModel(
    //     key: Translations.of(context)!.commission,
    //     value: data.commission.toString());
    // list.add(detailsPayModel);
    detailsPayModel = DetailsPayModel(
        key: Translations.of(context)!.totalAmount, value: total.toString());
    list.add(detailsPayModel);

    return list;
  }

  validate(String amount) {
    List<Fields> listNewFiled = [];
    for (int i = 0; i < fields.length; i++) {
      // listNewFiled.add(Fields(id: fields[i].id, value: fields[i].value));
      listNewFiled.add(Fields(key: fields[i].key, value: fields[i].value));
    }
    /*
    double currentAmount=double.parse(amount);
    if(data.minAmount !=0){
      if(currentAmount< data.minAmount!){
        UtilsFunctions.createToast("لا يمكن دفع قيمة أقل من ${data.minAmount}");
      }
    }else if(data.maxAmount !=0){
      if(currentAmount > data.maxAmount!){
        UtilsFunctions.createToast("لا يمكن دفع قيمة أكبر من ${data.minAmount}");
      }
    }else{
      PaymentBody paymentBody = PaymentBody(
          amount: currentAmount,
          serviceId: serviceID,
          // currentServiceProviderId: currentServiceProviderId,
          currentServiceProviderId: 0,
          fields: listNewFiled,
          paymentBillInfo: data.paymentBillInfo,
          // khalesElectricityCard: widget.khalesElectricityCard,
          inqueryAmount: "0",
          CardCount: CardCount,
          serviceVersion: serviceVersion
      );

      BlocProvider.of<ServicesCubit>(context).payServices(
          context, "V1", paymentBody, serviceID, serviceName, widget.cardType);
    }
    */
    PaymentBody paymentBody = PaymentBody(
        amount: double.parse(amount),
        serviceId: serviceID,
        // currentServiceProviderId: currentServiceProviderId,
        currentServiceProviderId: 0,
        fields: listNewFiled,
        paymentBillInfo: data.paymentBillInfo,
        // khalesElectricityCard: widget.khalesElectricityCard,
        inqueryAmount: "0",
        CardCount: CardCount,
        serviceVersion: serviceVersion,
        billRefNumber: bilRefNumbers);

    // Navigator.push(
    //     context,
    //     MaterialPageRoute(
    //         builder: (context) => PaymentDetails(
    //             serviceID, serviceName, c2.PaymentResponse(code: 200,message: "",data: c2.Data()))));
    // Progress.show(context);
    BlocProvider.of<ServicesCubit>(context).payServices(
        context, "V1", paymentBody, serviceID, serviceName, widget.cardType);
  }

  _showDialogUpdate(BuildContext context2) {
    TextEditingController newValueController = TextEditingController();

    double screenWidth = MediaQuery.of(context).size.width;
    String paymentBillInfo = data.paymentBillInfo.toString();
    print("paymentBillInfo: $paymentBillInfo");
    showDialog(
        context: context,
        builder: (BuildContext context) {
          return Dialog(
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20.0)), //this right here
            child: Directionality(
              textDirection: TextDirection.rtl,
              child: Container(
                padding: const EdgeInsets.fromLTRB(15, 15, 15, 15),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      margin: const EdgeInsets.fromLTRB(0, 10, 0, 10),
                      child: GeneralInputField(
                          text: Translations.of(context2)!.amount,
                          controller: newValueController,
                          textInputType: TextInputType.number),
                    ),
                    Container(
                      margin: const EdgeInsets.fromLTRB(0, 10, 0, 10),
                      child: RoundedButton(
                        Translations.of(context2)!.pay,
                        () {
                          Navigator.pop(context);
                          Progress.show(context2);
                          CalculateFeesApi(newValueController.text, serviceID,
                                  paymentBillInfo)
                              .then((value) {
                            Progress.dismiss();
                            if (value.code == 200) {
                              _showDialogConfirmUpdate(context2, value.data!,
                                  newValueController.text);
                            } else {
                              UtilsFunctions.createToast(value.message!);
                              if (value.message!
                                      .contains("يجب أن تكون القيمة بين") ||
                                  value.message!.contains(
                                      "Payment Amount validation Error")) {
                                Common.speak("pay_amount_not_avail");
                              }
                              // else{
                              //    UtilsFunctions.createToast(value.message!);
                              //  }
                            }
                          }).catchError((onError) {
                            print(onError);
                            Progress.dismiss();
                            UtilsFunctions.createToast("يوجد خطا");
                          });
                          // validate(newValueController.text);
                        },
                        GeneralColor.appColor,
                        GeneralColor.white,
                      ),
                    )
                  ],
                ),
              ),
            ),
          );
        });
  }

  _showDialogConfirmUpdate(BuildContext context2, CF.Data data, amount) {
    TextEditingController newValueController = TextEditingController();
    showDialog(
        context: context,
        builder: (BuildContext context) {
          return Dialog(
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20.0)), //this right here
            child: Directionality(
              textDirection: TextDirection.rtl,
              child: Container(
                padding: const EdgeInsets.fromLTRB(15, 15, 15, 15),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                        "${Translations.of(context2)!.amount} : ${data.amount}",
                        style: TextStyle(
                          color: GeneralColor.black,
                          fontSize: FontSizeFile.s_size,
                          fontWeight: FontWeight.w700,
                        )),
                    Text(
                        "${Translations.of(context2)!.serviceCost} : ${data.serviceCost}",
                        style: TextStyle(
                          color: GeneralColor.black,
                          fontSize: FontSizeFile.s_size,
                          fontWeight: FontWeight.w700,
                        )),
                    // Text(
                    //     "${Translations.of(context2)!.commission} : ${data.commission}",
                    //     style: TextStyle(
                    //       color: GeneralColor.black,
                    //       fontSize: FontSizeFile.s_size,
                    //       fontWeight: FontWeight.w700,
                    //     )),
                    Text(
                        "${Translations.of(context2)!.totalAmount} : ${data.totalAmount}",
                        style: TextStyle(
                          color: GeneralColor.black,
                          fontSize: FontSizeFile.s_size,
                          fontWeight: FontWeight.w700,
                        )),
                    Container(
                      margin: const EdgeInsets.fromLTRB(0, 10, 0, 10),
                      child: RoundedButton(
                        Translations.of(context2)!.confirm,
                        () {
                          Navigator.pop(context);
                          validate(amount);
                        },
                        GeneralColor.appColor,
                        GeneralColor.white,
                      ),
                    )
                  ],
                ),
              ),
            ),
          );
        });
  }
}
