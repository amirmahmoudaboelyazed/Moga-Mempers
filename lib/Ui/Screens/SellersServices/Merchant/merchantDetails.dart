import 'package:flutter/material.dart';

import '../../../../Model/Response/SellersResponse/merchant_list_response.dart';
import '../../../../Utils/Colors/GeneralColor.dart';
import '../../../../Utils/FontSizeFile.dart';
import '../../../../Utils/Language/translation_strings.dart';
import '../../../Utils/AppBarCustom.dart';

class MarchantDetails extends StatefulWidget {
  Datum data;

  MarchantDetails({Key? key, required this.data}) : super(key: key);

  @override
  _MarchantDetails createState() => _MarchantDetails();
}

class _MarchantDetails extends State<MarchantDetails> {
  @override
  Widget build(BuildContext context) {
    MediaQueryData mediaQuery = MediaQuery.of(context);
    double marginTop = mediaQuery.padding.top;
    double screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: GeneralColor.white,
      body: SafeArea(
        child: Column(
          children: [
            Container(
              margin: EdgeInsets.fromLTRB(0, 0, 0, 10),
              child: AppBarCustom(
                Translations.of(context)!.merchantInfo,
                () {
                  Navigator.pop(context);
                },
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                physics: const ClampingScrollPhysics(),
                child: Container(
                  margin: const EdgeInsets.fromLTRB(20, 0, 20, 0),
                  child: MediaQuery.removePadding(
                      context: context,
                      removeTop: true,
                      child: Card(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10.0),
                        ),
                        margin: const EdgeInsets.fromLTRB(0, 10, 0, 5),
                        child: Container(
                          padding: const EdgeInsets.all(10),
                          child: Column(
                            children: [
                              merchantItem(
                                  screenWidth,
                                  Translations.of(context)!.merchantCode,
                                  widget.data.userCode.toString()),
                              merchantItem(
                                  screenWidth,
                                  Translations.of(context)!.name,
                                  "${widget.data.firstName} ${widget.data.lastName}"),
                              merchantItem(
                                  screenWidth,
                                  Translations.of(context)!.phoneNum,
                                  widget.data.phoneNumber ?? ""),
                              merchantItem(
                                  screenWidth,
                                  Translations.of(context)!.accountDateOpen,
                                  widget.data.registrationDate.time),
                              merchantItem(
                                  screenWidth,
                                  Translations.of(context)!.machineType,
                                  widget.data.machineType),
                              merchantItem(
                                  screenWidth,
                                  Translations.of(context)!.machineSerial,
                                  widget.data.machineSerial),
                              merchantItem(
                                  screenWidth,
                                  Translations.of(context)!.slideType,
                                  widget.data.slideType),
                              merchantItem(
                                  screenWidth,
                                  Translations.of(context)!.slideNumber,
                                  widget.data.slideNumber),
                              merchantItem(
                                  screenWidth,
                                  Translations.of(context)!.merchantStatus,
                                  widget.data.isActive == true
                                      ? Translations.of(context)!.effective
                                      : Translations.of(context)!.stopped),
                              merchantItem(
                                  screenWidth,
                                  Translations.of(context)!.merchantType,
                                  widget.data.role),
                            ],
                          ),
                        ),
                      )),
                ),
              ),
            ),
            // Expanded(child: child),
          ],
        ),
      ),
    );
  }

  Widget merchantItem(screenWidth, key, value) {
    return Container(
      margin: const EdgeInsets.fromLTRB(0, 0, 0, 5),
      child: Row(
        children: [
          SizedBox(
            width: (screenWidth / 2) - 40,
            child: Text(
              key,
              style: TextStyle(
                  color: GeneralColor.black,
                  fontSize: FontSizeFile.m_size,
                  fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
          ),
          Text(
            ":",
            style: TextStyle(
              color: GeneralColor.black,
              fontSize: FontSizeFile.m_size,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(
            width: (screenWidth / 2) - 40,
            child: Text(
              value ?? "",
              style: TextStyle(
                color: GeneralColor.black,
                fontSize: FontSizeFile.m_size,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}
