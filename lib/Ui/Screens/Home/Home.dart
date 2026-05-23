import 'dart:io';
import 'dart:typed_data';
import 'package:mogapayment/Ui/Screens/Services/ProvidersTest.dart' as ps;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mogapayment/Utils/Colors/GeneralColor.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:mogapayment/Utils/Common.dart';
import '../../../Cubit/HomeCubit/HomeCubit.dart';
import '../../../Datebase/Entity/Category.dart';
import '../../../Model/Response/ServicesResponse/ServicesListResponse.dart';
import '../../../Utils/AppUrl.dart';
import '../../../Utils/Language/translation_strings.dart';
import '../../Utils/AppBarCustom.dart';
import '../../Utils/NetworkErrorFullPage.dart';
import '../../Utils/ProgressWidget.dart';
import '../../Utils/UtilsFunctions.dart';
import '../../Widgets/Home/CategoryTile.dart';
import '../Services/Favourite.dart';
import 'MainHome.dart';

class Home extends StatefulWidget {
  @override
  _Home createState() => _Home();
}

class _Home extends State<Home> {
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey();
  String lan = "";

  double? tileWidth;
  double? tileHeight;

  @override
  void initState() {
    super.initState();

    _loadLanguage();
  }

  Future<void> _loadLanguage() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      lan = prefs.getString(Common.LANGUAGE) ?? "ar";
    });
  }

  @override
  Widget build(BuildContext context) {
    double marginTop = MediaQuery.of(context).padding.top;

    // Calculate tile size
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;

    int itemsCount = 4;
    double aspectRatio = 0.9;

    if (screenHeight < 500) {
      itemsCount = 3;
      aspectRatio = 0.8;
    }

    tileWidth = (screenWidth - 10 * (itemsCount + 1)) / itemsCount;
    tileHeight = tileWidth! * aspectRatio;

    return WillPopScope(
      onWillPop: () async => false,
      child: Scaffold(
        key: scaffoldKey,
        body: Column(
          children: [
            /// 🔹 AppBar
            Container(
              margin: EdgeInsets.fromLTRB(0, marginTop, 0, 0),
              child: AppBarCustom(
                Translations.of(context)!.services,
                () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => MainHome()),
                  );
                },
              ),
            ),

            /// 🔹 Content
            Expanded(
              child: Stack(
                children: [
                  /// Background
                  Positioned.fill(
                    child: Image.asset(
                      'assets/images/985761b2-44ea-4a5e-87ab-4c629955d84e.png',
                      fit: BoxFit.fill,
                    ),
                  ),

                  /// Overlay
                  Positioned.fill(
                    child: Container(
                      color: Colors.white.withOpacity(0.6),
                    ),
                  ),

                  /// Bloc
                  BlocProvider(
                    create: (_) => HomeCubit()..getLocalCategories(context),
                    child: BlocConsumer<HomeCubit, HomeState>(
                      listener: (context, state) {},
                      builder: (context, state) {
                        if (state is CategoriesLoadState) {
                          return const Center(
                            child: CircularProgressIndicator(),
                          );
                        } else if (state is CategoriesSuccessState) {
                          final dataList = state.dataList;

                          return _buildCategoriesGrid(
                            dataList,
                            itemsCount,
                            aspectRatio,
                          );
                        } else if (state is CategoriesErrorState) {
                          UtilsFunctions.createToast(state.message);
                          return NetworkErrorFullPage();
                        } else {
                          return const SizedBox();
                        }
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 🔹 Grid
  Widget _buildCategoriesGrid(
    List<Category> categories,
    int crossAxisCount,
    double aspectRatio,
  ) {
    return MediaQuery.removePadding(
      context: context,
      removeTop: true,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 10),
        child: GridView.builder(
          addAutomaticKeepAlives: false,
          addRepaintBoundaries: true,
          cacheExtent: 1000,
          physics: const ClampingScrollPhysics(),
          itemCount: categories.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            childAspectRatio: aspectRatio,
            mainAxisSpacing: 5,
            crossAxisSpacing: 5,
          ),
          itemBuilder: (context, index) {
            final category = categories[index];

            return CategoryTile(
              category: category,
              width: tileWidth!,
              height: tileHeight!,
            );


          },
        ),
      ),
    );
  }
}


