import 'package:flutter/material.dart';

import 'package:mogapayment/Ui/Utils/AppBarCustom.dart';
import 'package:mogapayment/Utils/Colors/GeneralColor.dart';
import 'package:mogapayment/Utils/Language/translation_strings.dart';

import '../../../../Model/Response/Tickets/all_tickets_report.dart';
import 'TicketTile.dart';

// ignore: must_be_immutable
class TicketsResult extends StatefulWidget {
  List<Datum> data;

  TicketsResult(this.data);

  @override
  _TicketsResult createState() => _TicketsResult(data);
}

class _TicketsResult extends State<TicketsResult> {
  List<Datum> data;

  _TicketsResult(this.data);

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
              Translations.of(context)!.showTickets,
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
                    itemCount: data.length,
                    itemBuilder: (context, index) => TicketTile(data[index]),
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
