import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skycash/Cubit/HomeCubit/HomeCubit.dart';
import 'package:skycash/Utils/Colors/GeneralColor.dart';
import 'package:skycash/Utils/FontSizeFile.dart';
import 'package:skycash/Utils/Language/translation_strings.dart';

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
          height: 130,
          fit: BoxFit.fill,
        ),
        Positioned.fill(
          child: Container(
            alignment: Alignment.center,
            margin: const EdgeInsets.fromLTRB(0, 20, 0, 0),
            child: Image.asset(
              'assets/images/bell.png',
              width: 35,
              height: 35,
            ),
          ),
        ),
        Container(
          height: 130,
          padding: EdgeInsets.fromLTRB(10, marginTop, 10, 5),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Spacer(),
                  Image.asset(
                    'assets/images/app_logo.png',
                    width: 90,
                    height: 60,
                    fit: BoxFit.fill,
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Text(
                        "${Translations.of(context)!.credit}  :  ",
                        style: TextStyle(
                            color: GeneralColor.white,
                            fontWeight: FontWeight.w700,
                            fontSize: FontSizeFile.s_size),
                      ),
                      BlocProvider(
                        create: (_) => HomeCubit()..getBalance(context),
                        child: BlocConsumer<HomeCubit, HomeState>(
                          listener: (context, state) {},
                          builder: (context, state) {
                            if (state is BalanceSuccessState) {
                              return Text(
                                state.balanceResponse.data!.serviceCredit
                                    .toString(),
                                style: TextStyle(
                                    color: GeneralColor.white,
                                    fontWeight: FontWeight.w700,
                                    fontSize: FontSizeFile.s_size),
                              );
                            } else {
                              return Container();
                            }
                          },
                        ),
                      ),
                    ],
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
