import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_native_contact_picker/flutter_native_contact_picker.dart';
import 'package:flutter_typeahead/flutter_typeahead.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:mogapayment/Datebase/Entity/Parameter.dart';
import 'package:mogapayment/Utils/Colors/GeneralColor.dart';
import 'package:mogapayment/Utils/FontSizeFile.dart';

import '../../../Utils/PhoneStorage.dart';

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

  late String toDate;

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

  List<String> _suggestions = [];
  bool _isCorrect = false;
  bool _hasInput = false;

  @override
  void initState() {
    DateTime now = DateTime.now();
    String month = now.month.toString();
    if (month.length == 1) {
      month = "0$month";
    }
    String day = now.day.toString();
    if (day.length == 1) {
      day = "0$day";
    }
    toDate = "${now.year}$month$day";
    print("serviceID: ${serviceID}");
    print("controleType: ${parameter.controleType}");
    if (parameter.controleType == 0 ||
        parameter.controleType == 3 ||
        parameter.controleType == 5) {
      textInputType = TextInputType.number;
    } else {
      textInputType = TextInputType.text;
    }
    _loadSuggestions();
    super.initState();
  }

  void _checkInput(String value) {
    setState(() {
      _hasInput = value.isNotEmpty;
      _isCorrect = value.length == parameter.minLength ||
          value.length <= parameter.maxLength &&
              value.length >= parameter.minLength;
    });
  }

  Future<void> _loadSuggestions() async {
    final phones = await PhoneStorage.getPhones(serviceID);
    setState(() {
      _suggestions = phones;
    });
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    return Container(
      margin: const EdgeInsets.fromLTRB(0, 10, 0, 3),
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
                parameter.controleType == 3 ||
                        parameter.nameAr == "رقم الموبايل"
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

          parameter.controleType == 4
              ? Container(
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
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: TextField(
                          onChanged: _checkInput,
                          maxLength: parameter.maxLength,
                          style: TextStyle(
                              color: GeneralColor.black,
                              fontWeight: FontWeight.bold,
                              fontSize: FontSizeFile.l_size),
                          textAlign: TextAlign.center,
                          controller: controller,
                          keyboardType: textInputType,
                          readOnly: true,
                          decoration: const InputDecoration(
                            counterText: "",
                            border: InputBorder.none,
                          ),
                        ),
                      ),
                      Container(
                        margin: EdgeInsetsDirectional.only(end: 15),
                        child: InkWell(
                          child: Image.asset(
                            'assets/images/calendar.png',
                            width: 20,
                            height: 20,
                          ),
                          onTap: () {
                            _selectedDateTo(context);
                          },
                        ),
                      )
                    ],
                  ),
                )
              : Container(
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
                    child: TypeAheadField(
                      minCharsForSuggestions: 3,
                      hideOnEmpty: true,
                      hideOnLoading: true,
                      textFieldConfiguration: TextFieldConfiguration(
                        // autofocus: true,
                        controller: controller,
                        textAlign: TextAlign.center,
                        maxLength: parameter.maxLength,
                        keyboardType: textInputType,
                        onChanged: (v) {
                          _checkInput(v);
                        },

                        style: TextStyle(
                          color: GeneralColor.black,
                          fontWeight: FontWeight.bold,
                          fontSize: FontSizeFile.l_size,
                        ),
                        decoration: const InputDecoration(
                          border: InputBorder.none,
                          counterText: "",
                        ),
                      ),
                      suggestionsCallback: (pattern) {
                        return _suggestions
                            .where((suggestion) => suggestion
                                .toLowerCase()
                                .contains(pattern.toLowerCase()))
                            .toList();
                      },
                      itemBuilder: (context, suggestion) {
                        return ListTile(
                          title: Text(suggestion.toString()),
                        );
                      },
                      onSuggestionSelected: (suggestion) {
                        controller.text = suggestion.toString();
                      },
                    ),
                    /*child: TextField(
                onChanged: _checkInput,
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
              ),*/
                  ),
                ),
          // SizedBox(height: 8.0),

          if (_hasInput)
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Icon(
                  _isCorrect ? Icons.check_box : Icons.highlight_remove_sharp,
                  color: _isCorrect ? Colors.green : Colors.red,
                ),
                SizedBox(width: 4.0),
                Text(
                  "${controller.text.length}/${controller.text.length > parameter.minLength ? parameter.maxLength : parameter.minLength}",
                  style:
                      TextStyle(color: _isCorrect ? Colors.green : Colors.red),
                ),
              ],
            ),
        ],
      ),
    );
  }

  _selectedDateTo(BuildContext context) async {
    showDatePicker(
        context: context,
        initialDate: DateTime.now(),
        firstDate: DateTime(2000, 1),
        lastDate: DateTime(2050, 1),
        builder: (context, picker) {
          return Theme(
            //TODO: change colors
            data: ThemeData.light().copyWith(
              colorScheme: ColorScheme.light(
                primary: GeneralColor.appColor,
                // onPrimary: Colors.white,
                surface: GeneralColor.appColor,
                // onSurface: Colors.black,
              ),
              // dialogBackgroundColor: Colors.white,
            ),
            child: picker!,
          );
        }).then((pickedDate) {
      if (pickedDate != null) {
        setState(() {
          String month = pickedDate.month.toString();
          if (month.length == 1) {
            month = "0" + month;
          }
          String day = pickedDate.day.toString();
          if (day.length == 1) {
            day = "0" + day;
          }

          toDate = pickedDate.year.toString() + month + day;
          controller.text = toDate;
        });
      }
      //do whatever you want
    });
  }
}
