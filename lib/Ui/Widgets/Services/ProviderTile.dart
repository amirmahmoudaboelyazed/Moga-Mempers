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
    return InkWell(
      child:Container(
          decoration: BoxDecoration(
            border: Border.all(width: 2, color: GeneralColor.appColor),
            borderRadius: BorderRadius.circular(15.0),
          ),
          margin: const EdgeInsets.fromLTRB(5, 10, 5, 5),
          child: Container(
            padding: const EdgeInsets.fromLTRB(0, 5, 0, 0),
            child: Stack(
              children: [
                Align(
                  alignment: Alignment.topCenter,
                  child:
                  Image.network(
                    "https://${AppUrl.AppDomain}${provider.icon}",
                    height: 70,
                    width: 70,
                    fit: BoxFit.fill,
                    errorBuilder: (context, error, stackTrace) {
                      // print(error); //do something
                      return const SizedBox(
                        height: 70,
                        width: 70,
                      );
                    },

                    // width: screenWidth.width,
                  )

                ),
                Container(
                  alignment: Alignment.center,
                  margin: const EdgeInsets.fromLTRB(5, 80, 5, 0),
                  child: Text(
                    provider.nameAr,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        color: Colors.black,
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
    );
  }
}
