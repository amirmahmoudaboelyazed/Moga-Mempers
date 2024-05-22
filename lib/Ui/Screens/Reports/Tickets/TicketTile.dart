import 'package:flutter/material.dart';
import 'package:mogapayment/Ui/Screens/Reports/Tickets/TicketDetails.dart';
import 'package:mogapayment/Ui/Utils/RoundedButton.dart';
import 'package:mogapayment/Utils/Colors/GeneralColor.dart';
import 'package:mogapayment/Utils/FontSizeFile.dart';
import 'package:mogapayment/Utils/Language/translation_strings.dart';

import '../../../../Model/Response/Tickets/all_tickets_report.dart';

class TicketTile extends StatefulWidget {
  Datum data;

  TicketTile(this.data);

  @override
  _TicketTile createState() => _TicketTile(data);
}

class _TicketTile extends State<TicketTile> {
  Datum data;

  _TicketTile(this.data);

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    return Card(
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
                  Container(
                    width: (screenWidth / 2) - 40,
                    child: Text(
                      Translations.of(context)!.date,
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
                      "${data.date}",
                      style: TextStyle(
                        color: GeneralColor.greyText,
                        fontSize: FontSizeFile.xs_size,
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
                  Container(
                    width: (screenWidth / 2) - 40,
                    child: Text(
                      Translations.of(context)!.ticketType,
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
                      data.ticketType,
                      style: TextStyle(
                        color: GeneralColor.greyText,
                        fontSize: FontSizeFile.xs_size,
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
                  Container(
                    width: (screenWidth / 2) - 40,
                    child: Text(
                      Translations.of(context)!.status,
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
                      data.ticketStatus,
                      style: TextStyle(
                        color: GeneralColor.greyText,
                        fontSize: FontSizeFile.xs_size,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              width: screenWidth,
              child: RoundedButton(
                Translations.of(context)!.details,
                () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => TicketDetails(data)));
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
}
