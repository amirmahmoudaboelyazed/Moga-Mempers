import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mogapayment/Ui/Utils/AppBarCustom.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../Cubit/HomeCubit/HomeCubit.dart';
import '../../../../Model/Response/HomeResponse/AppInfoResponse.dart';
import '../../../../Utils/Colors/GeneralColor.dart';
import '../../../../Utils/FontSizeFile.dart';
import '../../../../Utils/Language/translation_strings.dart';

class TechnicalSupport extends StatefulWidget {
  const TechnicalSupport({Key? key}) : super(key: key);

  @override
  State<TechnicalSupport> createState() => _TechnicalSupportState();
}

class _TechnicalSupportState extends State<TechnicalSupport> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: SafeArea(
      child: Column(
        children: [
          AppBarCustom(
            Translations.of(context)!.TechnicalSupport,
            () {
              Navigator.pop(context);
              // Navigator.push(
              //     context,
              //     MaterialPageRoute(
              //         builder: (context) => Services(providerID, providerName,
              //             categoryID, categoryName)));
            },
          ),
          Expanded(
            child: BlocProvider(
              create: (_) => HomeCubit()..getAppInfo(context),
              child: BlocConsumer<HomeCubit, HomeState>(
                listener: (context, state) {},
                builder: (context, state) {
                  if (state is AppInfoLoadingState) {
                    return Center(
                      child: CircularProgressIndicator(),
                    );
                  } else if (state is AppInfoSuccessState) {
                    return technicalSupport(state.appInfoResponse.data!);
                  } else {
                    return  InkWell(
                      onTap: () {
                        BlocProvider.of<HomeCubit>(context).getAppInfo(context);
                      },
                      child: SizedBox(
                        child: Icon(
                          Icons.refresh,
                          color: Colors.red,
                          size: 30,
                        ),
                      ),
                    );
                  }
                },
              ),
            ),
          )
        ],
      ),
    ));
  }

  Widget technicalSupport(Data data) {
    return Container(
      alignment: Alignment.center,
      margin: const EdgeInsets.fromLTRB(20, 20, 20, 10),
      child: Column(
        children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Icon(
              Icons.home,
              color: GeneralColor.appColor,
            ),
            Text(
              data.companyName ?? "",
              style: TextStyle(
                  color: GeneralColor.black,
                  fontSize: FontSizeFile.l_size,
                  fontWeight: FontWeight.bold,
                  fontFamily: "Cairo"),
            ),
          ]),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Icon(
              Icons.location_on_outlined,
              color: GeneralColor.appColor,
            ),
            Text(
              data.address ?? "",
              style: TextStyle(
                  color: GeneralColor.black,
                  fontSize: FontSizeFile.l_size,
                  fontWeight: FontWeight.bold,
                  fontFamily: "Cairo"),
            ),
          ]),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Icon(
              Icons.phone,
              color: GeneralColor.appColor,
            ),
            Text(
              data.phoneNumber ?? "",
              style: TextStyle(
                  color: GeneralColor.black,
                  fontSize: FontSizeFile.l_size,
                  fontWeight: FontWeight.bold,
                  fontFamily: "Cairo"),
            ),
          ]),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Icon(
              Icons.web,
              color: GeneralColor.appColor,
            ),
            Text(
              data.webSiteUrl ?? "",
              style: TextStyle(
                  color: GeneralColor.black,
                  fontSize: FontSizeFile.l_size,
                  fontWeight: FontWeight.bold,
                  fontFamily: "Cairo"),
            ),
          ]),

          SizedBox(
            height: 50,
          ),
          Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                data.whatsNumber != null
                    ? Row(
                        children: [
                          InkWell(
                            child: Image.asset(
                              'assets/images/whatsapp.png',
                              width: 40,
                              height: 40,
                            ),
                            onTap: () {
                              openWhatsapp(data.whatsNumber!);
                            },
                          ),
                          Container(
                            margin: const EdgeInsets.fromLTRB(10, 0, 10, 0),
                          ),
                        ],
                      )
                    : Container(),
                data.callNumber != null
                    ? Row(
                        children: [
                          InkWell(
                            child: Image.asset(
                              'assets/images/call.png',
                              width: 40,
                              height: 40,
                            ),
                            onTap: () {
                              launch("tel:${data.callNumber!}");
                            },
                          ),
                          Container(
                            margin: const EdgeInsets.fromLTRB(10, 0, 10, 0),
                          ),
                        ],
                      )
                    : Container(),
                data.telegramPage != null
                    ? Row(
                        children: [
                          InkWell(
                            child: Image.asset(
                              'assets/images/telegram.png',
                              width: 40,
                              height: 40,
                            ),
                            onTap: () {
                              openUrl(data.telegramPage!);
                            },
                          ),
                          Container(
                            margin: const EdgeInsets.fromLTRB(10, 0, 10, 0),
                          ),
                        ],
                      )
                    : Container(),
                data.facebookPage != null
                    ? Row(
                        children: [
                          InkWell(
                            child: Image.asset(
                              'assets/images/facebook.png',
                              width: 40,
                              height: 40,
                            ),
                            onTap: () {
                              openUrl(data.facebookPage!);
                            },
                          ),
                          Container(
                            margin: const EdgeInsets.fromLTRB(10, 0, 10, 0),
                          ),
                        ],
                      )
                    : Container(),
              ]),

          // Text(
          //   Translations.of(context)!.contactInformation,
          //   style: TextStyle(
          //       color: GeneralColor.black,
          //       fontSize: FontSizeFile.l_size,
          //       fontWeight: FontWeight.bold,
          //       fontFamily: "Cairo"),
          // ),
        ],
      ),
    );
  }

  Future<void> openUrl(String urlApp) async {
    var url = urlApp;
    if (await launch(url)) {
      await canLaunch(url);
    } else {
      throw 'Could not launch $url';
    }
  }

  Future<void> openWhatsapp(String number) async {
    var url = 'https://api.whatsapp.com/send?phone=$number';
    if (await launch(url)) {
      await canLaunch(url);
    } else {
      throw 'Could not launch $url';
    }
  }
}
