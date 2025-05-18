import 'package:flutter/material.dart';
import 'package:mogapayment/Ui/Utils/AppBarCustom.dart';
import 'package:mogapayment/Ui/Utils/UtilsFunctions.dart';
import 'package:mogapayment/Utils/Colors/GeneralColor.dart';
import 'package:mogapayment/Utils/FontSizeFile.dart';
import 'package:mogapayment/Utils/Language/translation_strings.dart';
import '../../../../../../Repositry/HomeRepositry.dart';
import '../../../../Model/Response/SellersResponse/ResellerAssignMachine.dart';
import '../../../Utils/RoundedButton.dart';
import 'FollowMachineDetails.dart';

class FollowMachineResults extends StatefulWidget {
  final ResellerAssignMachineDetails machines;

  const FollowMachineResults({Key? key, required this.machines})
      : super(key: key);

  @override
  _FollowMachineResults createState() => _FollowMachineResults();
}

class _FollowMachineResults extends State<FollowMachineResults> {
  @override
  Widget build(BuildContext context) {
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
              Translations.of(context)!.followMachines,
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
                  child: ListView.builder(
                    physics: const NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemCount: widget.machines.data.length,
                    itemBuilder: (context, index) => Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                      margin: const EdgeInsets.fromLTRB(0, 10, 0, 5),
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        child: Column(
                          children: [
                            Container(
                              margin: const EdgeInsets.fromLTRB(0, 0, 0, 5),
                              child: Row(
                                children: [
                                  SizedBox(
                                    width: (screenWidth / 2) - 40,
                                    child: Text(
                                      "اسم المكينة",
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
                                      fontSize: FontSizeFile.xs_size,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                  SizedBox(
                                    width: (screenWidth / 2) - 40,
                                    child: Text(
                                      widget.machines.data[index].machineName
                                          .toString(),
                                      style: TextStyle(
                                        color: GeneralColor.black,
                                        fontSize: FontSizeFile.m_size,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              margin: const EdgeInsets.fromLTRB(0, 0, 0, 5),
                              child: Row(
                                children: [
                                  SizedBox(
                                    width: (screenWidth / 2) - 40,
                                    child: Text(
                                      Translations.of(context)!.machineSerial,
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
                                      fontSize: FontSizeFile.xs_size,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                  SizedBox(
                                    width: (screenWidth / 2) - 40,
                                    child: Text(
                                      widget.machines.data[index].serial
                                          .toString(),
                                      style: TextStyle(
                                        color: GeneralColor.black,
                                        fontSize: FontSizeFile.m_size,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              margin: const EdgeInsets.fromLTRB(0, 20, 0, 10),
                              child: RoundedButton(
                                "التفاصيل",
                                () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) =>
                                              FollowMachineDetails(
                                                data:
                                                    widget.machines.data[index],
                                              )));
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
            ),
          ),
          // Expanded(child: child),
        ],
      ),
    );
  }
}
