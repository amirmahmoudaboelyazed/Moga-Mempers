import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mogapayment/Cubit/HomeCubit/HomeCubit.dart';
import 'package:mogapayment/Cubit/SellersCubit/sellers_cubit.dart';
import 'package:mogapayment/Ui/Screens/Home/Home.dart';
import 'package:mogapayment/Ui/Screens/Home/MainHome.dart';
import 'package:mogapayment/Ui/Widgets/Home/AccountInfoSection.dart';
import 'package:mogapayment/Ui/Utils/AppBarCustom.dart';
import 'package:mogapayment/Ui/Utils/NetworkErrorFullPage.dart';
import 'package:mogapayment/Ui/Utils/ProgressWidget.dart';
import 'package:mogapayment/Ui/Utils/UtilsFunctions.dart';
import 'package:mogapayment/Utils/Colors/GeneralColor.dart';
import 'package:mogapayment/Utils/Language/translation_strings.dart';

import '../../../Utils/RoundedButton.dart';
import '../../../Widgets/Home/GoldenPointsInfoSection.dart';
import '../../Settings/ChangePassword.dart';

class GoldenPoints extends StatefulWidget {
  @override
  _GoldenPoints createState() => _GoldenPoints();
}

class _GoldenPoints extends State<GoldenPoints> {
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
              'نقاطي',
                  () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => MainHome()));
              },
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              child: BlocProvider(
                create: (_) => SellersCubit()..getGoldenPoints(context),
                child: BlocConsumer<SellersCubit, SellersState>(
                  listener: (context, state) {},
                  builder: (context, state) {
                    if (state is SellerGoldenPointsLoadState) {
                      return ProgressWidget();
                    } else if (state is SellerGoldenPointsSuccessState) {
                      return SingleChildScrollView(
                        physics: const ClampingScrollPhysics(),
                        child: Container(
                          margin: const EdgeInsets.fromLTRB(10, 0, 10, 0),
                          child: MediaQuery.removePadding(context: context,
                              removeTop: true,
                              child: Column(
                                children: [
                                  ListView.builder( reverse: true,
                                      physics: const NeverScrollableScrollPhysics(),
                                      shrinkWrap: true,
                                      itemCount: state.pointsCreditResponse.data!.length,
                                      itemBuilder: (context, index) => GoldenPointsInfoSection(state.pointsCreditResponse.data![index])),

                                /*  Container(
                                    margin: const EdgeInsets.fromLTRB(0, 10, 0, 5),
                                  ),
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Container(
                                          margin: const EdgeInsets.fromLTRB(0, 20, 0, 10),
                                          child: RoundedButton(
                                            'تحويل نقاطي',
                                                () {
                                              Navigator.push(
                                                  context,
                                                  MaterialPageRoute(
                                                      builder: (context) =>  ChangePassword()));
                                            },
                                            Colors.green,
                                            GeneralColor.white,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(
                                        width: 20,
                                      ),
                                      Expanded(
                                        child: Container(
                                          margin: const EdgeInsets.fromLTRB(
                                              0, 20, 0, 10),
                                          child: RoundedButton(
                                            'تقارير نقاطي',
                                                () {
                                                  Navigator.push(
                                                      context,
                                                      MaterialPageRoute(
                                                          builder: (context) =>  ChangePassword()));

                                            }, Colors.orange,
                                            GeneralColor.white,
                                          ),
                                        ),
                                      )


                                    ],
                                  ),*/
                                ],
                              ) ),
                        ),
                      );
                    } else if (state is SellerGoldenPointsErrorState) {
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
