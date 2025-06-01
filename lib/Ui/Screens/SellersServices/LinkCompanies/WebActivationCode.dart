import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mogapayment/Cubit/HomeCubit/HomeCubit.dart';
import 'package:mogapayment/Cubit/SellersCubit/sellers_cubit.dart';
import 'package:mogapayment/Ui/Screens/Home/Home.dart';
import 'package:mogapayment/Ui/Widgets/Home/AccountInfoSection.dart';
import 'package:mogapayment/Ui/Utils/AppBarCustom.dart';
import 'package:mogapayment/Ui/Utils/NetworkErrorFullPage.dart';
import 'package:mogapayment/Ui/Utils/ProgressWidget.dart';
import 'package:mogapayment/Ui/Utils/UtilsFunctions.dart';
import 'package:mogapayment/Utils/Colors/GeneralColor.dart';
import 'package:mogapayment/Utils/Language/translation_strings.dart';

import '../../../../Utils/FontSizeFile.dart';

class WebActivationCode extends StatefulWidget {
  @override
  _WebActivationCode createState() => _WebActivationCode();
}

class _WebActivationCode extends State<WebActivationCode> {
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
              'كود تفعيل الويب',
                  () {
                Navigator.pop(context);
              },
            ),
          ),
          Expanded(
            child: BlocProvider(
              create: (_) => SellersCubit()..getWebTempCode(context),
              child: BlocConsumer<SellersCubit, SellersState>(
                listener: (context, state) {},
                builder: (context, state) {
                  if (state is WebTempCodeLoadState) {
                    return ProgressWidget();
                  } else if (state is WebTempCodeSuccessState) {
                    return Center(
                      child:  Container(
                        margin: const EdgeInsets.all(5),
                        padding: const EdgeInsets.symmetric(vertical: 10,horizontal: 25),
                        decoration: BoxDecoration(
                          color: GeneralColor.white,
                          border: Border.all(
                              width: 1.5, color: GeneralColor.appColor),
                          borderRadius: BorderRadius.circular(15.0),
                        ),
                        child: Text(
                          state.webTemCodeResponse.data!,
                          textAlign: TextAlign.start,
                          style: TextStyle(
                              color: GeneralColor.black,
                              fontWeight: FontWeight.w700,
                              fontSize: FontSizeFile.xl_size),
                        ),
                      ),
                    );
                  } else if (state is WebTempCodeErrorState) {
                    UtilsFunctions.createToast(state.message);
                    return NetworkErrorFullPage();
                  } else {
                    return Container();
                  }
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
