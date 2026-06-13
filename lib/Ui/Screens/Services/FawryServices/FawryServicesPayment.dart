import 'dart:async';
import 'dart:developer';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mogapayment/Cubit/ServicesCubit/ServicesCubit.dart';
import 'package:mogapayment/Datebase/TransactionsDio.dart';
import 'package:mogapayment/Model/Body/FawryBody/FawryEnquiryBody.dart';
import 'package:mogapayment/Model/Body/FawryBody/FawryPaymentBody.dart';
import 'package:mogapayment/Model/General/DetailsPayModel.dart';
import 'package:mogapayment/Model/Response/ServicesResponse/CalculateFessResponse.dart'
as calculateFees;
import 'package:mogapayment/Model/Response/ServicesResponse/EnquiryResponse.dart';
import 'package:mogapayment/Repositry/ServicesRepositry.dart';
import 'package:mogapayment/Ui/Screens/Authoriation/Login.dart';
import 'package:mogapayment/Ui/Screens/Home/Home.dart';
import 'package:mogapayment/Ui/Screens/Home/MainHome.dart';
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
import 'package:http/http.dart' as http;

import 'FawryServiceManager.dart';
class FawryServicesPayment extends StatefulWidget {
  String serviceID;
  String serviceName;
  Data data;
  int paymentType;
  CardData cardData;
  String cardType;
  int serviceVersion;
  String ElcCardtype;
  String serviceCat;

  FawryServicesPayment(
      this.serviceID,
      this.serviceName,
      this.data,
      this.paymentType,
      this.cardData,
      this.cardType,
      this.serviceVersion,
      this.ElcCardtype,
      this.serviceCat,
      );

  @override
  _FawryServicesPayment createState() => _FawryServicesPayment(
      serviceID,
      serviceName,
      data,
      paymentType,
      serviceVersion);
}


class _FawryServicesPayment extends State<FawryServicesPayment> {
  String serviceID;
  String serviceName;
  Data data;
  bool enabled = true;
  int paymentType;
  int serviceVersion;

  bool _showDialog = false;

  bool _isClicked = false;
  ConnectivityResult? _connectionResult;
  Function(BuildContext, dynamic)? _onNetworkRestoredCallback;
  final Connectivity _connectivity = Connectivity();
  late StreamSubscription<ConnectivityResult> _connectivitySubscription;

  _FawryServicesPayment(
      this.serviceID,
      this.serviceName,
      this.data,
      this.paymentType,
      this.serviceVersion);


  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    init();
    initConnectivity();
    _connectivitySubscription =
        _connectivity.onConnectivityChanged.listen(_updateConnectionStatus);
  }

  Future<void> init() async {
    await FawryServiceManager.bind(); // 👈 مهم جدًا await
  }

  @override
  Widget build(BuildContext context) {
    print("inside Fawry Payment");
    List<DetailsPayModel> list = getListDetailsPay();
    MediaQueryData mediaQuery = MediaQuery.of(context);
    double marginTop = mediaQuery.padding.top;
    double screenWidth = MediaQuery.of(context).size.width;
    return WillPopScope(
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
      ),
    );
  }

  List<DetailsPayModel> getListDetailsPay() {
    List<DetailsPayModel> list = [];

    double total = (data.amount! + data.serviceCost!) ;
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
    DetailsPayModel detailsPayModel = DetailsPayModel(
        key: Translations.of(context)!.minAmount,
        value: data.minAmount.toString());
    list.add(detailsPayModel);
    detailsPayModel = DetailsPayModel(
        key: Translations.of(context)!.maxAmount,
        value: data.maxAmount.toString());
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

  validate(String amount) async {
    // if (!FawryServiceManager.isBound) {
    //   await FawryServiceManager.bind();
    // }
    double currentAmount = double.parse(amount);

    if (currentAmount >= data.minAmount! && currentAmount <= data.maxAmount!) {
      String? machineSerial =
          await Common.getMachineSerial();
      FawryPaymentBody fawryPaymentBody =
      FawryPaymentBody(
          amount: currentAmount,
          serviceId: serviceID,
          paymentBillInfo: data.paymentBillInfo,
          cardData: widget.cardData,
          inqueryAmount: currentAmount,
          serviceVersion: serviceVersion,
        machineSerial: machineSerial

      );
      _isClicked = true; // 👈 مهم

      BlocProvider.of<ServicesCubit>(context).payFawryServices(context, "V1",
          fawryPaymentBody, serviceID, serviceName, widget.cardType,widget.ElcCardtype,widget.serviceCat);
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
                          // _isClicked=true;
                          if (_isClicked) return;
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

  Future<void> initConnectivity() async {
    late ConnectivityResult result;
    // Platform messages may fail, so we use a try/catch PlatformException.
    try {
      result = await _connectivity.checkConnectivity();
    } on PlatformException catch (e) {
      log('Couldn\'t check connectivity status', error: e);
      return;
    }

    // If the widget was removed from the tree while the asynchronous platform
    // message was in flight, we want to discard the reply rather than calling
    // setState to update our non-existent appearance.
    if (!mounted) {
      return Future.value(null);
    }

    return _updateConnectionStatus(result);
  }


  Future<void> _updateConnectionStatus(ConnectivityResult result)  async {
    setState(()  {
      _connectionResult=result;
      if (result == ConnectivityResult.none) {
        _showNoInternetDialog();
        // No internet connection
        if (!_showDialog) {
          _showDialog = true;

        }
      } else {
        // Internet connection restored
        if (_showDialog) {
          _showDialog = false;
          Navigator.pop(dialogContext!); // Close the dialog
          if (_isClicked) {
             // Call your callback
            // Progress.show(dialogContext!);

            reversalCardElectricityFawry(context, data.paymentBillInfo);
          }
        }
      }
    });

  }
  BuildContext? dialogContext;

  void _showNoInternetDialog() {
    print('Inside Network Dialog');

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        dialogContext=context;
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          contentPadding: const EdgeInsets.all(24),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: const [
              Icon(
                Icons.wifi_off,
                size: 60,
                color: Colors.redAccent,
              ),
              SizedBox(height: 16),
              Text(
                'تعذر استكمال العملية لانقطاع الشبكة\nسيتم الاستكمال عند عودة الشبكة تلقائيا',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  height: 1.5,
                ),
              ),
            ],
          ),
        );
      // return AlertDialog(
      //   title: const Text('Network Disabled'),
      //   content: const Text('Please enable your internet connection to continue.'),
      //
      // );

      } );
  }

  reversalCardElectricityFawry(context, PaymentBillInfo) async {
    try {

      http.Response response =
      await reversalCardElectricityFawryApi(PaymentBillInfo);
      int statusCode = response.statusCode;
      print(response.body);
      // Progress.dismiss();
      if (statusCode == 200) {
        insertIntoTransactionsDB(PaymentBillInfo, "CancelSuccess", Common.Fawry);
        UtilsFunctions.createToast("${PaymentBillInfo} : CancelSuccess");
        deleteFromTransactionsDB(PaymentBillInfo);
        Common.speak("retrieved_process");
        UtilsFunctions.createToast("تم الغاء الشحنة");
        await FawryServiceManager.unbind(); // 🔥 مهم جدًا
        Future.delayed(Duration(milliseconds: 2000), () {
          Navigator.pushAndRemoveUntil<dynamic>(
            context,
            MaterialPageRoute<dynamic>(
              builder: (BuildContext context) => MainHome(),
            ),
                (route) => false,
          );
        });

      } else if (statusCode == 401) {
        insertIntoTransactionsDB(PaymentBillInfo, "CancelFailed", Common.Fawry);
        UtilsFunctions.createToast("${PaymentBillInfo} : CancelFailed");
        Common.logout();
        Navigator.pushAndRemoveUntil<dynamic>(
          context,
          MaterialPageRoute<dynamic>(
            builder: (BuildContext context) => Login(),
          ),
              (route) => false,
        );
      } else if (statusCode == 408) {
        // Progress.dismiss();
        UtilsFunctions.createToast("Request Time Out");
      } else {
        insertIntoTransactionsDB(PaymentBillInfo, "CancelFailed", Common.Fawry);
        UtilsFunctions.createToast("تعذر إلغاء الشحنة!!");
        Future.delayed(Duration(milliseconds: 2000), () {
          Navigator.pushAndRemoveUntil<dynamic>(
            context,
            MaterialPageRoute<dynamic>(
              builder: (BuildContext context) => MainHome(),
            ),
                (route) => false,
          );
        });
      }
    } catch (e) {
      insertIntoTransactionsDB(PaymentBillInfo, "CancelFailed", Common.Fawry);
      UtilsFunctions.createToast("CancelFailed");
      print("e" + e.toString());
      // reversalCardElectricityFawry(context, PaymentBillInfo);
      // UtilsFunctions.createToast(Translations.of(context)!.errorPleaseTryAgain);
    }
  }
  @override
  void dispose() {
    super.dispose();
    FawryServiceManager.unbind(); // 👈 بدل القديمة
    _connectivitySubscription.cancel();
  }

}
