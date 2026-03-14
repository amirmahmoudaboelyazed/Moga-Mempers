import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:mogapayment/Utils/Common.dart';
import '../../../Cubit/HomeCubit/HomeCubit.dart';
import '../../../Datebase/Entity/Category.dart';
import '../../../Utils/Language/translation_strings.dart';
import '../../Utils/AppBarCustom.dart';
import '../../Utils/NetworkErrorFullPage.dart';
import '../../Utils/ProgressWidget.dart';
import '../../Utils/UtilsFunctions.dart';
import '../../Widgets/Home/CategoryTile.dart';
import 'MainHome.dart';

class Home extends StatefulWidget {
  @override
  _Home createState() => _Home();
}

class _Home extends State<Home> {
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey();
  String lan = "";
  Map<String, Uint8List> imageCache = {};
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

  /// Preload images into memory
  Future<void> preloadImages(List<Category> categories) async {
    for (var category in categories) {
      if (category.icon.isNotEmpty && !imageCache.containsKey(category.icon)) {
        try {
          final bytes = await File(category.icon).readAsBytes();
          imageCache[category.icon] = bytes;
        } catch (e) {
          print("Failed to load ${category.icon}: $e");
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    double marginTop = MediaQuery.of(context).padding.top;

    // Calculate tile size once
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
            // Custom AppBar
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

            // Content
            Expanded(
              child: Stack(
                children: [
                  // Background
                  Positioned.fill(
                    child: Image.asset(
                      'assets/images/login_background.jpg',
                      fit: BoxFit.cover,
                    ),
                  ),

                  // Overlay
                  Positioned.fill(
                    child: Container(
                      color: Colors.white.withOpacity(0.6),
                    ),
                  ),

                  // Bloc content
                  BlocProvider(
                    create: (_) => HomeCubit()..getLocalCategories(context),
                    child: BlocConsumer<HomeCubit, HomeState>(
                      listener: (context, state) {},
                      builder: (context, state) {
                        if (state is CategoriesLoadState) {
                          return ProgressWidget();
                        } else if (state is CategoriesSuccessState) {
                          final dataList = state.dataList;
                          preloadImages(dataList); // preload images
                          return _buildCategoriesGrid(dataList, itemsCount, aspectRatio);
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

  Widget _buildCategoriesGrid(List<Category> categories, int crossAxisCount, double aspectRatio) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 10),
      child: GridView.builder(
        physics: const ClampingScrollPhysics(),
        shrinkWrap: true,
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
            imageCache: imageCache,
          );
        },
      ),
    );
  }
}