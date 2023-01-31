import 'package:flutter/cupertino.dart';
import 'package:skycash/Model/Response/ReportsResponse/DailyCredit/DailyCreditResponse.dart';
import 'package:skycash/Utils/FontSizeFile.dart';

import '../../../Model/General/GeneralDataModel.dart';
import '../../../Utils/Colors/GeneralColor.dart';
import '../../../Utils/Language/translation_strings.dart';

class DailyCreditSection extends StatefulWidget {
  Data data;

  DailyCreditSection(this.data);

  @override
  _DailyCreditSection createState() => _DailyCreditSection(data);
}

class _DailyCreditSection extends State<DailyCreditSection> {
  Data data;

  _DailyCreditSection(this.data);

  @override
  Widget build(BuildContext context) {
    List<GeneralDataModel> list = getData();
    return Container(
      decoration: BoxDecoration(
        border: Border.all(width: 2, color: GeneralColor.appColor),
        borderRadius: BorderRadius.circular(15.0),
      ),
      padding: const EdgeInsets.fromLTRB(15, 15, 15, 15),
      margin: const EdgeInsets.fromLTRB(15, 15, 15, 15),
      child: MediaQuery.removePadding(
        context: context,
        removeTop: true,
        child: ListView.builder(
          physics: const NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          itemCount: list.length,
          itemBuilder: (context, index) => dailyCreditTile(list[index]),
        ),
      ),
    );
  }

  dailyCreditTile(GeneralDataModel item) {
    double screenWidth = MediaQuery.of(context).size.width;
    return Container(
      margin: const EdgeInsets.fromLTRB(0, 0, 0, 5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          SizedBox(
            width: (screenWidth / 2) - 40,
            child: Text(
              item.key!,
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
          SizedBox(
            width: (screenWidth / 2) - 40,
            child: Text(
              item.value!,
              style: TextStyle(
                color: GeneralColor.greyText,
                fontSize: FontSizeFile.xs_size,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }

  List<GeneralDataModel>  getData() {
    List<GeneralDataModel> list = [];
    list.add(GeneralDataModel(
        key: Translations.of(context)!.consumer,
        value: data.consumer.toString()));
    list.add(GeneralDataModel(
        key: Translations.of(context)!.retrieved,
        value: data.rejected.toString()));
    list.add(GeneralDataModel(
        key: Translations.of(context)!.pending,
        value: data.pending.toString()));
    list.add(GeneralDataModel(
        key: Translations.of(context)!.addedBalance,
        value: data.creditAddedFromAdmin.toString()));
    list.add(GeneralDataModel(
        key: Translations.of(context)!.discountedCredit,
        value: data.creditDiscountFromAdmin.toString()));
    list.add(GeneralDataModel(
        key: Translations.of(context)!.convertedFromHim,
        value: data.creditDiscountFromMeToAgent.toString()));
    list.add(GeneralDataModel(
        key: Translations.of(context)!.transformer,
        value: data.creditAddedFromAgentToMe.toString()));
    list.add(GeneralDataModel(
        key: Translations.of(context)!.profit,
        value: data.profitReturn.toString()));
    list.add(GeneralDataModel(
        key: Translations.of(context)!.processesNumber,
        value: data.transactionCount.toString()));
    return list;
  }
}
