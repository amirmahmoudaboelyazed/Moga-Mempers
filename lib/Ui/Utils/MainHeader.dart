// import 'package:badges/badges.dart';
// import 'package:badges/badges.dart' as badges;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../Cubit/HomeCubit/HomeCubit.dart';
import '../../Utils/Colors/GeneralColor.dart';
import '../../Utils/Common.dart';
import '../../Utils/FontSizeFile.dart';
import '../../Utils/Language/translation_strings.dart';
import '../Screens/Home/MainHome.dart';
import '../Screens/Home/notifications/notifications_screen.dart';

class MainHeader extends StatefulWidget {
  bool isUpdate;

  MainHeader(this.isUpdate);

  @override
  _MainHeader createState() => _MainHeader(isUpdate);
}

class _MainHeader extends State<MainHeader> {
  bool isUpdate;

  _MainHeader(this.isUpdate);

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getUserCode();
  }

  String UserCode = "0";

  getUserCode() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      UserCode = prefs.getString(Common.UserCode) ?? "0";
    });
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    double marginTop = MediaQuery.of(context).padding.top;
    return SafeArea(
      child: Stack(
        children: [
          Image.asset(
            'assets/images/app_bar.png',
            width: screenWidth,
            height: screenHeight < 500 ? screenHeight * .25 : 110,
            fit: BoxFit.fill,
          ),
          /* Container(
            alignment: Alignment.centerRight,
            margin: const EdgeInsets.only(top:35,right: 80),
            child: InkWell(
                onTap: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => NotificationsScreen()));
                },
                child: badges.Badge(
                  position: BadgePosition.topStart(),
                  showBadge: true,
                  badgeContent: Text(
                    "0",
                    style: (TextStyle(color: Colors.white)),
                  ),
                  child: Image.asset(
                    'assets/images/bell.png',
                    width: 35,
                    height: 35,
                  ),
                )

                // Stack(
                //   children: [
                //     Image.asset(
                //       'assets/images/bell.png',
                //       width: 35,
                //       height: 35,
                //     ),
                //     Positioned(
                //       // draw a red marble
                //       top: 0.0,
                //       right: 0.0,
                //       bottom: 0,
                //       child: Container(
                //         padding: EdgeInsets.all(3),
                //         decoration: BoxDecoration(
                //           color: Colors.red,
                //
                //           shape: BoxShape.circle,
                //         ),
                //         child: Center(
                //           child: Text("0",
                //               style: new TextStyle(
                //                   color: Colors.white,
                //                   fontSize: 12.0,
                //                   fontWeight: FontWeight.w500)),
                //         ),
                //       ),
                //     ),
                //   ],
                // ),
                ),
          ),*/
          /*  Container(
            alignment: Alignment.centerRight,
            margin: const EdgeInsets.only(top: 35, right: 25),
            child: InkWell(
              onTap: () {
                // ServicesProgress.show(context);
                // BlocProvider.of<HomeCubit>(context).getServices(context);
                Future.delayed(Duration.zero, () {
                  Navigator.pushAndRemoveUntil<dynamic>(
                    context,
                    MaterialPageRoute(
                      builder: (context) => MainHome(),
                    ),
                    (route) => true,
                  );
                });
              },
              child: Image.asset(
                'assets/images/update.png',
                width: 35,
                height: 35,
              ),
            ),
          ),*/
          Padding(
            padding: const EdgeInsets.only(left: 8, right: 2, top: 5),
            child: BlocProvider(
              create: (_) => HomeCubit()..getBalance(context, isUpdate),
              child: BlocConsumer<HomeCubit, HomeState>(
                listener: (context, state) {},
                builder: (context, state) {
                  if (state is BalanceLoadingState) {
                    return CircularProgressIndicator(
                      color: GeneralColor.secondColor,
                    );
                  } else if (state is BalanceSuccessState) {
                    return InkWell(
                      onTap: () {
                        BlocProvider.of<HomeCubit>(context)
                            .getBalance(context, isUpdate);
                      },
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Text(
                                "رقم المركز",
                                style: TextStyle(
                                    color: GeneralColor.white,
                                    fontSize: FontSizeFile.xxs_size,
                                    fontWeight: FontWeight.w700),
                              ),
                              Text(
                                " : ",
                                style: TextStyle(
                                    color: GeneralColor.white,
                                    fontSize: FontSizeFile.xs_size,
                                    fontWeight: FontWeight.w700),
                              ),
                              Text(
                                UserCode.toString(),
                                style: TextStyle(
                                    color: GeneralColor.white,
                                    fontSize: FontSizeFile.xs_size,
                                    fontWeight: FontWeight.bold),
                              ),

                              // SizedBox(width: 70,),
                              /* InkWell(
                                onTap: () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) => NotificationsScreen()));
                                },
                                child: badges.Badge(
                                  position: BadgePosition.topStart(),
                                  showBadge: true,
                                  badgeContent: Text(
                                    "0",
                                    style: (TextStyle(color: Colors.white)),
                                  ),
                                  child: Image.asset(
                                    'assets/images/bell.png',
                                    width: 28,
                                    height: 28,
                                  ),
                                ))*/
                            ],
                          ),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Text(
                                Translations.of(context)!.airTimeCredit,
                                style: TextStyle(
                                    color: GeneralColor.white,
                                    fontSize: FontSizeFile.xxs_size,
                                    fontWeight: FontWeight.w700),
                              ),
                              Text(
                                " : ",
                                style: TextStyle(
                                    color: GeneralColor.white,
                                    fontSize: FontSizeFile.xxs_size,
                                    fontWeight: FontWeight.w700),
                              ),
                              Text(
                                state.balanceResponse.data!.AirTimeCredit
                                    .toString(),
                                style: TextStyle(
                                    color: GeneralColor.white,
                                    fontSize: FontSizeFile.xs_size,
                                    fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Text(
                                Translations.of(context)!.serviceCredit,
                                style: TextStyle(
                                    color: GeneralColor.white,
                                    fontSize: FontSizeFile.xxs_size,
                                    fontWeight: FontWeight.w700),
                              ),
                              Text(
                                " : ",
                                style: TextStyle(
                                    color: GeneralColor.white,
                                    fontSize: FontSizeFile.xxs_size,
                                    fontWeight: FontWeight.w700),
                              ),
                              Text(
                                state.balanceResponse.data!.serviceCredit
                                    .toString(),
                                style: TextStyle(
                                    color: GeneralColor.white,
                                    fontSize: FontSizeFile.xs_size,
                                    fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Text(
                                Translations.of(context)!.cashCredit,
                                style: TextStyle(
                                    color: GeneralColor.white,
                                    fontSize: FontSizeFile.xxs_size,
                                    fontWeight: FontWeight.w700),
                              ),
                              Text(
                                " : ",
                                style: TextStyle(
                                    color: GeneralColor.white,
                                    fontSize: FontSizeFile.xxs_size,
                                    fontWeight: FontWeight.w700),
                              ),
                              Text(
                                state.balanceResponse.data!.cashCredit
                                    .toString(),
                                style: TextStyle(
                                    color: GeneralColor.white,
                                    fontSize: FontSizeFile.xs_size,
                                    fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  } else {
                    return InkWell(
                      onTap: () {
                        BlocProvider.of<HomeCubit>(context)
                            .getBalance(context, isUpdate);
                      },
                      child: SizedBox(
                        child: Icon(
                          Icons.refresh,
                          color: GeneralColor.secondColor,
                          size: 30,
                        ),
                      ),
                    );
                  }
                },
              ),
            ),
          ),
          // Container(
          //   height: 160,
          //   padding: EdgeInsets.fromLTRB(0, marginTop, 10, 0),
          //   child: Column(
          //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //     children: [
          //       Row(
          //         children: [
          //           Spacer(),
          //           Image.asset(
          //             'assets/images/app_logo.png',
          //             width: screenWidth / 2,
          //             height: 110,
          //             fit: BoxFit.fill,
          //           ),
          //         ],
          //       ),
          //     ],
          //   ),
          // ),
        ],
      ),
    );
  }
}
