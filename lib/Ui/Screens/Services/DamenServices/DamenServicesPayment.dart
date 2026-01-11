import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mogapayment/Cubit/ServicesCubit/ServicesCubit.dart';
import 'package:mogapayment/Model/Body/DamenBody/DamenEnquiryBody.dart';
import 'package:mogapayment/Model/Body/DamenBody/DamenPaymentBody.dart';
import 'package:mogapayment/Model/General/DetailsPayModel.dart';
import 'package:mogapayment/Model/Response/ServicesResponse/CalculateFessResponse.dart'
    as calculateFees;
import 'package:mogapayment/Model/Response/ServicesResponse/EnquiryResponse.dart';
import 'package:mogapayment/Repositry/ServicesRepositry.dart';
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

class DamenServicesPayment extends StatefulWidget {
  String serviceID;
  String serviceName;
  Data data;
  // int? currentServiceProviderId;
  int paymentType;
  DamenCard damenCard;
  String CardCount;
  String cardType;
  int serviceVersion;

  DamenServicesPayment(
    this.serviceID,
    this.serviceName,
    this.data,
    // this.currentServiceProviderId,
    this.paymentType,
    this.damenCard,
    this.CardCount,
    this.cardType,
    this.serviceVersion,
  );

  @override
  _DamenServicesPayment createState() => _DamenServicesPayment(
      serviceID,
      serviceName,
      data,
      // currentServiceProviderId,
      paymentType,
      CardCount,
      serviceVersion);
}

class _DamenServicesPayment extends State<DamenServicesPayment> {
  String serviceID;
  String serviceName;
  Data data;
  bool enabled = true;
  // int? currentServiceProviderId;
  int paymentType;
  String CardCount;
  int serviceVersion;

  _DamenServicesPayment(
      this.serviceID,
      this.serviceName,
      this.data,
      // this.currentServiceProviderId,
      this.paymentType,
      this.CardCount,
      this.serviceVersion);

  @override
  Widget build(BuildContext context) {
    print("inside Damen Payment");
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
                     /* paymentType == 1 || paymentType == 5
                          ? Container(
                              margin: const EdgeInsets.fromLTRB(0, 20, 0, 5),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  InkWell(
                                    child: Container(
                                      height: 50,
                                      width: (screenWidth / 2) - 20,
                                      decoration: BoxDecoration(
                                        color: GeneralColor.appColor,
                                        borderRadius:
                                            BorderRadius.circular(10.0),
                                      ),
                                      child: Material(
                                        color: Colors.transparent,
                                        child: InkWell(
                                          onTap: () {
                                            // validate(data.amount.toString());
                                            _showDialogUpdate(context);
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
                          : */
                      Container(
                              margin: const EdgeInsets.fromLTRB(0, 20, 0, 5),
                              child: RoundedButton(
                                Translations.of(context)!.payEditValue,
                                () {
                                  // validate(data.amount.toString());
                                  _showDialogUpdate(context);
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
        key: Translations.of(context)!.minAmount,
        value: data.minAmount.toString());
    list.add(detailsPayModel);
    detailsPayModel = DetailsPayModel(
        key: Translations.of(context)!.maxAmount,
        value: data.amount.toString());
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
    // List<Fields> listNewFiled = [];
    // for (int i = 0; i < fields.length; i++) {
    //   // listNewFiled.add(Fields(id: fields[i].id, value: fields[i].value));
    //   listNewFiled.add( Fields(key: fields[i].key, value: fields[i].value));
    // }
    double currentAmount = double.parse(amount);

    if (currentAmount >= data.minAmount! && currentAmount <= data.maxAmount!) {
      DamenPaymentBody damenPaymentBody = DamenPaymentBody(
          amount: currentAmount,
          serviceId: serviceID,
          // currentServiceProviderId: currentServiceProviderId,
          currentServiceProviderId: 0,
          // fields: listNewFiled,
          paymentBillInfo: data.paymentBillInfo,
          damenCard: widget.damenCard,
          inqueryAmount: "0",
          CardCount: CardCount,
          serviceVersion: serviceVersion);

      BlocProvider.of<ServicesCubit>(context).payDamenServices(context, "V1",
          damenPaymentBody, serviceID, serviceName, widget.cardType);
    } else {
      UtilsFunctions.createToast("قيمة غير متاحة");
    }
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
                    child: Text('أقل قيمة للدفع: ${data.minAmount!} وأقصي قيمة للدفع: ${data.maxAmount!}',
                        style: TextStyle(
                          color: GeneralColor.appColor,
                          fontSize:
                          FontSizeFile.xxs_size,
                          fontWeight: FontWeight.w700,
                        )),
                  ),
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
                          double currentAmount =
                              double.parse(newValueController.text);
                          if (currentAmount >= data.minAmount! &&
                              currentAmount <= data.maxAmount!) {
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
                          } else {
                            Common.speak("pay_amount_not_avail");
                          }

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

  _showDialogConfirmUpdate(BuildContext context2, calculateFees.Data data, amount) {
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
                          // double.parse(amount)<data.amount?
                          // UtilsFunctions.createToast(" اقل قيمة للشحن هي ${data.amount}")
                          //     :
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
