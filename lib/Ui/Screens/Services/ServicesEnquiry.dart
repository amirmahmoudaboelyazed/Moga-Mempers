import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mogapayment/Cubit/HomeCubit/HomeCubit.dart';
import 'package:mogapayment/Model/Response/ServicesResponse/ServicesListResponse.dart';
import 'package:mogapayment/Ui/Widgets/Services/ParameterTileDynamic.dart';
import 'package:platform_device_id/platform_device_id.dart';
import 'package:mogapayment/Cubit/ServicesCubit/ServicesCubit.dart';
import 'package:mogapayment/Datebase/Entity/Parameter.dart';
import 'package:mogapayment/Model/Body/ServicesBody/EnquiryBody.dart';
import 'package:mogapayment/Ui/Utils/AppBarServices.dart';
import 'package:mogapayment/Ui/Utils/NetworkErrorFullPage.dart';
import 'package:mogapayment/Ui/Utils/Progress.dart';
import 'package:mogapayment/Ui/Utils/RoundedButton.dart';
import 'package:mogapayment/Ui/Utils/UtilsFunctions.dart';
import 'package:mogapayment/Ui/Widgets/Services/ParameterTile.dart';
import 'package:mogapayment/Utils/Colors/GeneralColor.dart';
import 'package:mogapayment/Utils/Language/translation_strings.dart';

import '../../../Utils/FontSizeFile.dart';
import '../../../Utils/PhoneStorage.dart';

class ServicesEnquiry extends StatefulWidget {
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
  int serviceVersion;
  bool fieldsAutoUpdateEnabled;

  ServicesEnquiry(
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
    this.fieldsAutoUpdateEnabled,
  );

  @override
  _ServicesEnquiry createState() => _ServicesEnquiry(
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
        fieldsAutoUpdateEnabled,
      );
}

class _ServicesEnquiry extends State<ServicesEnquiry> {
  String serviceID;
  String serviceName;
  String currentProviderID;
  String providerID;
  String providerName;
  String categoryID;
  String categoryName;
  List<TextEditingController>? _controllers = [];
  List<TextInputControl>? _calenderControllers = [];
  List countList = [];
  String dropDownMenuCountValue = '1';

  int paymentType;
  String phone;
  int indexValue;
  TextEditingController amountController = TextEditingController();
  int serviceVersion;
  bool fieldsAutoUpdateEnabled;

  _ServicesEnquiry(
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
    this.fieldsAutoUpdateEnabled,
  );

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    for (int i = 1; i <= 20; i++) {
      // countList.add(i.toString());
      if (i <= 5 || i == 10 || i == 15 || i == 20) {
        countList.add(i.toString());
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    print("inside Services Enquiry:: $currentProviderID");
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
              child: fieldsAutoUpdateEnabled
                  ? BlocProvider(
                      create: (_) => ServicesCubit()
                        ..getServiceParametersDynamic( context,serviceID),
                      child: BlocConsumer<ServicesCubit, ServicesState>(
                        listener: (context, state) {},
                        builder: (context, state) {
                          if (state is ParameterDynamicSuccessState) {
                            return setDynamicParameters(state.dynamicList);
                          } else if (state is ErrorState) {
                            UtilsFunctions.createToast(state.message);
                            return NetworkErrorFullPage();
                          } else {
                            return const Center(child: CircularProgressIndicator(color: Colors.deepOrangeAccent,));
                          }
                        },
                      ))
                  : BlocProvider(
                      create: (_) => ServicesCubit()
                        ..getLocalParameters(serviceID, context, paymentType),
                      child: BlocConsumer<ServicesCubit, ServicesState>(
                        listener: (context, state) {},
                        builder: (context, state) {
                          if (state is ParameterSuccessState) {
                            return setParameters(state.dataList);
                          } else if (state is ErrorState) {
                            UtilsFunctions.createToast(state.message);
                            return NetworkErrorFullPage();
                          } else {
                            return const Center(child: CircularProgressIndicator(color: Colors.deepOrangeAccent,));
                          }
                        },
                      ),
                    ),
            ),
          ),
        ],
      ),
    );
  }

  setParameters(List<Parameter> list) {
    print("inside Default Parameters");
    Size size = MediaQuery.of(context).size;
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15.0),
      ),
      margin: const EdgeInsets.fromLTRB(20, 10, 20, 10),
      child: Container(
        padding: const EdgeInsets.fromLTRB(15, 15, 15, 15),
        child: Column(
          children: [
            MediaQuery.removePadding(
              context: context,
              removeTop: true,
              child: ListView.builder(
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemCount: list.length,
                itemBuilder: (context, index) {
                  _controllers!.add(TextEditingController());
                  if (indexValue != -1) {
                    _controllers![indexValue].text = phone;
                  }
                  return ParameterTile(
                      list[index],
                      _controllers![index],
                      serviceID,
                      serviceName,
                      currentProviderID,
                      providerID,
                      providerName,
                      categoryID,
                      categoryName,
                      index,
                      paymentType);
                },
              ),
            ),
            paymentType == 3
                ? Column(
                    children: [
                      Container(
                        width: size.width,
                        margin: const EdgeInsets.fromLTRB(2, 0, 2, 5),
                        child: Text(
                          Translations.of(context)!.amount,
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: FontSizeFile.xs_size,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      Container(
                        height: 50,
                        decoration: BoxDecoration(
                          color: GeneralColor.white,
                          borderRadius: BorderRadius.circular(10.0),
                          shape: BoxShape.rectangle,
                          border: Border.all(
                              width: 2, color: GeneralColor.appColor),
                        ),
                        child: Center(
                          child: TextField(
                            style: TextStyle(
                                color: GeneralColor.black,
                                fontWeight: FontWeight.bold,
                                fontSize: FontSizeFile.l_size),
                            textAlign: TextAlign.center,
                            controller: amountController,
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(
                              border: InputBorder.none,
                            ),
                          ),
                        ),
                      )
                    ],
                  )
                : Container(),
            paymentType == 4
                ? Column(
                    children: [
                      Container(
                        width: size.width,
                        margin: const EdgeInsets.fromLTRB(2, 0, 2, 5),
                        child: Text(
                          Translations.of(context)!.num,
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: FontSizeFile.xs_size,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      Container(
                        height: 50,
                        decoration: BoxDecoration(
                          color: GeneralColor.white,
                          borderRadius: BorderRadius.circular(10.0),
                          shape: BoxShape.rectangle,
                          border: Border.all(
                              width: 2, color: GeneralColor.appColor),
                        ),
                        child: Center(
                            child: Padding(
                          padding: const EdgeInsets.only(left: 20, right: 20),
                          child: DropdownButton(
                              menuMaxHeight: 250,
                              underline: const SizedBox(),
                              hint: Center(
                                child: Text(
                                  dropDownMenuCountValue,
                                  style: TextStyle(
                                      color: GeneralColor.black,
                                      fontSize: FontSizeFile.xs_size,
                                      fontWeight: FontWeight.bold),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                              isExpanded: true,
                              items: countList.map((data) {
                                return DropdownMenuItem(
                                  onTap: () {
                                    setState(() {
                                      dropDownMenuCountValue = data;
                                    });
                                  },
                                  child: Center(
                                      child: Text(
                                    data.toString(),
                                    textAlign: TextAlign.center,
                                  )),
                                  value: data,
                                );
                              }).toList(),
                              onChanged: (value) {
                                setState(() {
                                  dropDownMenuCountValue = value.toString();
                                });
                              }),
                        )),
                      )
                    ],
                  )
                : Container(),
           /* currentProviderID == "23"
                ? Column(
              children: [
                Container(
                  width: size.width,
                  margin: const EdgeInsets.fromLTRB(2, 10, 2, 5),
                  child: Text(
                    "الرقم المرجعي",
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: FontSizeFile.xs_size,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                Container(
                  height: 50,
                  decoration: BoxDecoration(
                    color: GeneralColor.white,
                    borderRadius: BorderRadius.circular(10.0),
                    shape: BoxShape.rectangle,
                    border: Border.all(
                      width: 2,
                      color: GeneralColor.appColor,
                    ),
                  ),
                  child: Center(
                    child: TextField(
                      controller: referenceNoController,
                      textAlign: TextAlign.center,
                      keyboardType: TextInputType.number,
                      style: TextStyle(
                        color: GeneralColor.black,
                        fontWeight: FontWeight.bold,
                        fontSize: FontSizeFile.l_size,
                      ),
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                ),
              ],
            )
                : Container(),*/

            Container(
              margin: const EdgeInsets.fromLTRB(0, 20, 0, 10),
              child: RoundedButton(
                Translations.of(context)!.enquiry,
                () {
                  validate(list);
                },
                GeneralColor.appColor,
                GeneralColor.white,
              ),
            ),
          ],
        ),
      ),
    );
  }


  setDynamicParameters(List<Parameters> list) {
    print("inside Auto Parameters");
    Size size = MediaQuery.of(context).size;
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15.0),
      ),
      margin: const EdgeInsets.fromLTRB(20, 10, 20, 10),
      child: Container(
        padding: const EdgeInsets.fromLTRB(15, 15, 15, 15),
        child: Column(
          children: [
            MediaQuery.removePadding(
              context: context,
              removeTop: true,
              child: ListView.builder(
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemCount: list.length,
                itemBuilder: (context, index) {
                  _controllers!.add(TextEditingController());
                  if (indexValue != -1) {
                    _controllers![indexValue].text = phone;
                  }
                  return ParameterTileDynamic(
                      list[index],
                      _controllers![index],
                      serviceID,
                      serviceName,
                      currentProviderID,
                      providerID,
                      providerName,
                      categoryID,
                      categoryName,
                      index,
                      paymentType);
                },
              ),
            ),
            paymentType == 3
                ? Column(
                    children: [
                      Container(
                        width: size.width,
                        margin: const EdgeInsets.fromLTRB(2, 0, 2, 5),
                        child: Text(
                          Translations.of(context)!.amount,
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: FontSizeFile.xs_size,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      Container(
                        height: 50,
                        decoration: BoxDecoration(
                          color: GeneralColor.white,
                          borderRadius: BorderRadius.circular(10.0),
                          shape: BoxShape.rectangle,
                          border: Border.all(
                              width: 2, color: GeneralColor.appColor),
                        ),
                        child: Center(
                          child: TextField(
                            style: TextStyle(
                                color: GeneralColor.black,
                                fontWeight: FontWeight.bold,
                                fontSize: FontSizeFile.l_size),
                            textAlign: TextAlign.center,
                            controller: amountController,
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(
                              border: InputBorder.none,
                            ),
                          ),
                        ),
                      )
                    ],
                  )
                : Container(),
            paymentType == 4
                ? Column(
                    children: [
                      Container(
                        width: size.width,
                        margin: const EdgeInsets.fromLTRB(2, 0, 2, 5),
                        child: Text(
                          Translations.of(context)!.num,
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: FontSizeFile.xs_size,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      Container(
                        height: 50,
                        decoration: BoxDecoration(
                          color: GeneralColor.white,
                          borderRadius: BorderRadius.circular(10.0),
                          shape: BoxShape.rectangle,
                          border: Border.all(
                              width: 2, color: GeneralColor.appColor),
                        ),
                        child: Center(
                            child: Padding(
                          padding: const EdgeInsets.only(left: 20, right: 20),
                          child: DropdownButton(
                              menuMaxHeight: 250,
                              underline: const SizedBox(),
                              hint: Center(
                                child: Text(
                                  dropDownMenuCountValue,
                                  style: TextStyle(
                                      color: GeneralColor.black,
                                      fontSize: FontSizeFile.xs_size,
                                      fontWeight: FontWeight.bold),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                              isExpanded: true,
                              items: countList.map((data) {
                                return DropdownMenuItem(
                                  onTap: () {
                                    setState(() {
                                      dropDownMenuCountValue = data;
                                    });
                                  },
                                  child: Center(
                                      child: Text(
                                    data.toString(),
                                    textAlign: TextAlign.center,
                                  )),
                                  value: data,
                                );
                              }).toList(),
                              onChanged: (value) {
                                setState(() {
                                  dropDownMenuCountValue = value.toString();
                                });
                              }),
                        )),
                      )
                    ],
                  )
                : Container(),
            Container(
              margin: const EdgeInsets.fromLTRB(0, 20, 0, 10),
              child: RoundedButton(
                Translations.of(context)!.enquiry,
                () {
                  validateDynamic(list);
                },
                GeneralColor.appColor,
                GeneralColor.white,
              ),
            ),
          ],
        ),
      ),
    );
  }

  /*validate(List<Parameter> list) async {
    String? deviceId = await PlatformDeviceId.getDeviceId;
    List<Fields> listFields = [];
    if (paymentType != 4) {
      for (int i = 0; i < list.length; i++) {
        if (_controllers!.elementAt(i).text.isEmpty ||
            dropDownMenuCountValue.isEmpty) {
          UtilsFunctions.createToast(Translations.of(context)!.fillAllData);
          break;
        } else if (_controllers!.elementAt(i).text.length < list[i].minLength) {
          UtilsFunctions.createToast("رقم العميل غير صحيح");
          break;
        } else {
          Fields fields =
              // Fields(id: list[i].id, value: _controllers!.elementAt(i).text);
              Fields(key: list[i].key, value: _controllers!.elementAt(i).text);
          listFields.add(fields);
        }
      }
      String inquryAmount = "0";
      if (paymentType == 3) {
        inquryAmount = amountController.text;
      } else {
        inquryAmount = "0";
      }
      EnquiryBody enquiryBody = EnquiryBody(
          fields: listFields,
          MachineSerial: deviceId ?? "0000",
          // currentServiceProviderId: int.parse(currentProviderID),
          currentServiceProviderId: 0,
          inqueryAmount: inquryAmount,
          serviceId: serviceID,
          // khalesElectricityCard: KhalesElectricityCard(
          //     billingAcct: "", cardData: "", COMPANY_IDENTIFIER: ''),
          CardCount: paymentType == 4 ? dropDownMenuCountValue : "1",
          serviceVersion: serviceVersion);

      _savePhone(serviceID, listFields[0].value);
      Progress.show(context);
      BlocProvider.of<ServicesCubit>(context).enquiryServices(
          context, "V1", enquiryBody, serviceID, serviceName, paymentType, "");
    } else {
      String inquryAmount = "0";

      EnquiryBody enquiryBody = EnquiryBody(
          fields: listFields,
          MachineSerial: deviceId ?? "0000",
          // currentServiceProviderId: int.parse(currentProviderID),
          currentServiceProviderId: 0,
          inqueryAmount: inquryAmount,
          serviceId: serviceID,
          // khalesElectricityCard: KhalesElectricityCard(
          //     billingAcct: "", cardData: "", COMPANY_IDENTIFIER: ''),
          CardCount: paymentType == 4 ? dropDownMenuCountValue : "1",
          serviceVersion: serviceVersion);

      Progress.show(context);
      BlocProvider.of<ServicesCubit>(context).enquiryServices(
          context, "V1", enquiryBody, serviceID, serviceName, paymentType, "");
    }
  }*/
  Future<void> validate(List<Parameter> list) async {
    String? deviceId = await PlatformDeviceId.getDeviceId;

    List<Fields> listFields = [];
    String inqueryAmount = "0";

    /// ======================
    /// VALIDATION + FIELDS
    /// ======================
    if (paymentType != 4) {
      for (int i = 0; i < list.length; i++) {
        final controllerText = _controllers!.elementAt(i).text;

        if (controllerText.isEmpty || dropDownMenuCountValue.isEmpty) {
          UtilsFunctions.createToast(
              Translations.of(context)!.fillAllData);
          return;
        }

        if (controllerText.length < list[i].minLength) {
          UtilsFunctions.createToast("رقم العميل غير صحيح");
          return;
        }

        listFields.add(
          Fields(
            key: list[i].key,
            value: controllerText,
          ),
        );
      }

      if (paymentType == 3) {
        inqueryAmount = amountController.text;
      }
    }

    /// ======================
    /// BUILD BODY
    /// ======================
    EnquiryBody enquiryBody = EnquiryBody(
      fields: listFields,
      MachineSerial: deviceId ?? "0000",
      currentServiceProviderId: int.tryParse(currentProviderID)!,
      inqueryAmount: inqueryAmount,
      serviceId: serviceID,
      CardCount: paymentType == 4 ? dropDownMenuCountValue : "1",
      serviceVersion: serviceVersion,

    );

    /// ======================
    /// SIDE EFFECTS
    /// ======================
    if (listFields.isNotEmpty) {
      _savePhone(serviceID, listFields.first.value);
    }

    /// ======================
    /// API CALL (ONCE)
    /// ======================

    debugPrint(
      'ENQUIRY BODY => ${jsonEncode(enquiryBody.toJson())}',
    );
    Progress.show(context);
    BlocProvider.of<ServicesCubit>(context).enquiryServices(
      context,
      "V1",
      enquiryBody,
      serviceID,
      serviceName,
      paymentType,
      "",
    );
  }

  Future<void> validateDynamic(List<Parameters> list) async {
    String? deviceId = await PlatformDeviceId.getDeviceId;

    List<Fields> listFields = [];
    String inquryAmount = "0";

    /// ======================
    /// VALIDATION + FIELDS
    /// ======================
    if (paymentType != 4) {
      for (int i = 0; i < list.length; i++) {
        final controllerText = _controllers!.elementAt(i).text;

        if (controllerText.isEmpty || dropDownMenuCountValue.isEmpty) {
          UtilsFunctions.createToast(
              Translations.of(context)!.fillAllData);
          return;
        }

        if (controllerText.length < (list[i].minLength ?? 0)) {
          UtilsFunctions.createToast("رقم العميل غير صحيح");
          return;
        }

        listFields.add(
          Fields(
            key: list[i].key!,
            value: controllerText,
          ),
        );
      }

      if (paymentType == 3) {
        inquryAmount = amountController.text;
      }
    }

    /// ======================
    /// BUILD BODY
    /// ======================
    EnquiryBody enquiryBody = EnquiryBody(
      fields: listFields,
      MachineSerial: deviceId ?? "0000",
      // currentServiceProviderId:int.tryParse(currentProviderID)!,
      currentServiceProviderId:0,
      inqueryAmount: inquryAmount,
      serviceId: serviceID,
      CardCount: paymentType == 4 ? dropDownMenuCountValue : "1",
      serviceVersion: serviceVersion,);

    /// ======================
    /// SIDE EFFECT
    /// ======================
    if (listFields.isNotEmpty) {
      _savePhone(serviceID, listFields.first.value);
    }

    /// ======================
    /// API CALL (ONCE)
    /// ======================
    Progress.show(context);
    BlocProvider.of<ServicesCubit>(context).enquiryServices(
      context,
      "V1",
      enquiryBody,
      serviceID,
      serviceName,
      paymentType,
      "",
    );
  }


 /* validateDynamic(List<Parameters> list) async {
    String? deviceId = await PlatformDeviceId.getDeviceId;
    List<Fields> listFields = [];
    if (paymentType != 4) {
      for (int i = 0; i < list.length; i++) {
        if (_controllers!.elementAt(i).text.isEmpty ||
            dropDownMenuCountValue.isEmpty) {
          UtilsFunctions.createToast(Translations.of(context)!.fillAllData);
          break;
        } else if (_controllers!.elementAt(i).text.length < list[i].minLength!) {
          UtilsFunctions.createToast("رقم العميل غير صحيح");
          break;
        } else {
          Fields fields =
              // Fields(id: list[i].id, value: _controllers!.elementAt(i).text);
              Fields(key: list[i].key!, value: _controllers!.elementAt(i).text);
          listFields.add(fields);
        }
      }
      String inquryAmount = "0";
      if (paymentType == 3) {
        inquryAmount = amountController.text;
      } else {
        inquryAmount = "0";
      }
      EnquiryBody enquiryBody = EnquiryBody(
          fields: listFields,
          MachineSerial: deviceId ?? "0000",
          // currentServiceProviderId: int.parse(currentProviderID),
          currentServiceProviderId: 0,
          inqueryAmount: inquryAmount,
          serviceId: serviceID,
          // khalesElectricityCard: KhalesElectricityCard(
          //     billingAcct: "", cardData: "", COMPANY_IDENTIFIER: ''),
          CardCount: paymentType == 4 ? dropDownMenuCountValue : "1",
          serviceVersion: serviceVersion);

      // enquiryBody.fields.forEach((element) {
      //   // print(element.id);
      //   print("element.key: ${element.key}");
      //   print("element.value: ${element.value}");
      // });
      _savePhone(serviceID, listFields[0].value);
      Progress.show(context);
      BlocProvider.of<ServicesCubit>(context).enquiryServices(
          context, "V1", enquiryBody, serviceID, serviceName, paymentType, "");
    } else {
      String inquryAmount = "0";

      EnquiryBody enquiryBody = EnquiryBody(
          fields: listFields,
          MachineSerial: deviceId ?? "0000",
          // currentServiceProviderId: int.parse(currentProviderID),
          currentServiceProviderId: 0,
          inqueryAmount: inquryAmount,
          serviceId: serviceID,
          // khalesElectricityCard: KhalesElectricityCard(
          //     billingAcct: "", cardData: "", COMPANY_IDENTIFIER: ''),
          CardCount: paymentType == 4 ? dropDownMenuCountValue : "1",
          serviceVersion: serviceVersion);



      Progress.show(context);
      BlocProvider.of<ServicesCubit>(context).enquiryServices(
          context, "V1", enquiryBody, serviceID, serviceName, paymentType, "");
    }
  }*/

  void _savePhone(serviceId,number) async {
      await PhoneStorage.savePhone(number, serviceId);

    }

}
