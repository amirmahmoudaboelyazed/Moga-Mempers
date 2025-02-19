import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mogapayment/Cubit/ReportsCubit/ReportsCubit.dart';
import 'package:mogapayment/Model/Body/ReportsBody/CreditMovementsReportBody.dart';
import 'package:mogapayment/Model/Body/ReportsBody/NewReports/CreditMovementsReportNewBody.dart';
import 'package:mogapayment/Ui/Screens/Reports/NewCreditReports/CreditMovementsReportResultNew.dart';
import 'package:mogapayment/Ui/Utils/AppBarCustom.dart';
import 'package:mogapayment/Ui/Utils/Progress.dart';
import 'package:mogapayment/Ui/Utils/RoundedButton.dart';
import 'package:mogapayment/Utils/Colors/GeneralColor.dart';
import 'package:mogapayment/Utils/FontSizeFile.dart';
import 'package:mogapayment/Utils/Language/translation_strings.dart';

import '../../../../Model/Response/HomeResponse/credit_response.dart';
import '../../../../Repositry/SellersRepositry.dart';
import '../../../Utils/UtilsFunctions.dart';

class CreditMovementsReportNew extends StatefulWidget {
  final String userCode;

  const CreditMovementsReportNew({Key? key, required this.userCode})
      : super(key: key);

  @override
  _CreditMovementsReportNew createState() => _CreditMovementsReportNew();
}

class _CreditMovementsReportNew extends State<CreditMovementsReportNew> {
  String fromDate = "";
  String toDate = "";
  CreditResponse? creditResponse;
  String dropDownTypeId = '';
  String dropDownPayType = '';

  getCredit() {
    getCreditApi().then((value) {
      setState(() {
        creditResponse = value;
        dropDownPayType = creditResponse!.data[0].key;
        dropDownTypeId = creditResponse!.data[0].value;
        print(creditResponse);
      });
    }).catchError((onError) {
      getCredit();
      print(onError);
    });
  }

  @override
  void initState() {
    super.initState();
    getCredit();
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
    Size size = MediaQuery.of(context).size;
    MediaQueryData mediaQuery = MediaQuery.of(context);
    double marginTop = mediaQuery.padding.top;
    double screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
        backgroundColor: GeneralColor.white,
        body: Column(
          children: [
            Container(
              margin: EdgeInsets.fromLTRB(0, marginTop, 0, 10),
              child: AppBarCustom(
                Translations.of(context)!.transactionsReports,
                () {
                  Navigator.pop(context);
                },
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Container(
                  margin: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                  decoration: BoxDecoration(
                    border: Border.all(width: 2, color: GeneralColor.appColor),
                    borderRadius: BorderRadius.circular(15.0),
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
                              fontSize: FontSizeFile.s_size,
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
                              fontSize: FontSizeFile.s_size,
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
                              width: size.width,
                              child: Text(
                                Translations.of(context)!.creditType,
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
                                child: creditResponse == null
                                    ? const CircularProgressIndicator()
                                    : Padding(
                                        padding: const EdgeInsets.only(
                                            left: 10, right: 10),
                                        child: DropdownButton(
                                            underline: const SizedBox(),
                                            hint: Center(
                                              child: Text(
                                                dropDownPayType,
                                                style: TextStyle(
                                                    color: GeneralColor.black,
                                                    fontSize:
                                                        FontSizeFile.xs_size,
                                                    fontWeight:
                                                        FontWeight.bold),
                                              ),
                                            ),
                                            isExpanded: true,
                                            items: creditResponse!.data
                                                .map((data) {
                                              return DropdownMenuItem(
                                                onTap: () {
                                                  setState(() {
                                                    dropDownPayType = data.key;
                                                  });
                                                },
                                                child: Center(
                                                    child: Text(
                                                  data.key,
                                                )),
                                                value: data.value,
                                              );
                                            }).toList(),
                                            onChanged: (value) {
                                              setState(() {
                                                dropDownTypeId =
                                                    value.toString();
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
                            Translations.of(context)!.showReports,
                            () {
                              _getReports();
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
          ],
        ));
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

  _getReports() {
    if (dropDownTypeId.isEmpty) {
      UtilsFunctions.createToast("أختر نوع الرصيد");
    } else {
      int userCode=int.parse(widget.userCode.isEmpty ? "0" : widget.userCode);
      int creditType=int.parse(dropDownTypeId);
      // Navigator.push(
      //   context,
      //   MaterialPageRoute(
      //     builder: (context) => CreditMovementsReportResultNew(
      //       fromDate: fromDate,
      //       toDate: toDate,
      //       userCode: userCode,
      //       creditType: creditType,
      //     ),
      //   ),
      // );
      CreditMovementsReportNewBody body = CreditMovementsReportNewBody(
          dateFrom: fromDate,
          dateTo: toDate,
          userCode: userCode,
          creditType: creditType,
          skip: 1,
          pageSize: 10);
      Progress.show(context);
      BlocProvider.of<ReportsCubit>(context).getCreditMovementReportsNew(
        context,
        body,
      );
    }
  }
}
