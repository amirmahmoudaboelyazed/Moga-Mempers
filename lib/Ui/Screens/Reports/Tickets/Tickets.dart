import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:mogapayment/Repositry/SellersRepositry.dart';
import 'package:mogapayment/Ui/Screens/Home/Home.dart';
import 'package:mogapayment/Ui/Screens/Reports/ReportsCategory.dart';
import 'package:mogapayment/Ui/Screens/Reports/Tickets/TicketsResult.dart';
import 'package:mogapayment/Ui/Utils/AppBarCustom.dart';
import 'package:mogapayment/Ui/Utils/GeneralInputField.dart';
import 'package:mogapayment/Ui/Utils/Progress.dart';
import 'package:mogapayment/Ui/Utils/RoundedButton.dart';
import 'package:mogapayment/Ui/Utils/UtilsFunctions.dart';
import 'package:mogapayment/Utils/Colors/GeneralColor.dart';
import 'package:mogapayment/Utils/Common.dart';
import 'package:mogapayment/Utils/FontSizeFile.dart';
import 'package:mogapayment/Utils/Language/translation_strings.dart';
import 'package:http/http.dart' as http;
import '../../../../Model/Body/Tickets/get_all_tickets.dart';
import '../../../../Model/Response/Tickets/all_tickets_report.dart';
import '../../../../Model/Response/Tickets/ticket_types.dart';
import '../../Authoriation/Login.dart';

class Tickets extends StatefulWidget {
  @override
  _Tickets createState() => _Tickets();
}

class _Tickets extends State<Tickets> {
  String fromDate = "";
  String toDate = "";

  String dropDownTicketTypeId = "";
  String dropDownTicketType = "";
  List<Map<String, dynamic>> TicketStatus = [
    {"id": "0", "name": "معلقة"},
    {"id": "1", "name": "تم التسليم"},
    {"id": "2", "name": "مغلقة"},
    {"id": "3", "name": "تم الحل"},
  ];

  @override
  void initState() {
    super.initState();
    DateTime now = DateTime.now();
    String month = now.month.toString();
    if (month.length == 1) {
      month = "0$month";
    }
    String day = now.day.toString();
    if (day.length == 1) {
      day = "0$day";
    }
    fromDate = "${now.year}-$month-$day";
    toDate = "${now.year}-$month-$day";
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;

    MediaQueryData mediaQuery = MediaQuery.of(context);
    double marginTop = mediaQuery.padding.top;
    return Scaffold(
      backgroundColor: GeneralColor.wGrey,
      body: Column(children: [
        Container(
          margin: EdgeInsets.fromLTRB(0, marginTop, 0, 0),
          child: AppBarCustom(Translations.of(context)!.showTickets, () {
            Navigator.pop(context);
          }),
        ),
        Expanded(
          child: SingleChildScrollView(
            child: Container(
              margin: const EdgeInsets.fromLTRB(20, 20, 20, 0),
              child: Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10.0),
                ),
                child: Container(
                  padding: const EdgeInsets.all(15),
                  child: Column(
                    children: [
                      Container(
                        margin: const EdgeInsets.fromLTRB(5, 10, 5, 0),
                        width: screenWidth,
                        child: Text(
                          Translations.of(context)!.from,
                          style: TextStyle(
                            color: GeneralColor.black,
                            fontSize: FontSizeFile.m_size,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Container(
                        margin: const EdgeInsets.fromLTRB(0, 2, 0, 20),
                        width: screenWidth,
                        decoration: BoxDecoration(
                          color: GeneralColor.white,
                          borderRadius: BorderRadius.circular(10.0),
                          shape: BoxShape.rectangle,
                          border: Border.all(
                              width: 2, color: GeneralColor.secondColor),
                        ),
                        padding: const EdgeInsets.all(10),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              fromDate,
                              style: TextStyle(
                                color: GeneralColor.black,
                                fontSize: FontSizeFile.s_size,
                              ),
                            ),
                            InkWell(
                              child: Image.asset(
                                'assets/images/calendar.png',
                                width: 20,
                                height: 20,
                              ),
                              onTap: () {
                                _selectedDateFrom(context);
                              },
                            )
                          ],
                        ),
                      ),
                      Container(
                        margin: const EdgeInsets.fromLTRB(5, 0, 5, 0),
                        width: screenWidth,
                        child: Text(
                          Translations.of(context)!.to,
                          style: TextStyle(
                            color: GeneralColor.black,
                            fontSize: FontSizeFile.m_size,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Container(
                        margin: const EdgeInsets.fromLTRB(0, 2, 0, 20),
                        width: screenWidth,
                        decoration: BoxDecoration(
                          color: GeneralColor.white,
                          borderRadius: BorderRadius.circular(10.0),
                          shape: BoxShape.rectangle,
                          border: Border.all(
                              width: 2, color: GeneralColor.secondColor),
                        ),
                        padding: const EdgeInsets.all(10),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              toDate,
                              style: TextStyle(
                                color: GeneralColor.black,
                                fontSize: FontSizeFile.s_size,
                              ),
                            ),
                            InkWell(
                              child: Image.asset(
                                'assets/images/calendar.png',
                                width: 20,
                                height: 20,
                              ),
                              onTap: () {
                                _selectedDateTo(context);
                              },
                            )
                          ],
                        ),
                      ),
                      Column(
                        children: [
                          Container(
                            width: screenWidth,
                            child: Text(
                              Translations.of(context)!.ticketType,
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: FontSizeFile.s_size,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            margin: const EdgeInsets.fromLTRB(2, 0, 2, 5),
                          ),
                          Container(
                            height: 50,
                            decoration: BoxDecoration(
                              color: GeneralColor.white,
                              borderRadius: BorderRadius.circular(10.0),
                              shape: BoxShape.rectangle,
                              border: Border.all(
                                  width: 2, color: GeneralColor.secondColor),
                            ),
                            child: Center(
                              child: Padding(
                                padding:
                                    const EdgeInsets.only(left: 10, right: 10),
                                child: DropdownButton(
                                    underline: const SizedBox(),
                                    hint: Center(
                                      child: Text(
                                        dropDownTicketType,
                                        style: TextStyle(
                                            color: GeneralColor.black,
                                            fontSize: FontSizeFile.xs_size,
                                            fontWeight: FontWeight.bold),
                                      ),
                                    ),
                                    isExpanded: true,
                                    items: TicketStatus.map((data) {
                                      return DropdownMenuItem(
                                        onTap: () {
                                          setState(() {
                                            dropDownTicketType = data["name"];
                                          });
                                        },
                                        child: Center(
                                            child: Text(
                                          data["name"],
                                        )),
                                        value: data["id"],
                                      );
                                    }).toList(),
                                    onChanged: (value) {
                                      setState(() {
                                        dropDownTicketTypeId = value.toString();
                                      });
                                    }),
                              ),
                            ),
                          ),
                        ],
                      ),
                      Container(
                        margin: const EdgeInsets.fromLTRB(0, 20, 0, 10),
                        child: RoundedButton(
                          Translations.of(context)!.showTickets,
                          () {
                            getAllTickets();
                          },
                          GeneralColor.appColor,
                          GeneralColor.white,
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ]),
    );
  }

  _selectedDateFrom(BuildContext context) async {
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
          fromDate = pickedDate.year.toString() + "-" + month + "-" + day;
        });
      }
      //do whatever you want
    });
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
          toDate = pickedDate.year.toString() + "-" + month + "-" + day;
        });
      }
      //do whatever you want
    });
  }

  getAllTickets() async {
    if (dropDownTicketTypeId.isEmpty) {
      UtilsFunctions.createToast(Translations.of(context)!.fillAllData);
    } else {
      try {
        Progress.show(context);
        AllTicketsReportBody body = AllTicketsReportBody(
            dateFrom: fromDate,
            dateTo: toDate,
            ticketStatus: dropDownTicketTypeId);
        http.Response response = await getAllTicketsReportApi(body);
        int statusCode = response.statusCode;
        Progress.dismiss();
        AllTicketsReport allTicketsReport =
            allTicketsReportFromJson(response.body);
        if (statusCode == 200) {
          if (allTicketsReport.code == 200) {
            Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) =>
                        TicketsResult(allTicketsReport.data)));
          } else {
            UtilsFunctions.createToast(allTicketsReport.message);
          }
        } else if (statusCode == 401) {
          Common.logout();
          Navigator.pushAndRemoveUntil<dynamic>(
            context,
            MaterialPageRoute<dynamic>(
              builder: (BuildContext context) => Login(),
            ),
            (route) => false,
          );
        } else {
          UtilsFunctions.createToast(allTicketsReport.message);
        }
      } catch (ex) {
        Progress.dismiss();
        print(ex);
        UtilsFunctions.createToast(ex.toString());
      }
    }
  }
}
