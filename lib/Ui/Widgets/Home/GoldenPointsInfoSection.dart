import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;
import 'package:mogapayment/Cubit/SellersCubit/sellers_cubit.dart';
import 'package:mogapayment/Ui/Screens/Home/MainHome.dart';
import 'package:mogapayment/Ui/Widgets/Home/BatteryIndicator.dart';
import 'package:mogapayment/Utils/Colors/GeneralColor.dart';
import 'package:mogapayment/Utils/FontSizeFile.dart';
import 'package:mogapayment/Utils/Language/translation_strings.dart';

import '../../../Model/Body/SellersBody/GetGoldenPointsReportsBody.dart';
import '../../../Model/Response/SellersResponse/GoldenPionts/GoldenPointsCreditResponse.dart';
import '../../../Repositry/SellersRepositry.dart';
import '../../Utils/Progress.dart';
import '../../Utils/RoundedButton.dart';
import '../../Utils/UtilsFunctions.dart';

class GoldenPointsInfoSection extends StatefulWidget {
  GoldenPointsData data;

  GoldenPointsInfoSection(this.data);

  @override
  _GoldenPointsInfoSection createState() => _GoldenPointsInfoSection(data);
}

class _GoldenPointsInfoSection extends State<GoldenPointsInfoSection> {
  GoldenPointsData data;

  _GoldenPointsInfoSection(this.data);

  String fromDate = "";
  String toDate = "";

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    return Container(
      margin: const EdgeInsets.fromLTRB(15, 0, 15, 0),
      child: Column(
        children: [
          Card(
            margin: const EdgeInsets.fromLTRB(0, 10, 0, 5),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15.0),
            ),
            child: Container(
              padding: const EdgeInsets.fromLTRB(10, 15, 10, 15),
              child: Column(
                children: [
                  Align(
                    alignment: Alignment.topLeft,
                    child: InkWell(
                      onTap: () {
                        showDateRangeDialog(context, data.pointsOffersId!.toString());
                      },
                      child: Image.asset(
                        'assets/images/calendar2.png',
                        width: 35,
                        height: 35,
                      ),
                    ),
                  ),
                  Center(
                    child: Container(
                      margin: EdgeInsets.only(bottom: 10),
                      width: (screenWidth / 2) - 40,
                      child: Text(
                        data.pointsOffersName!,
                        style: TextStyle(
                            color: GeneralColor.appColor,
                            fontSize: FontSizeFile.s_size,
                            fontWeight: FontWeight.w700),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),

                  /*Container(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          child: Row(
                            children: [
                              Text(
                                'رصيد نقاطي'  ,
                                style: TextStyle(
                                    color: GeneralColor.secondColor,
                                    fontSize: FontSizeFile.xs_size,
                                    fontWeight: FontWeight.w700),
                                textAlign: TextAlign.center,
                              ),
                              Text(
                                ' : ',
                                style: TextStyle(
                                    color: GeneralColor.secondColor,
                                    fontSize: FontSizeFile.s_size,
                                    fontWeight: FontWeight.w700),
                                textAlign: TextAlign.center,
                              ), Text(
                                '${data.goldenPointsCredit!}',
                                style: TextStyle(
                                    color: GeneralColor.secondColor,
                                    fontSize: FontSizeFile.xs_size,
                                    fontWeight: FontWeight.w700),
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                        ),

                       Expanded(child: data.goldenPointsCredit! == 100
                           ? Image.asset(
                         'assets/images/low_100_points.png',
                         width: (screenWidth / 2) ,
                         height: 70,
                         color: Colors.red,
                       )
                           : data.goldenPointsCredit! == 500
                           ? Image.asset(
                         'assets/images/medium_500_points.png',
                         width: (screenWidth / 2) ,
                         height: 70,
                         color: Colors.orange,
                       )
                           : data.goldenPointsCredit! == 1000
                           ? Image.asset(
                         'assets/images/full_1000_points.png',
                         width: (screenWidth / 2) ,
                         height: 70,
                         color: Colors.green,
                       )
                           : data.goldenPointsCredit! > 500
                           ? Image.asset(
                         'assets/images/above_500_points.png',
                         width: (screenWidth / 2) ,
                         height: 70,
                         color: Colors.green,
                       )
                           : data.goldenPointsCredit! > 100
                           ? Image.asset(
                         'assets/images/above_100_points.png',
                         width: (screenWidth / 2) ,
                         height: 70,
                         color: Colors.orange,
                       )
                           : Image.asset(
                         'assets/images/empty_points.png',
                         width: (screenWidth / 2) ,
                         height: 70,
                         color: Colors.red,
                       ),)
                      ],
                    ),
                  ),*/

                  // Container(
                  //   margin: const EdgeInsets.fromLTRB(0, 0, 0, 5),
                  //   child: Row(
                  //     children: [
                  //       Container(
                  //         width: (screenWidth / 2) - 40,
                  //         child: Text(
                  //           'اسم العرض',
                  //           style: TextStyle(
                  //               color: GeneralColor.black,
                  //               fontSize: FontSizeFile.xs_size,
                  //               fontWeight: FontWeight.bold),
                  //           textAlign: TextAlign.center,
                  //         ),
                  //       ),
                  //       Text(
                  //         ":",
                  //         style: TextStyle(
                  //           color: GeneralColor.black,
                  //           fontSize: FontSizeFile.xs_size,
                  //         ),
                  //         textAlign: TextAlign.center,
                  //       ),
                  //       Container(
                  //         width: (screenWidth / 2) - 40,
                  //         child: Text(
                  //           data.pointsOffersName!,
                  //           style: TextStyle(
                  //             color: GeneralColor.black,
                  //             fontSize: FontSizeFile.xs_size,
                  //           ),
                  //           textAlign: TextAlign.center,
                  //         ),
                  //       ),
                  //     ],
                  //   ),
                  // ),
                  //
                  // Container(
                  //   margin: const EdgeInsets.fromLTRB(0, 0, 0, 5),
                  //   child: Row(
                  //     children: [
                  //       Container(
                  //         width: (screenWidth / 2) - 40,
                  //         child: Text(
                  //           'نقاط العرض',
                  //           style: TextStyle(
                  //               color: GeneralColor.black,
                  //               fontSize: FontSizeFile.xs_size,
                  //               fontWeight: FontWeight.bold),
                  //           textAlign: TextAlign.center,
                  //         ),
                  //       ),
                  //       Text(
                  //         ":",
                  //         style: TextStyle(
                  //           color: GeneralColor.black,
                  //           fontSize: FontSizeFile.xs_size,
                  //         ),
                  //         textAlign: TextAlign.center,
                  //       ),
                  //       Container(
                  //         width: (screenWidth / 2) - 40,
                  //         child: Text(
                  //          '${data.offerNumberOfPoints}',
                  //           style: TextStyle(
                  //             color: GeneralColor.black,
                  //             fontSize: FontSizeFile.xs_size,
                  //           ),
                  //           textAlign: TextAlign.center,
                  //         ),
                  //       ),
                  //     ],
                  //   ),
                  // ),
                  //
                  // Container(
                  //   margin: const EdgeInsets.fromLTRB(0, 0, 0, 5),
                  //   child: Row(
                  //     children: [
                  //       Container(
                  //         width: (screenWidth / 2) - 40,
                  //         child: Text(
                  //           'رصيد نقاطي',
                  //           style: TextStyle(
                  //               color: GeneralColor.black,
                  //               fontSize: FontSizeFile.xs_size,
                  //               fontWeight: FontWeight.bold),
                  //           textAlign: TextAlign.center,
                  //         ),
                  //       ),
                  //       Text(
                  //         ":",
                  //         style: TextStyle(
                  //           color: GeneralColor.black,
                  //           fontSize: FontSizeFile.xs_size,
                  //         ),
                  //         textAlign: TextAlign.center,
                  //       ),
                  //       Container(
                  //         width: (screenWidth / 2) - 40,
                  //         child: Text(
                  //           '${data.goldenPointsCredit}',
                  //           style: TextStyle(
                  //             color: GeneralColor.black,
                  //             fontSize: FontSizeFile.xs_size,
                  //           ),
                  //           textAlign: TextAlign.center,
                  //         ),
                  //       ),
                  //     ],
                  //   ),
                  // ),
                  //
                  // Container(
                  //   margin: const EdgeInsets.symmetric(horizontal: 25,vertical: 5),
                  //   child: Divider(
                  //     height: 1.5,
                  //     color: GeneralColor.appColor,
                  //   ),
                  // ),
                  // Center(child: Text(
                  //   'القوائم',
                  //   style: TextStyle(
                  //       color: GeneralColor.black,
                  //       fontSize: FontSizeFile.m_size,
                  //       fontWeight: FontWeight.bold),
                  //   textAlign: TextAlign.center,
                  // ),),

                  ListView.builder(
                    reverse: true,
                    physics: const NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemCount: data.allcategories!.length,
                    itemBuilder: (context, index) => BatteryIndicator(
                      goldenPointsCredit: data.goldenPointsCredit!,
                      numberOfPoints:
                          data.allcategories![index].numberOfPoints!,
                      onFullTap: () {
                        _showConvertDialog(data.allcategories![index].amount,
                            data.pointsOffersId, data.allcategories![index].id);
                        print("🎉 البطارية فل! نفذ الأكشن المطلوب");
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showConvertDialog(amount, pointsOfferId, offerCategoryId) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        title: Center(child: const Text("تأكيد التحويل")),
        content: Directionality(
            textDirection: TextDirection.rtl,
            child: Text(
                'سيتم تحويل مبلغ ${amount.toStringAsFixed(2)} إلى رصيدك.')),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text(
              "إلغاء",
              style: TextStyle(
                  color: Colors.red, fontSize: 14, fontWeight: FontWeight.w700),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(ctx);
              transferGoldenPointsApi(pointsOfferId, offerCategoryId);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green, // لون الزرار
              foregroundColor: Colors.white, // لون النص
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: const Text(
              "تحويل",
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
  }

  transferPoints(pointsOfferId, offerCategoryId) async {
    Progress.show(context);
    try {
      http.Response response =
          await transferGoldenPointsApi(pointsOfferId, offerCategoryId);
      var parsed = json.decode(response.body);
      int statusCode = response.statusCode;
      print("responseCode: $statusCode");

      if (statusCode == 200) {
        Progress.dismiss();
        if (parsed["Code"] == 200) {
          print("statusCode: ${parsed["Code"]}");
          UtilsFunctions.createToast(parsed["Message"]);

          Future.delayed(const Duration(milliseconds: 1000), () {
            Navigator.push(
                context, MaterialPageRoute(builder: (context) => MainHome()));
          });
        } else {
          if (parsed["Message"].toString().contains("التحويل غير متاح") ||
              parsed["Message"]
                  .toString()
                  .contains("notpossibletransfermerchant")) {
          } else {
            UtilsFunctions.createToast(parsed["Message"]);
          }
        }
      } else {
        Progress.dismiss();
        UtilsFunctions.createToast(parsed["Message"]);
      }
    } catch (ex) {
      Progress.dismiss();
      UtilsFunctions.createToast(Translations.of(context)!.errorPleaseTryAgain);
    }
  }

  void showDateRangeDialog(BuildContext context, String offerId) {
    double screenWidth = MediaQuery.of(context).size.width;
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

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: Colors.orange, width: 2),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // من الفترة
            Align(
              alignment: Alignment.centerRight,
              child: Text(
                'من الفترة',
                style: TextStyle(
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            const SizedBox(height: 8),
            Container(
              margin: const EdgeInsets.fromLTRB(0, 2, 0, 10),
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
                      'assets/images/calendar2.png',
                      width: 25,
                      height: 25,
                    ),
                    onTap: () {
                      _selectedDateFrom(context);
                    },
                  )
                ],
              ),
            ),

            // الي الفترة
            Align(
              alignment: Alignment.centerRight,
              child: Text(
                'الي الفترة',
                style: TextStyle(
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            const SizedBox(height: 8),
            Container(
              margin: const EdgeInsets.fromLTRB(0, 2, 0, 10),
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
                      'assets/images/calendar2.png',
                      width: 25,
                      height: 25,
                    ),
                    onTap: () {
                      _selectedDateTo(context);
                    },
                  )
                ],
              ),
            ),


            // زر البحث
            Container(
              margin: const EdgeInsets.fromLTRB(0, 10, 0, 10),
              child: RoundedButton(
                Translations.of(context)!.showReports,
                    () {
                  Navigator.pop(ctx);
                      GetGoldenPointsReports(fromDate, toDate, offerId);
                },
                GeneralColor.appColor,
                GeneralColor.white,
              ),
            )
          ],
        ),
      ),
    );
  }

  GetGoldenPointsReports(String fromDate, String toDate, String offerId) {

    GetGoldenPointsReportsBody body = GetGoldenPointsReportsBody(
        dateFrom: fromDate, dateTo: toDate, pointsOffersId: offerId);

    Progress.show(context);
    BlocProvider.of<SellersCubit>(context).getGoldenPointsCreditMovementsReport(context,body);
  }

  _selectedDateFrom(BuildContext context)  {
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
}

/*Column(
                            children: [
                             /* Container(
                                margin: const EdgeInsets.fromLTRB(0, 0, 0, 5),
                                child: Row(
                                  children: [
                                    Container(
                                      width: (screenWidth / 2) - 40,
                                      child: Text(
                                        'القائمة',
                                        style: TextStyle(
                                            color: GeneralColor.black,
                                            fontSize: FontSizeFile.xs_size,
                                            fontWeight: FontWeight.bold),
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                    Text(
                                      ":",
                                      style: TextStyle(
                                        color: GeneralColor.black,
                                        fontSize: FontSizeFile.xs_size,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                    Container(
                                      width: (screenWidth / 2) - 40,
                                      child: Text(
                                        '${data.allcategories![index].category}',
                                        style: TextStyle(
                                          color: GeneralColor.black,
                                          fontSize: FontSizeFile.xs_size,
                                        ),
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                  ],
                                ),
                              ),*/

                              /*Container(
                            margin: const EdgeInsets.fromLTRB(0, 0, 0, 5),
                            child: Row(
                              children: [
                                Container(
                                  width: (screenWidth / 2) - 40,
                                  child: Text(
                                    'القيمة',
                                    style: TextStyle(
                                        color: GeneralColor.black,
                                        fontSize: FontSizeFile.xs_size,
                                        fontWeight: FontWeight.bold),
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                                Text(
                                  ":",
                                  style: TextStyle(
                                    color: GeneralColor.black,
                                    fontSize: FontSizeFile.xs_size,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                                Container(
                                  width: (screenWidth / 2) - 40,
                                  child: Text(
                                    '${ data.allcategories![index].amount}',
                                    style: TextStyle(
                                      color: GeneralColor.black,
                                      fontSize: FontSizeFile.xs_size,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                              ],
                            ),
                          ),*/
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Container(
                                    width: (screenWidth / 2) - 40,

                                   child:Row(
                                    children: [
                                      Text(
                                        'نقاط التحويل'  ,
                                        style: TextStyle(
                                            color: GeneralColor.secondColor,
                                            fontSize: FontSizeFile.s_size,
                                            fontWeight: FontWeight.w700),
                                        textAlign: TextAlign.center,
                                      ),
                                      Text(
                                        ' : ',
                                        style: TextStyle(
                                            color: GeneralColor.secondColor,
                                            fontSize: FontSizeFile.s_size,
                                            fontWeight: FontWeight.w700),
                                        textAlign: TextAlign.center,
                                      ), Text(
                                        '${data.allcategories![index].numberOfPoints!}',
                                        style: TextStyle(
                                            color: GeneralColor.secondColor,
                                            fontSize: FontSizeFile.s_size,
                                            fontWeight: FontWeight.w700),
                                        textAlign: TextAlign.center,
                                      ),
                                    ],
                                  ),),

                                  data.goldenPointsCredit! >=
                                      data.allcategories![index].numberOfPoints!
                                      ?  InkWell(
                                    child: Image.asset('assets/images/transfer_icon.png',
                                    width: 30,height: 30,),

                                  ): SizedBox(),

                                ],
                              ),
                              Container(
                                width: screenWidth/2,
                                margin: const EdgeInsets.symmetric(
                                    horizontal: 25, vertical: 5),
                                child: Divider(
                                  height: 1.5,
                                  color: GeneralColor.appColor,
                                ),
                              ),
                             /* Container(
                                margin: const EdgeInsets.fromLTRB(0, 0, 0, 5),
                                child: Row(
                                  children: [
                                    Container(
                                      width: (screenWidth / 2) - 40,
                                      child: Text(
                                        'نقاط التحويل',
                                        style: TextStyle(
                                            color: GeneralColor.black,
                                            fontSize: FontSizeFile.xs_size,
                                            fontWeight: FontWeight.bold),
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                    Text(
                                      ":",
                                      style: TextStyle(
                                        color: GeneralColor.black,
                                        fontSize: FontSizeFile.xs_size,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                    Container(
                                      width: (screenWidth / 2) - 40,
                                      child: Text(
                                        '${data.allcategories![index].numberOfPoints}',
                                        style: TextStyle(
                                          color: GeneralColor.black,
                                          fontSize: FontSizeFile.xs_size,
                                        ),
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              data.goldenPointsCredit! >=
                                      data.allcategories![index].numberOfPoints!
                                  ? Center(
                                      child: Container(
                                        width: (screenWidth / 2) - 40,
                                        height: 40,
                                        margin: EdgeInsets.all(5),
                                        child: RoundedButton(
                                          'تحويل نقاطي',
                                          () {
                                            transferPoints(data.pointsOffersId,
                                                data.allcategories![index].id);
                                          },
                                          Colors.green,
                                          GeneralColor.white,
                                        ),
                                      ),
                                    )
                                  : SizedBox(),
                              Container(
                                margin: const EdgeInsets.symmetric(
                                    horizontal: 25, vertical: 5),
                                child: Divider(
                                  height: 1.5,
                                  color: GeneralColor.appColor,
                                ),
                              ),*/
                            ],
                          )*/
