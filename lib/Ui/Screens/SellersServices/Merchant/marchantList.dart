import 'package:flutter/material.dart';
import '../../../../Model/Response/SellersResponse/merchant_list_response.dart';
import '../../../../Repositry/SellersRepositry.dart';
import '../../../../Utils/Colors/GeneralColor.dart';
import '../../../../Utils/FontSizeFile.dart';
import '../../../../Utils/Language/translation_strings.dart';
import '../../../Utils/AppBarCustom.dart';
import 'merchantDetails.dart';


class MarchantList extends StatefulWidget {
  @override
  _MarchantList createState() => _MarchantList();
}

class _MarchantList extends State<MarchantList> {
  MerchantListResponse? merchantListResponse;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getMerchantList();
  }

  @override
  Widget build(BuildContext context) {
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
              Translations.of(context)!.listOfMerchants,
              () {
                Navigator.pop(context);
              },
            ),
          ),
          Expanded(
            child: merchantListResponse == null
                ? Center(
                    child: CircularProgressIndicator(),
                  )
                : SingleChildScrollView(
                    physics: const ClampingScrollPhysics(),
                    child: Container(
                      margin: const EdgeInsets.fromLTRB(20, 0, 20, 0),
                      child: MediaQuery.removePadding(
                        context: context,
                        removeTop: true,
                        child: ListView.builder(
                          physics: const NeverScrollableScrollPhysics(),
                          shrinkWrap: true,
                          itemCount: merchantListResponse!.data.length,
                          itemBuilder: (context, index) => InkWell(
                            onTap: () {
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) => MarchantDetails(
                                            data: merchantListResponse!
                                                .data[index],
                                          )));
                            },
                            child: Card(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10.0),
                              ),
                              margin: const EdgeInsets.fromLTRB(0, 10, 0, 5),
                              child: Container(
                                padding: const EdgeInsets.all(10),
                                child: Column(
                                  children: [
                                    Container(
                                      margin:
                                          const EdgeInsets.fromLTRB(0, 0, 0, 5),
                                      child: Row(
                                        children: [
                                          SizedBox(
                                            width: (screenWidth / 2) - 40,
                                            child: Text(
                                              Translations.of(context)!.merchantName,
                                              style: TextStyle(
                                                  color: GeneralColor.black,
                                                  fontSize:
                                                      FontSizeFile.m_size,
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
                                              "${merchantListResponse!.data[index].firstName} ${merchantListResponse!.data[index].lastName}"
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
                                      margin:
                                          const EdgeInsets.fromLTRB(0, 0, 0, 5),
                                      child: Row(
                                        children: [
                                          SizedBox(
                                            width: (screenWidth / 2) - 40,
                                            child: Text(
                                              Translations.of(context)!
                                                  .merchantCode,
                                              style: TextStyle(
                                                  color: GeneralColor.black,
                                                  fontSize:
                                                      FontSizeFile.m_size,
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
                                              merchantListResponse!
                                                  .data[index].userCode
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
                                  ],
                                ),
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

  getMerchantList() {
    getMyAgentsApi().then((value) {
      setState(() {
        merchantListResponse = value;
        print(merchantListResponse!.data.length);
      });
    }).catchError((onError) {
      getMerchantList();
      print(onError);
    });
  }
}
