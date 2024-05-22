import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mogapayment/Cubit/HomeCubit/HomeCubit.dart';
import 'package:mogapayment/Ui/Screens/Home/Home.dart';
import 'package:mogapayment/Ui/Widgets/Home/AccountInfoSection.dart';
import 'package:mogapayment/Ui/Utils/AppBarCustom.dart';
import 'package:mogapayment/Ui/Utils/NetworkErrorFullPage.dart';
import 'package:mogapayment/Ui/Utils/ProgressWidget.dart';
import 'package:mogapayment/Ui/Utils/UtilsFunctions.dart';
import 'package:mogapayment/Utils/Colors/GeneralColor.dart';
import 'package:mogapayment/Utils/Language/translation_strings.dart';

class PersonalProfile extends StatefulWidget {
  @override
  _PersonalProfile createState() => _PersonalProfile();
}

class _PersonalProfile extends State<PersonalProfile> {
  @override
  Widget build(BuildContext context) {
    MediaQueryData mediaQuery = MediaQuery.of(context);
    double marginTop = mediaQuery.padding.top;
    return Scaffold(
      backgroundColor: GeneralColor.wGrey,
      body: Column(
        children: [
          Container(
            margin: EdgeInsets.fromLTRB(0, marginTop, 0, 10),
            child: AppBarCustom(
              Translations.of(context)!.personalProfile,
              () {
                Navigator.pop(context);
              },
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              child: BlocProvider(
                create: (_) => HomeCubit()..getAccountInfo(context),
                child: BlocConsumer<HomeCubit, HomeState>(
                  listener: (context, state) {},
                  builder: (context, state) {
                    if (state is AccountInfoLoadState) {
                      return ProgressWidget();
                    } else if (state is AccountInfoSuccessState) {
                      return AccountInfoSection(state.accountInfo.data!);
                    } else if (state is AccountInfoErrorState) {
                      UtilsFunctions.createToast(state.message);
                      return NetworkErrorFullPage();
                    } else {
                      return Container();
                    }
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
