import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skycash/Ui/Utils/Progress.dart';

import '../../Cubit/HomeCubit/HomeCubit.dart';
import '../../Utils/Colors/GeneralColor.dart';
import '../../Utils/FontSizeFile.dart';
import '../../Utils/Language/translation_strings.dart';
import '../Screens/Home/notifications/notifications_screen.dart';

class MainHeader extends StatefulWidget {
  @override
  _MainHeader createState() => _MainHeader();
}

class _MainHeader extends State<MainHeader> {
  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double marginTop = MediaQuery.of(context).padding.top;
    return Stack(
      children: [
        Image.asset(
          'assets/images/header.png',
          width: screenWidth,
          height: 140,
          fit: BoxFit.fill,
        ),
        Positioned.fill(
          child: Container(
            alignment: Alignment.centerRight,
            margin: const EdgeInsets.fromLTRB(0, 0, 80, 55),
            child: InkWell(
              onTap: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => NotificationsScreen()));
              },
              child: Image.asset(
                'assets/images/bell.png',
                width: 35,
                height: 35,
              ),
            ),
          ),
        ),
        Container(
          alignment: Alignment.centerRight,
          margin: const EdgeInsets.fromLTRB(0, 35, 30, 0),
          child: InkWell(
            onTap: () {
              Progress.show(context);
              BlocProvider.of<HomeCubit>(context).getServices(context);
            },
            child: Image.asset(
              'assets/images/update.png',
              width: 35,
              height: 35,
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(left: 20, right: 20, top: 80),
          child: BlocProvider(
            create: (_) => HomeCubit()..getBalance(context),
            child: BlocConsumer<HomeCubit, HomeState>(
              listener: (context, state) {},
              builder: (context, state) {
                if (state is BalanceLoadingState) {
                  return CircularProgressIndicator();
                } else if (state is BalanceSuccessState) {
                  return InkWell(
                    onTap: () {
                      BlocProvider.of<HomeCubit>(context).getBalance(context);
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
                                fontSize: FontSizeFile.xxxs_size,
                              ),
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
                              state.balanceResponse.data!.cashCredit.toString(),
                              style: TextStyle(
                                color: GeneralColor.white,
                                fontSize: FontSizeFile.xxxs_size,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                } else {
                  return InkWell(
                    onTap: () {
                      BlocProvider.of<HomeCubit>(context).getBalance(context);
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
        ),
        Container(
          height: 160,
          padding: EdgeInsets.fromLTRB(10, marginTop, 10, 5),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Spacer(),
                  Image.asset(
                    'assets/images/app_logo.png',
                    width: 160,
                    height: 115,
                    fit: BoxFit.fill,
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
