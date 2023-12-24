import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_native_contact_picker/flutter_native_contact_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:skycash/Datebase/Entity/Parameter.dart';
import 'package:skycash/Ui/Screens/Services/Contacts.dart';
import 'package:skycash/Utils/Colors/GeneralColor.dart';
import 'package:skycash/Utils/FontSizeFile.dart';

class ParameterTile extends StatefulWidget {
  Parameter parameter;
  TextEditingController controller;
  String serviceID;
  String serviceName;
  String currentProviderID;
  String providerID;
  String providerName;
  String categoryID;
  String categoryName;
  int index;
  int paymentType;

  ParameterTile(
      this.parameter,
      this.controller,
      this.serviceID,
      this.serviceName,
      this.currentProviderID,
      this.providerID,
      this.providerName,
      this.categoryID,
      this.categoryName,
      this.index,
      this.paymentType);

  @override
  _ParameterTile createState() => _ParameterTile(
      parameter,
      controller,
      serviceID,
      serviceName,
      currentProviderID,
      providerID,
      providerName,
      categoryID,
      categoryName,
      index,
      paymentType);
}

class _ParameterTile extends State<ParameterTile> {
  Parameter parameter;
  TextEditingController controller;
  late TextInputType textInputType;
  String serviceID;
  String serviceName;
  String currentProviderID;
  String providerID;
  String providerName;
  String categoryID;
  String categoryName;
  int index;
  int paymentType;

  int max = 0;
  final FlutterContactPicker _contactPicker = new FlutterContactPicker();
  Contact? _contact;
  _ParameterTile(
      this.parameter,
      this.controller,
      this.serviceID,
      this.serviceName,
      this.currentProviderID,
      this.providerID,
      this.providerName,
      this.categoryID,
      this.categoryName,
      this.index,
      this.paymentType);

  @override
  void initState() {
    if (parameter.controleType == 0 || parameter.controleType == 3) {
      textInputType = TextInputType.number;
    } else {
      textInputType = TextInputType.text;
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    return Container(
      margin: const EdgeInsets.fromLTRB(0, 10, 0, 10),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: size.width,
            margin: const EdgeInsets.fromLTRB(2, 0, 2, 5),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  parameter.nameAr,
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: FontSizeFile.xs_size,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                parameter.controleType == 3
                    ? InkWell(
                        child: Image.asset(
                          'assets/images/contact.png',
                          width: 30,
                          height: 30,
                        ),
                        onTap: () async {
                          Permission permission = Permission.contacts;
                          permission.request();
                          Contact? contact =
                              await _contactPicker.selectContact();

                          setState(() {
                            _contact = contact;
                            controller.text = _contact!.phoneNumbers![0];
                            if (controller.text.isNotEmpty) {
                              controller.text = controller.text
                                  .replaceAll(" ", "")
                                  .replaceAll(".", "")
                                  .replaceAll("-", "")
                                  .replaceAll("+2", "")
                                  .replaceAll("+", "");
                              if (controller.text.startsWith("002")) {
                                controller.text = controller.text.substring(2);
                              }
                            }
                          });
                        },
                      )
                    : Container(),
              ],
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
                  color: (max == parameter.maxLength) ||
                          (max == parameter.minLength)
                      ? Colors.green
                      : GeneralColor.appColor),
            ),
            child: Center(
              child: TextField(
                onChanged: (v) {
                  setState(() {
                    max = v.length;
                  });
                },
                maxLength: parameter.maxLength,
                // inputFormatters: <TextInputFormatter>[
                //   FilteringTextInputFormatter.allow(RegExp("[0-9]")),
                // ],
                style: TextStyle(
                    color: GeneralColor.black,
                    fontWeight: FontWeight.bold,
                    fontSize: FontSizeFile.l_size),
                textAlign: TextAlign.center,
                controller: controller,
                keyboardType: textInputType,
                decoration: const InputDecoration(
                  counterText: "",
                  border: InputBorder.none,
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
