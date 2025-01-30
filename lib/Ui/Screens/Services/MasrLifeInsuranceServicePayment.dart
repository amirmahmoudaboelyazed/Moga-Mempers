import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mogapayment/Cubit/ServicesCubit/ServicesCubit.dart';
import 'package:mogapayment/Model/Body/ServicesBody/EnquiryBody.dart' as c1;
import 'package:mogapayment/Model/Body/ServicesBody/PaymentBody.dart';
import 'package:mogapayment/Model/Response/ServicesResponse/EnquiryResponse.dart';
import 'package:mogapayment/Repositry/ServicesRepositry.dart';
import 'package:mogapayment/Ui/Utils/AppBarCustom.dart';
import 'package:mogapayment/Ui/Utils/RoundedButton.dart';
import 'package:mogapayment/Ui/Utils/UtilsFunctions.dart';
import 'package:mogapayment/Utils/Colors/GeneralColor.dart';
import 'package:mogapayment/Utils/FontSizeFile.dart';
import 'package:mogapayment/Utils/Language/translation_strings.dart';

import '../../Utils/Progress.dart';

class MasrLifeInsuranceServicePayment extends StatefulWidget {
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

  MasrLifeInsuranceServicePayment(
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
  _MasrLifeInsuranceServicePayment createState() =>
      _MasrLifeInsuranceServicePayment(serviceID, serviceName, data, fields,
          currentServiceProviderId, paymentType, CardCount, serviceVersion);
}

class _MasrLifeInsuranceServicePayment
    extends State<MasrLifeInsuranceServicePayment> {
  String serviceID;
  String serviceName;
  Data data;
  bool enabled = true;
  List<c1.Fields> fields;
  int? currentServiceProviderId;
  int paymentType;
  String CardCount;
  int serviceVersion;

  String? selectedValue;
  List<String> bilRefNumbers = [];
  String? amount;
  String? serviceCost;
  String? totalCost;

  _MasrLifeInsuranceServicePayment(
      this.serviceID,
      this.serviceName,
      this.data,
      this.fields,
      this.currentServiceProviderId,
      this.paymentType,
      this.CardCount,
      this.serviceVersion);

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    selectedValue = data.bIL![0].billRefNumber;
    amount = data.bIL![0].aVSA!;
    serviceCost = data.bIL![0].serviceCost!;
    double total = double.parse(data.bIL![0].aVSA!) + double.parse(data.bIL![0].serviceCost!);
    totalCost = total.toString();
    print("Values: $amount : $serviceCost : $totalCost  ");
  }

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
              serviceName,
              () {
                Navigator.pop(context);
              },
            ),
          ),
          Card(

            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15.0),
            ),
            margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            child: Container(
                margin: EdgeInsets.symmetric(vertical: 10),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Text(
                          "قيمة الوثيقة : ",
                          style: TextStyle(
                              color: GeneralColor.black,
                              fontWeight: FontWeight.bold,
                              fontSize: FontSizeFile.s_size),
                        ),
                        Text(
                          amount!,
                          style: TextStyle(
                              color: GeneralColor.black,
                              fontWeight: FontWeight.normal,
                              fontSize: FontSizeFile.s_size),
                        ),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Text(
                          "تكلفة الخدمة : ",
                          style: TextStyle(
                              color: GeneralColor.black,
                              fontWeight: FontWeight.bold,
                              fontSize: FontSizeFile.s_size),
                        ),
                        Text(
                          serviceCost!,
                          style: TextStyle(
                              color: GeneralColor.black,
                              fontWeight: FontWeight.normal,
                              fontSize: FontSizeFile.s_size),
                        ),

                      ],

                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Text(
                          "اجمالي التكلفة : ",
                          style: TextStyle(
                              color: GeneralColor.black,
                              fontWeight: FontWeight.bold,
                              fontSize: FontSizeFile.s_size),
                        ),
                        Text(
                          totalCost!,
                          style: TextStyle(
                              color: GeneralColor.black,
                              fontWeight: FontWeight.normal,
                              fontSize: FontSizeFile.s_size),
                        ),
                      ],
                    ),

                  ],
                )),
          ),
          Expanded(
            child: SingleChildScrollView(
              physics: const ClampingScrollPhysics(),
              child: Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15.0),
                ),
                margin:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 5, vertical: 10),
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      MediaQuery.removePadding(
                        context: context,
                        removeTop: true,
                        child: ListView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: data.bIL!.length,
                            itemBuilder: (context, index) {
                              return RadioListTile<String>(
                                activeColor: GeneralColor.appColor,
                                title: Column(
                                  children: [
                                    // Text(
                                    //   data.bIL![index].nUM!,
                                    //   style: TextStyle(
                                    //       color: GeneralColor.black,
                                    //       fontWeight: FontWeight.w700,
                                    //       fontSize: FontSizeFile.s_size),
                                    // ),
                                    Text(
                                      data.bIL![index].aVSA!,
                                      style: TextStyle(
                                          color: GeneralColor.black,
                                          fontWeight: FontWeight.w700,
                                          fontSize: FontSizeFile.s_size),
                                    ),

                                    Text(
                                      data.bIL![index].paymentNotes!
                                          .replaceAll(';;', '\n'),
                                      style: TextStyle(
                                          color: GeneralColor.black,
                                          fontWeight: FontWeight.w700,
                                          fontSize: FontSizeFile.s_size),
                                    ),
                                    Divider(
                                      color: Colors.grey,
                                      // Color of the divider
                                      thickness: 1.0,
                                      // Thickness of the line
                                      indent: 5.0,
                                      // Left padding of the line
                                      endIndent:
                                          5.0, // Right padding of the line
                                    ),
                                  ],
                                ),
                                value: data.bIL![index].billRefNumber!,
                                groupValue: selectedValue,
                                onChanged: (value) {
                                  setState(() {
                                    selectedValue = value;
                                    amount = data.bIL![index].aVSA!;
                                    serviceCost = data.bIL![index].serviceCost!;
                                    double total = double.parse(data.bIL![index].aVSA!) +
                                        double.parse(data.bIL![index].serviceCost!);
                                    totalCost = total.toString();
                                    print("Values: $amount : $serviceCost : $totalCost  ");
                                  });
                                },
                              );
                            }),
                      ),
                      Container(
                        margin: const EdgeInsets.fromLTRB(0, 20, 0, 5),
                        child: RoundedButton(
                          Translations.of(context)!.pay,
                          () {
                            validate();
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

  validate() {
    print("selectedValue: $selectedValue");
    print("selectedAmount: ${amount}");
    print("serviceCost: ${serviceCost}");
    bilRefNumbers.add(selectedValue!);
    List<Fields> listNewFiled = [];
    for (int i = 0; i < fields.length; i++) {
      listNewFiled.add(Fields(key: fields[i].key, value: fields[i].value));
    }
    PaymentBody paymentBody = PaymentBody(
        amount: amount,
        serviceId: serviceID,
        currentServiceProviderId: 0,
        fields: listNewFiled,
        paymentBillInfo: data.paymentBillInfo,
        inqueryAmount: "0",
        CardCount: CardCount,
        serviceVersion: serviceVersion,
        billRefNumber: bilRefNumbers);

    BlocProvider.of<ServicesCubit>(context).payServices(
        context, "V1", paymentBody, serviceID, serviceName, widget.cardType);
  }
}
