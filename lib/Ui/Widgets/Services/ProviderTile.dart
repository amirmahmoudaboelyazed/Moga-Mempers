import 'package:flutter/material.dart';
import 'package:skycash/Datebase/Entity/Category.dart';
import 'package:skycash/Datebase/Entity/Provider.dart';
import 'package:skycash/Ui/Screens/Services/Services.dart';
import 'package:skycash/Utils/AppUrl.dart';
import 'package:skycash/Utils/Colors/GeneralColor.dart';
import 'package:skycash/Utils/FontSizeFile.dart';

class ProviderTile extends StatefulWidget {
  Provider provider;
  String categoryID;
  String categoryName;

  ProviderTile(this.provider, this.categoryID, this.categoryName);

  @override
  _ProviderTile createState() =>
      _ProviderTile(provider, categoryID, categoryName);
}

class _ProviderTile extends State<ProviderTile> {
  Provider provider;
  String categoryID;
  String categoryName;

  _ProviderTile(this.provider, this.categoryID, this.categoryName);

  @override
  Widget build(BuildContext context) {
    return Container(
      child: InkWell(
      child:  Container(
            decoration: BoxDecoration(
              border: Border.all(width: 2, color: GeneralColor.appColor),
              borderRadius: BorderRadius.circular(15.0),
            ),
            margin: const EdgeInsets.fromLTRB(5, 10, 5, 5),
            child: Container(
              padding: const EdgeInsets.fromLTRB(0, 5, 0, 5),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Image.network(
                    "https://${AppUrl.AppDomain}${provider.icon}",
                    height: 35,
                    width: 35,
                    errorBuilder: (context, error, stackTrace) {
                      // print(error); //do something
                      return const SizedBox(
                        height: 35,
                        width: 35,
                      );
                    },

                    // width: screenWidth.width,
                  ),
                  Container(
                    margin: const EdgeInsets.fromLTRB(5, 10, 5, 5),
                    child: Text(
                      provider.nameAr,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          color: GeneralColor.appColor,
                          fontSize: FontSizeFile.xxs_size,
                          fontWeight: FontWeight.w700),
                    ),
                  ),
                ],
              ),
            )),

        onTap: () {

          print("https://${AppUrl.AppDomain}${provider.icon}");
          Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) =>
                      Services(
                          provider.id.toString(), provider.nameAr, categoryID,
                          categoryName)));
        },
      ),
    );
  }
}
