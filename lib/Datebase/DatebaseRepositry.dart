import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:mogapayment/Datebase/Datebase/datebase.dart';
import 'package:mogapayment/Datebase/Entity/Category.dart';
import 'package:mogapayment/Datebase/Entity/Parameter.dart';
import 'package:mogapayment/Datebase/Entity/Provider.dart';
import 'package:mogapayment/Datebase/Entity/Service.dart';
import 'package:mogapayment/Model/Response/ServicesResponse/ServicesListResponse.dart';
import 'package:mogapayment/Ui/Utils/UtilsFunctions.dart';
import 'package:mogapayment/Utils/AppUrl.dart';
import 'package:path/path.dart' as file_extension;
import 'package:image/image.dart' as img;
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';

import 'DatabaseProvider.dart';

class DataBaseRepositry {
  static storeData(Data data, BuildContext context) async {
    try {
      await storeCategories(data.item!.categories!);
      await storeProviders(data.item!.providers!);
      await storeServices(data.item!.services!);
      await storeParameters(data.item!.parameters!);
    } catch (e) {
      print("EX : $e");
    }
  }

  static storePartialServiceData(Data data, BuildContext context) async {
    try {
      await storeServices(data.item!.services!);
      await storeParameters(data.item!.parameters!);
    } catch (e) {
      print("EXPartialData : $e");
    }
  }

  static updateServiceAndProviderData(List<Providers> providers) async {
    try {
      await updateProviderIcon(providers);

    } catch (e) {
      print("EXPartialData : $e");
    }
  }

  ///////////////// insert //////////////////////////

  static storeCategories(List<Categories> categories) async {
    final database = await DatabaseProvider.database;

    final categoriesDao = database.categoryDao;
    List<Category> list = [];
    Category category;
    for (int i = 0; i < categories.length; i++) {
      Categories item = categories.elementAt(i);
      String icon;
      final ext = file_extension.extension(item.icon ?? '');
      final fileName = '${item.nameAr}$ext';
      final url = "https://${AppUrl.AppDomain}${item.icon}";
      // final file = await saveImage("https://${AppUrl.AppDomain}${item.icon}", iconName);
      final file =  await downloadAndCompressImage(url, fileName);
      final iconPath = file?.path ?? "";
      // if (file != null) {
      //   icon = file.path;
      // } else {
      //   icon = item.icon!;
      // }
      category = Category(
          item.id!, item.nameAr!, item.descriptionAr!, iconPath, item.sort!);

      list.add(category);
      await categoriesDao.insertCategory(category);
    }
  }

  static storeProviders(List<Providers> providers) async {
    final database = await DatabaseProvider.database;
    final providersDao = database.providerDao;
    List<Provider> list = [];
    for (int i = 0; i < providers.length; i++) {
      try {
        Providers item = providers.elementAt(i);
        Provider provider = Provider(
            item.id ?? 0,
            item.nameAr ?? "",
            item.descriptionAr ?? "",
            item.icon ?? "",
            item.sort ?? 0,
            item.categoryId ?? 0);
        list.add(provider);
        await providersDao.insertProvider(provider);
      } catch (e) {
        print(e.toString());
      }
    }
  }

  static storeServices(List<Services> services) async {
    final database = await DatabaseProvider.database;
    final servicesDao = database.serviceDao;
    List<Service> list = [];
    for (int i = 0; i < services.length; i++) {
      try {
        Services item = services.elementAt(i);
        Service service = Service(
          item.id ?? 0,
          item.nameAr ?? "",
          item.icon ?? "",
          item.sort ?? 0,
          item.providerId ?? 0,
          item.currentServiceProviderId ?? 0,
          item.serviceConfig!.descriptionAr ?? "",
          item.serviceConfig!.poweredByAr ?? "",
          item.serviceConfig!.priceValue ?? 0,
          item.serviceConfig!.priceMinValue ?? 0,
          item.serviceConfig!.priceMaxValue ?? 0,
          item.serviceConfig!.paymentType ?? 0,
          item.isFav ?? false,
          item.serviceConfig!.ExceptionCase ?? 0,
          item.serviceVersion ?? 0,
          item.fawryCode ?? "",
          item.fieldsAutoUpdateEnabled  ?? false,
        );
        // print("serviceVersion: ${item.serviceVersion}");

        list.add(service);

        await servicesDao.insertService(service);
      } catch (e) {
        print("storeServices: ${e.toString()}");
      }
    }
  }

  static storeParameters(List<Parameters> parameters) async {
    final database = await DatabaseProvider.database;
    final parametersDao = database.parameterDao;
    List<Parameter> list = [];
    for (int i = 0; i < parameters.length; i++) {
      try {
        Parameters item = parameters.elementAt(i);
        Parameter parameter = Parameter(
            item.id ?? 0,
            item.nameAr ?? "",
            item.minLength ?? 0,
            item.maxLength ?? 0,
            item.controleType ?? 0,
            item.serviceId ?? 0,
            item.key ?? "");
        // print("item.key: ${item.key}");
        try {
          list.add(parameter);
        } catch (ex) {
          print("ParametersEx: ${ex.toString()}");
          continue;
        }
        try {
          await parametersDao.insertParameter(parameter);
        } catch (ex) {
          print("ParametersEx1: ${ex.toString()}");
          continue;
        }
      } catch (e) {
        // print("ParametersEx2: ${e.toString()}");
      }
    }
    UtilsFunctions.createToast("Done");
  }

  ///////////////////////////////////////

  ///// Store Partial Data

  static Future<bool> storePartialData(Data data, BuildContext context) async {
    bool isCat=false, isPro=false, isSer=false, isPara=false, isSuccess=false;
    try {
      isCat= await storePartialCategories(data.item!.categories!);
      isPro= await storeOneProvider(data.item!.providers!);
      isSer = await storeOneService(data.item!.services!);
      isPara =await storeNewParameter(data.item!.parameters!);
    } catch (e) {
      print("storePartialDataEX : $e");
    }
    if (isCat && isPro&& isSer&& isPara){
      isSuccess=true;
    }
    return isSuccess;
  } ///// Store Unsaved Data

  static storeUnsavedData(Data data, BuildContext context) async {
    try {
      await storeOneProvider(data.item!.providers!);
      await storeOneService(data.item!.services!);
      await storeNewParameter(data.item!.parameters!);
    } catch (e) {
      print("storeUnsavedDataEX : $e");
    }
  }

  static Future<bool> storePartialCategories(List<Categories> categories) async {
    final database = await DatabaseProvider.database;
    final categoriesDao = database.categoryDao;

    bool anySaved = false;
    final toInsert = <Category>[];

    for (final item in categories) {
      try {
        final existing = await categoriesDao.getCategory(item.id.toString() ?? '');

        if (existing == null) {
          final extension = file_extension.extension(item.icon ?? "");
          final iconName = "${item.nameAr ?? "icon"}$extension";

          final file = await saveImage(
            "https://${AppUrl.AppDomain}${item.icon}",
            iconName,
          );

          final category = Category(
            item.id ?? 0,
            item.nameAr ?? "",
            item.descriptionAr ?? "",
            file?.path ?? item.icon ?? "",
            item.sort ?? 0,
          );

          toInsert.add(category);
          anySaved = true;
        } else {
          print("⏩ Category already exists: ${existing.id}");
        }
      } catch (e) {
        print("⚠️ Failed to prepare category ${item.id}: $e");
      }
    }

    if (toInsert.isNotEmpty) {
      await categoriesDao.insertCategories(toInsert);
      print("✅ Inserted ${toInsert.length} categories in one transaction");
    }

    return anySaved;
  }


  ///// Store Category
  static Future<bool> storeOneCategory(List<Categories> categories) async {
    bool isSaved = false;
    final database = await DatabaseProvider.database;
    final categoriesDao = database.categoryDao;
    for (int i = 0; i < categories.length; i++) {
      try {
        Categories item = categories.elementAt(i);
        print("New Category Id: ${item.id}");
        Category category;
        Category? response = await isCategoryExist(item.id.toString());
        if (response == null) {
          final extension = file_extension.extension(item.icon!);
          String iconName = "${item.nameAr!}$extension";
          String icon;
          final file = await saveImage(
              "https://${AppUrl.AppDomain}${item.icon}", iconName);
          if (file != null) {
            icon = file.path;
          } else {
            icon = item.icon!;
          }
          category = Category(
              item.id!, item.nameAr!, item.descriptionAr!, icon, item.sort!);

          await categoriesDao.insertCategory(category);
          isSaved = true;
        } else {
          print("No Category Stored: ${response.id}");
          isSaved = false;
        }
      } catch (e) {
        print("storeOneCategory: ${e.toString()}");
        isSaved = false;
      }
    }
    return isSaved ;
  }

///// Store Provider
  static Future<bool> storeOneProvider(List<Providers> providers) async {
    bool isSaved = false;
    final database = await DatabaseProvider.database;
    final providersDao = database.providerDao;
    for (int i = 0; i < providers.length; i++) {
      try {
        Providers item = providers.elementAt(i);
        Provider? response = await isProviderExist(item.id.toString());
        if (response == null) {
          final extension = file_extension.extension(item.icon!);
          String iconName = "${item.nameAr!}$extension";
          String icon;
          final file = await saveImage(
              "https://${AppUrl.AppDomain}${item.icon}", iconName);
          if (file != null) {
            icon = file.path;
          } else {
            icon = item.icon!;
          }
          Provider provider = Provider(
              item.id ?? 0,
              item.nameAr ?? "",
              item.descriptionAr ?? "",
              icon,
              item.sort ?? 0,
              item.categoryId ?? 0);
          await providersDao.insertProvider(provider);
          isSaved = true;
        } else {
          print("No Provider Stored: ${response.id}");
          isSaved = false;
        }
      } catch (e) {
        print("storeOneProviderEx: ${e.toString()}");
        isSaved = false;
      }
    }
    return isSaved;
  }

  ///// update one service
  static Future<bool> storeOneService(List<Services> services) async {
    bool isSaved = false;
    final database = await DatabaseProvider.database;
    final servicesDao = database.serviceDao;
    for (int i = 0; i < services.length; i++) {
      try {
        Services item = services.elementAt(i);
        Service? service = await servicesDao.isFavService(item.id.toString());
        if (service == null) {
          Service service = Service(
            item.id ?? 0,
            item.nameAr ?? "",
            item.icon ?? "",
            item.sort ?? 0,
            item.providerId ?? 0,
            item.currentServiceProviderId ?? 0,
            item.serviceConfig!.descriptionAr ?? "",
            item.serviceConfig!.poweredByAr ?? "",
            item.serviceConfig!.priceValue ?? 0,
            item.serviceConfig!.priceMinValue ?? 0,
            item.serviceConfig!.priceMaxValue ?? 0,
            item.serviceConfig!.paymentType ?? 0,
            item.isFav ?? false,
            item.serviceConfig!.ExceptionCase ?? 0,
            item.serviceVersion ?? 0,
            item.fawryCode ?? "",
            item.fieldsAutoUpdateEnabled  ?? false,
          );
          try {
            await servicesDao.insertService(service);
            isSaved = true;
          } catch (ex) {
            print("storeServicesEx1: ${ex.toString()}");
            isSaved = false;
          }
        } else {
          print("No Service Stored: ${service.id}");
        }
      } catch (e) {
        isSaved = false;
      }
    }
    return isSaved;
  }

  static Future<bool> storeNewParameter(List<Parameters> parameters) async {
    bool isSaved = false;
    final database = await DatabaseProvider.database;
    final parametersDao = database.parameterDao;
    for (int i = 0; i < parameters.length; i++) {
      try {
        Parameters item = parameters.elementAt(i);
        Parameter? parameter = await isParameterExist(item.id.toString());
        if (parameter == null) {
          Parameter parameter = Parameter(
              item.id ?? 0,
              item.nameAr ?? "",
              item.minLength ?? 0,
              item.maxLength ?? 0,
              item.controleType ?? 0,
              item.serviceId ?? 0,
              item.key ?? "");
          // print("item.key: ${item.key}");
          try {
            await parametersDao.insertParameter(parameter);
            isSaved = true;
          } catch (ex) {
            print("ParametersEx1: ${ex.toString()}");
            isSaved = false;
          }
        }
      } catch (e) {
        print("ParametersEx2: ${e.toString()}");
        isSaved = false;
      }
    }

    UtilsFunctions.createToast("Done");
    return isSaved;
  }

  static Future<Category?> isCategoryExist(String categoryId) async {
    final database = await DatabaseProvider.database;
    final categoryDao = database.categoryDao;
    Category? category = await categoryDao.getCategory(categoryId);
    return category;
  }

  static Future<Provider?> isProviderExist(String providerId) async {
    final database = await DatabaseProvider.database;
    final providerDao = database.providerDao;
    Provider? provider = await providerDao.getProvider(providerId);
    return provider;
  }

  static Future<Parameter?> isParameterExist(String parameterId) async {
    final database = await DatabaseProvider.database;
    final parameterDao = database.parameterDao;
    Parameter? parameter = await parameterDao.getParameter(parameterId);
    return parameter;
  }

////////////// update service and provider icons ////////////
  static updateServiceIcon(List<Services> services) async {
    final database = await DatabaseProvider.database;
    final servicesDao = database.serviceDao;
    for (int i = 0; i < services.length; i++) {
      try {
        Services item = services.elementAt(i);
        final extension = file_extension.extension(item.icon!);
        String iconName = "${item.nameAr!}$extension";
        String icon;
        // print("iconName: $iconName");
        final file = await saveImage(
            "https://${AppUrl.AppDomain}${item.icon}", iconName);
        if (file != null) {
          print("ServiceFile.path:${file.path}");
          icon = file.path;
          // print("Saved");
        } else {
          icon = "";
          // print("Not Saved");
        }
        try {
          await servicesDao.updateServiceIcon(icon, "${item.id}");
        } catch (ex) {
          // print("storeServicesEx1: ${ex.toString()}");
          continue;
        }
      } catch (e) {
        // print("storeServices: ${e.toString()}");
      }
    }
  }

  /*static updateProviderIcon(List<Providers> providers) async {
    final database = await DatabaseProvider.database;
    final providersDao = database.providerDao;
    final servicesDao = database.serviceDao;
    for (int i = 0; i < providers.length; i++) {
      try {
        Providers item = providers.elementAt(i);
        final extension = file_extension.extension(item.icon!);
        String iconName = "${item.nameAr!}$extension";
        String icon;
        // print("iconName: $iconName");
        final file = await saveImage(
            "https://${AppUrl.AppDomain}${item.icon}", iconName);
        if (file != null) {
          // print("ProvidersFile.path:${file.path}");
          icon = file.path;
          // print("Saved");
        } else {
          icon = "";
          // print("Not Saved");
        }
        await providersDao.updateProviderIcon(icon, "${item.id}");
        await servicesDao.updateServiceIcon(icon, "${item.id}");
      } catch (e) {
        print(e.toString());
      }
    }
  }*/

  static Future<void> updateProviderIcon(List<Providers> providers) async {
    final database = await $FloorAppDatabase.databaseBuilder('app_database.db').build();
    final providersDao = database.providerDao;
    final servicesDao = database.serviceDao;

    for (final item in providers) {
      try {
        final ext = file_extension.extension(item.icon ?? '');
        final fileName = '${item.nameAr}$ext';
        final url = "https://${AppUrl.AppDomain}${item.icon}";

        final file = await saveImage(url, fileName);

        final iconPath = file?.path ?? "";
        await providersDao.updateProviderIcon(iconPath, "${item.id}");
        await servicesDao.updateServiceIcon(iconPath, "${item.id}");
      } catch (e) {
        print('Error: $e');
      }
    }
  }
  static Future<File?> saveAndResizeImage(String url, String name) async {
    try {
      final response = await Dio().get<List<int>>(url, options: Options(responseType: ResponseType.bytes));
      final imageBytes = response.data!;
      final img.Image? originalImage = img.decodeImage(imageBytes);

      if (originalImage == null) return null;

      final resizedImage = img.copyResize(originalImage, width: 100); // ⬅️ قلل الحجم
      final directory = await getApplicationDocumentsDirectory();
      final filePath = '${directory.path}/$name';
      final file = File(filePath)..writeAsBytesSync(img.encodeJpg(resizedImage, quality: 70));

      return file;
    } catch (e) {
      print("Image resize error: $e");
      return null;
    }
  }

  static  Future<File?> downloadAndCompressImage(String url, String fileName) async {
    try {
      final dio = Dio();
      final response = await dio.get<List<int>>(url,
          options: Options(responseType: ResponseType.bytes));

      if (response.statusCode == 200) {
        // فك ترميز الصورة
        final image = img.decodeImage(response.data!);
        if (image == null) return null;

        // ضغط الصورة إلى JPEG وجودة 70%
        final compressed = img.encodeJpg(image, quality: 70);

        // تحديد مسار التخزين
        final dir = await getApplicationDocumentsDirectory();
        final filePath = file_extension.join(dir.path, fileName);

        final file = File(filePath);
        await file.writeAsBytes(compressed);
        return file;
      }
    } catch (e) {
      print("Error downloading/compressing: $e");
    }
    return null;
  }

  ///////////////////////////////////////
  static bool isNumeric(String s) {
    if (s == null) {
      return false;
    }
    return double.tryParse(s) != null;
  }

  /////////////// get All Services//////////////
  static Future<List<Service>> getAllServices(id) async {
    final database = await DatabaseProvider.database;
    final servicesDao = database.serviceDao;
    List<Service> list = await servicesDao.getAllServices();
    List<Service> searchedList = [];
    if (id == "") {
      for (var element in list) {
        searchedList.add(element);
      }
    } else {
      if (isNumeric(id)) {
        for (var element in list) {
          if(element.FawryCode.contains(id)){
            searchedList.add(element);
          }else if(element.id==id){
            searchedList.add(element);
          }
          // element.FawryCode.contains(id) ? searchedList.add(element) : null;
        }
      } else {
        for (var element in list) {
          element.nameAr.contains(id) ? searchedList.add(element) : null;
        }
      }
    }

    return searchedList;
  }

  ///////////////////////// retrieve ////////////////////////

  static Future<List<Category>> getCategories() async {
    final database = await DatabaseProvider.database;
    final categoriesDao = database.categoryDao;
    List<Category> list = await categoriesDao.getCategories();
    return list;
  }

  static Future<List<Provider>> getAllProviders() async {
    final database = await DatabaseProvider.database;
    final providersDao = database.providerDao;
    List<Provider> list = await providersDao.getAllProviders();
    return list;
  }

  static Future<List<Provider>> getProviders(String categoryID) async {
    final database = await DatabaseProvider.database;
    final providersDao = database.providerDao;
    List<Provider> list = await providersDao.getProviders(categoryID);
    return list;
  }

  static Future<List<Service>> getServices(String providerID) async {
    final database = await DatabaseProvider.database;
    final servicesDao = database.serviceDao;
    List<Service> list = await servicesDao.getServices(providerID);
    return list;
  }

  static Future<List<Parameter>> getParameters(String serviceID) async {
    final database = await DatabaseProvider.database;
    final parametersDao = database.parameterDao;
    List<Parameter> list = await parametersDao.getParameters(serviceID);
    return list;
  }

  ///////////////////////// delete ////////////////////////

  static Future<bool> removeCategoriesFromDateBase() async {
    final database = await DatabaseProvider.database;
    final categoryDao = database.categoryDao;

    await categoryDao.deleteAllCategories();
    List<Category> list = await categoryDao.getCategories();
    if (list.isEmpty) {
      return true;
    } else {
      return false;
    }
  }

  static Future<bool> removeProvidersFromDateBase() async {
    final database = await DatabaseProvider.database;
    final providerDao = database.providerDao;

    await providerDao.deleteAllProviders();
    List<Provider> list = await providerDao.getAllProviders();
    if (list.isEmpty) {
      return true;
    } else {
      return false;
    }
  }

  static Future<bool> removeServicesFromDateBase() async {
    final database = await DatabaseProvider.database;
    final servicesDao = database.serviceDao;

    await servicesDao.deleteAllServices();
    List<Service> list = await servicesDao.getAllServices();
    if (list.isEmpty) {
      return true;
    } else {
      return false;
    }
  }

  static Future<bool> removeOneServiceFromDateBase(String serviceID) async {
    final database = await DatabaseProvider.database;
    final servicesDao = database.serviceDao;
    try {
      await servicesDao.deleteOneService(serviceID);
    } catch (e) {
      // print("deleteOneService: ${e.toString()}");
    }
    Service? service = await servicesDao.isFavService(serviceID);
    if (service == null) {
      return true;
    } else {
      return false;
    }
  }

  static Future<bool> removeCategoriesIfExistFromDateBase(
      String categoryId) async {
    final database = await DatabaseProvider.database;
    final categoryDao = database.categoryDao;
    try {
      await categoryDao.deleteCategoriesIfExist(categoryId);
    } catch (e) {
      print("deleteOne category: ${e.toString()}");
    }
    Category? category = await categoryDao.getCategory(categoryId);
    if (category == null) {
      return true;
    } else {
      return false;
    }
  }

  static Future<bool> removeProvidersIfExistFromDateBase(
      String providerID) async {
    final database = await DatabaseProvider.database;
    final providerDao = database.providerDao;
    try {
      await providerDao.deleteProvidersIfExist(providerID);
    } catch (e) {
      print("deleteOneService: ${e.toString()}");
    }
    Provider? provider = await providerDao.getProvider(providerID);
    if (provider == null) {
      return true;
    } else {
      return false;
    }
  }

  static Future<bool> removeParametersFromDateBase() async {
    final database = await DatabaseProvider.database;
    final parameterDao = database.parameterDao;

    await parameterDao.deleteAllParameters();
    List<Parameter> list = await parameterDao.getAllParameters();
    if (list.isEmpty) {
      return true;
    } else {
      return false;
    }
  }

  static Future<bool> removeParametersForOneServiceFromDateBase(
      String serviceID) async {
    try {
      final database =
          await $FloorAppDatabase.databaseBuilder('app_database.db').build();
      final parameterDao = database.parameterDao;
      try {
        await parameterDao.deleteParametersForOneService(serviceID);
      } catch (e) {
        // print("deleteParametersForOneService: ${e.toString()}");
      }
      List<Parameter> list = await parameterDao.getParameters(serviceID);
      // print("Parameterslist: ${list.toString()}");

      if (list.isEmpty) {
        return true;
      } else {
        return false;
      }
    } catch (e) {
      // print("deleteParametersForOneService1: ${e.toString()}");
      return false;
    }
  }

  //////////////////////// favourite //////////////////////

  static Future<Service?> isFav(String serviceID) async {
    final database = await DatabaseProvider.database;
    final servicesDao = database.serviceDao;
    Service? service = await servicesDao.isFavService(serviceID);
    return service;
  }

  static Future<void> updateFavService(bool isFav, String serviceID) async {
    final database = await DatabaseProvider.database;
    final servicesDao = database.serviceDao;
    await servicesDao.updateServices(isFav, serviceID);
  }

  static Future<List<Service>> getFavServices() async {
    final database = await DatabaseProvider.database;
    final servicesDao = database.serviceDao;
    List<Service> list = await servicesDao.getFavServices();
    // List<Service> favList = [];
    // for (var element in list) {
    //   element.isFavourite == true ? favList.add(element) : null;
    // }

    return list;
  }

  //////// download image to local
  static Future<File?> saveImage(String url, String imageName) async {
    final appStorage = await getApplicationDocumentsDirectory();
    // final path=createFolder("MogaPayment");
    final File file = File('${appStorage.path}/$imageName');

    try {
      final response = await Dio().get(url,
          options: Options(
            responseType: ResponseType.bytes,
            followRedirects: false,
            receiveTimeout: Duration.zero,
          ));

      final raf = file.openSync(mode: FileMode.write);
      raf.writeFromSync(response.data);
      await raf.close();

      return file;
    } catch (e) {
      print("Save Image Error: ${e.toString()}");
      return null;
    }
  }

  static Future<String> createFolder(String cow) async {
    final dir = Directory((Platform.isAndroid
                ? await getExternalStorageDirectory() //FOR ANDROID
                : await getApplicationSupportDirectory() //FOR IOS
            )!
            .path +
        '/$cow');
    var status = await Permission.storage.status;
    if (!status.isGranted) {
      await Permission.storage.request();
    }
    if ((await dir.exists())) {
      return dir.path;
    } else {
      dir.create();
      return dir.path;
    }
  }
}
