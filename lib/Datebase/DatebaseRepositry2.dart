// import 'dart:developer';
//
// import 'package:flutter/material.dart';
// import 'package:mogapayment/Datebase/Datebase/datebase.dart';
// import 'package:mogapayment/Datebase/Entity/Category.dart';
// import 'package:mogapayment/Datebase/Entity/Parameter.dart';
// import 'package:mogapayment/Datebase/Entity/Provider.dart';
// import 'package:mogapayment/Datebase/Entity/Service.dart';
// import 'package:mogapayment/Model/Response/ServicesResponse/ServicesListResponse.dart';
// import 'package:mogapayment/Ui/Utils/UtilsFunctions.dart';
//
// class DataBaseRepositry2 {
//   static storeData(Data data, BuildContext context) async {
//
//     try {
//       await storeCategories(data.item!.categories!);
//       await storeProviders(data.item!.providers!);
//       await storeServices(data.item!.services!);
//       await storeParameters(data.item!.parameters!);
//     } catch (e) {
//       //print("EX : $e");
//     }
//   }
//
//   ///////////////// insert //////////////////////////
//
//   static storeCategories(List<Categories> categories) async {
//     final database =
//         await $FloorAppDatabase.databaseBuilder('app_database.db').build();
//
//     final categoriesDao = database.categoryDao;
//     List<Category> list = [];
//     for (int i = 0; i < categories.length; i++) {
//       Categories item = categories.elementAt(i);
//       Category category = Category(
//           item.id!, item.nameAr!, item.descriptionAr!, item.icon!, item.sort!);
//       list.add(category);
//       await categoriesDao.insertCategory(category);
//     }
//   }
//
//   static storeProviders(List<Providers> providers) async {
//     final database =
//         await $FloorAppDatabase.databaseBuilder('app_database.db').build();
//     final providersDao = database.providerDao;
//     List<Provider> list = [];
//     for (int i = 0; i < providers.length; i++) {
//       Providers item = providers.elementAt(i);
//       Provider provider = Provider(item.id!, item.nameAr!, item.descriptionAr!,
//           item.icon!, item.sort!, item.categoryId!);
//       list.add(provider);
//       await providersDao.insertProvider(provider);
//     }
//   }
//
//   static storeServices(List<Services> services) async {
//     final database =
//         await $FloorAppDatabase.databaseBuilder('app_database.db').build();
//     final servicesDao = database.serviceDao;
//     List<Service> list = [];
//     for (int i = 0; i < services.length; i++) {
//       Services item = services.elementAt(i);
//       try {
//         final service = Service(
//           item.id!,
//           item.nameAr!,
//           item.icon ?? "",
//           item.sort ?? 0,
//           item.providerId ?? 0,
//           item.currentServiceProviderId ?? 0,
//           item.serviceConfig!.descriptionAr ?? "",
//           item.serviceConfig!.poweredByAr ?? "",
//           item.serviceConfig!.priceValue ?? 0.0,
//           item.serviceConfig!.priceMinValue ?? 0.0,
//           item.serviceConfig!.priceMaxValue ?? 0.0,
//           item.serviceConfig!.paymentType ?? 0,
//           item.isFav ?? false,
//           item.serviceConfig!.ExceptionCase ?? 0,
//           item.serviceVersion ?? 0,
//           item.fawryCode ?? "",
//           item.fieldsAutoUpdateEnabled ?? false,
//           item.isMainService ?? false,
//           item.isAllowedService ?? false,
//           item.isNFCService ?? false,
//         );
//         list.add(service);
//         await servicesDao.insertService(service);
//       } catch (e) {
//         log(item.toJson().toString());
//       }
//     }
//   }
//
//   static storeParameters(List<Parameters> parameters) async {
//     final database =
//         await $FloorAppDatabase.databaseBuilder('app_database.db').build();
//     final parametersDao = database.parameterDao;
//     List<Parameter> list = [];
//     for (int i = 0; i < parameters.length; i++) {
//       Parameters item = parameters.elementAt(i);
//       try {
//         final parameter = Parameter(
//           item.id!,
//           item.nameAr!,
//           item.minLength ?? 0,
//           item.maxLength ?? 0,
//           item.controleType ?? 0,
//           item.serviceId ?? 0,
//           item.key ?? "",
//         );
//         list.add(parameter);
//         await parametersDao.insertParameter(parameter);
//       } catch (e) {
//         //print(e);
//       }
//     }
//     UtilsFunctions.createToast("Done");
//   }
//
//   ///////////////////////// retrieve ////////////////////////
//
//   static Future<List<Category>> getCategories() async {
//     final database =
//         await $FloorAppDatabase.databaseBuilder('app_database.db').build();
//     final categoriesDao = database.categoryDao;
//     List<Category> list = await categoriesDao.getCategories();
//     return list;
//   }
//
//   static Future<List<Provider>> getProviders(String categoryID) async {
//     final database =
//         await $FloorAppDatabase.databaseBuilder('app_database.db').build();
//     final providersDao = database.providerDao;
//     List<Provider> list = await providersDao.getProviders(categoryID);
//     return list;
//   }
//
//
//   static Future<String> getProvider(String id) async {
//     final database =
//     await $FloorAppDatabase.databaseBuilder('app_database.db').build();
//     final providersDao = database.providerDao;
//     Provider? list = await providersDao.getProvider(id);
//     return list!.icon;
//   }
//
//
//
//   static Future<List<Service>> getServices(String providerID) async {
//     final database =
//         await $FloorAppDatabase.databaseBuilder('app_database.db').build();
//     final servicesDao = database.serviceDao;
//     List<Service> list = await servicesDao.getServices(providerID);
//     return list;
//   }
//
//   static Future<List<Parameter>> getParameters(String serviceID) async {
//     final database =
//         await $FloorAppDatabase.databaseBuilder('app_database.db').build();
//     final parametersDao = database.parameterDao;
//     List<Parameter> list = await parametersDao.getParameters(serviceID);
//     return list;
//   }
//
//   ///////////////////////// delete ////////////////////////
//
//   static Future<bool> removeCategoriesFromDateBase() async {
//     final database =
//         await $FloorAppDatabase.databaseBuilder('app_database.db').build();
//     final categoryDao = database.categoryDao;
//
//     await categoryDao.deleteAllCategories();
//     List<Category> list = await categoryDao.getCategories();
//     if (list.isEmpty) {
//       return true;
//     } else {
//       return false;
//     }
//   }
//
//   static Future<bool> removeProvidersFromDateBase() async {
//     final database =
//         await $FloorAppDatabase.databaseBuilder('app_database.db').build();
//     final providerDao = database.providerDao;
//
//     await providerDao.deleteAllProviders();
//     List<Provider> list = await providerDao.getAllProviders();
//     if (list.isEmpty) {
//       return true;
//     } else {
//       return false;
//     }
//   }
//
//   static Future<bool> removeServicesFromDateBase() async {
//     final database =
//         await $FloorAppDatabase.databaseBuilder('app_database.db').build();
//     final servicesDao = database.serviceDao;
//
//     await servicesDao.deleteAllServices();
//     List<Service> list = await servicesDao.getAllServices();
//     if (list.isEmpty) {
//       return true;
//     } else {
//       return false;
//     }
//   }
//
//   static Future<bool> removeParametersFromDateBase() async {
//     final database =
//         await $FloorAppDatabase.databaseBuilder('app_database.db').build();
//     final parameterDao = database.parameterDao;
//
//     await parameterDao.deleteAllParameters();
//     List<Parameter> list = await parameterDao.getAllParameters();
//     if (list.isEmpty) {
//       return true;
//     } else {
//       return false;
//     }
//   }
//
//   //////////////////////// favourite //////////////////////
//
//   static Future<Service?> isFav(String serviceID) async {
//     final database =
//         await $FloorAppDatabase.databaseBuilder('app_database.db').build();
//     final servicesDao = database.serviceDao;
//     Service? service = await servicesDao.isFavService(serviceID);
//     return service;
//   }
//
//   static Future<void> updateFavService(bool isFav, String serviceID) async {
//     final database =
//         await $FloorAppDatabase.databaseBuilder('app_database.db').build();
//     final servicesDao = database.serviceDao;
//     await servicesDao.updateServices(isFav, serviceID);
//   }
//
//   static Future<List<Service>> getFavServices() async {
//     final database =
//         await $FloorAppDatabase.databaseBuilder('app_database.db').build();
//     final servicesDao = database.serviceDao;
//     List<Service> list = await servicesDao.getAllServices();
//     List<Service> favList = [];
//     for (var element in list) {
//       element.isFavourite == true ? favList.add(element) : null;
//     }
//
//     return favList;
//   }
//
//   ///////////////////////// delete Service ////////////////////////
//
//   static Future<bool> removeServiceFromDateBase(servicesId, providerID) async {
//     bool returnedResult = false;
//     final database =
//         await $FloorAppDatabase.databaseBuilder('app_database.db').build();
//     final servicesDao = database.serviceDao;
//
//     await servicesDao.deleteOneService(servicesId).then((value) {
//       returnedResult = true;
//     }).catchError((onError) {
//       returnedResult = false;
//     });
//     return returnedResult;
//   }
//
//   static Future<bool> removeServiceParametersFromDateBase(serviceID) async {
//     bool returnedResult = false;
//     final database =
//         await $FloorAppDatabase.databaseBuilder('app_database.db').build();
//     final parameterDao = database.parameterDao;
//
//     await parameterDao.deleteParametersForOneService(serviceID).then((value) {
//       returnedResult = true;
//     }).catchError((onError) {
//       returnedResult = false;
//     });
//
//     return returnedResult;
//   }
//
//   /////////////// get All Services//////////////
//   static bool isNumeric(String s) {
//     if (s == null) {
//       return false;
//     }
//     return double.tryParse(s) != null;
//   }
//
//   static Future<List<Service>> getAllServices(id) async {
//     final database =
//         await $FloorAppDatabase.databaseBuilder('app_database.db').build();
//     final servicesDao = database.serviceDao;
//     List<Service> list = await servicesDao.getAllServices();
//     List<Service> searchedList = [];
//     if (isNumeric(id)) {
//       for (var element in list) {
//         element.FawryCode == id ? searchedList.add(element) : null;
//       }
//     } else {
//       for (var element in list) {
//         element.nameAr.contains(id) ? searchedList.add(element) : null;
//       }
//     }
//     return searchedList;
//   }
// }

import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:mogapayment/Datebase/Datebase/datebase.dart';
import 'package:mogapayment/Datebase/Entity/Category.dart';
import 'package:mogapayment/Datebase/Entity/Parameter.dart';
import 'package:mogapayment/Datebase/Entity/Provider.dart';
import 'package:mogapayment/Datebase/Entity/Service.dart';
import 'package:mogapayment/Model/Response/ServicesResponse/ServicesListResponse.dart';
import 'package:mogapayment/Ui/Utils/UtilsFunctions.dart';

/// ================= DB SINGLETON =================
class DBProvider {
  static AppDatabase? _database;

  static Future<AppDatabase> get database async {
    if (_database != null) return _database!;

    _database = await $FloorAppDatabase
        .databaseBuilder('app_database.db')
        .build();

    return _database!;
  }
}

class DataBaseRepositry2 {

  // ================= STORE DATA (FAST) =================

  static Future<void> storeData(Data data, BuildContext context) async {
    try {
      final db = await DBProvider.database;

      final categoryDao = db.categoryDao;
      final providerDao = db.providerDao;
      final serviceDao = db.serviceDao;
      final parameterDao = db.parameterDao;

      // ================= CATEGORIES =================
      final List<Category> categoriesList =
      data.item!.categories!.map((item) {
        return Category(
          item.id!,
          item.nameAr!,
          item.descriptionAr!,
          item.icon!,
          item.sort!,
        );
      }).toList();

      // ================= PROVIDERS =================
      final List<Provider> providersList =
      data.item!.providers!.map((item) {
        return Provider(
          item.id!,
          item.nameAr!,
          item.descriptionAr!,
          item.icon!,
          item.sort!,
          item.categoryId!,
        );
      }).toList();

      // ================= SERVICES =================
      final List<Service> servicesList = data.item!.services!.map((item) {
        return Service(
          item.id!,
          item.nameAr!,
          item.icon ?? "",
          item.sort ?? 0,
          item.providerId ?? 0,
          item.currentServiceProviderId ?? 0,
          item.serviceConfig?.descriptionAr ?? "",
          item.serviceConfig?.poweredByAr ?? "",
          item.serviceConfig?.priceValue ?? 0.0,
          item.serviceConfig?.priceMinValue ?? 0.0,
          item.serviceConfig?.priceMaxValue ?? 0.0,
          item.serviceConfig?.paymentType ?? 0,
          item.isFav ?? false,
          item.serviceConfig?.ExceptionCase ?? 0,
          item.serviceVersion ?? 0,
          item.fawryCode ?? "",
          item.fieldsAutoUpdateEnabled ?? false,
          item.isMainService ?? false,
          item.isAllowedService ?? false,
          item.isNFCService ?? false,
        );
      }).toList();

      // ================= PARAMETERS =================
      final List<Parameter> parametersList =
      data.item!.parameters!.map((item) {
        return Parameter(
          item.id!,
          item.nameAr!,
          item.minLength ?? 0,
          item.maxLength ?? 0,
          item.controleType ?? 0,
          item.serviceId ?? 0,
          item.key ?? "",
        );
      }).toList();

      // ================= BULK INSERT (FAST) =================

      await categoryDao.insertCategories(categoriesList);
      await providerDao.insertProviders(providersList);
      await serviceDao.insertServices(servicesList);
      await parameterDao.insertParameters(parametersList);

      UtilsFunctions.createToast("Done");

    } catch (e) {
      //print("STORE DATA ERROR: $e");
    }
  }

  // ================= CLEAR DATABASE (FAST RESET) =================

  static Future<bool> clearAllDatabase() async {
    try {
      final db = await DBProvider.database;

      await db.categoryDao.deleteAllCategories();
      await db.providerDao.deleteAllProviders();
      await db.serviceDao.deleteAllServices();
      await db.parameterDao.deleteAllParameters();

      return true;

    } catch (e) {
      //print("CLEAR DB ERROR: $e");
      return false;
    }
  }

  // ================= RETRIEVE =================
  static Future<List<Service>> getFavServices() async {
    final database =
        await $FloorAppDatabase.databaseBuilder('app_database.db').build();
    final servicesDao = database.serviceDao;
    List<Service> list = await servicesDao.getAllServices();
    List<Service> favList = [];
    for (var element in list) {
      element.isFavourite == true ? favList.add(element) : null;
    }

    return favList;
  }


  static Future<List<Service>> getAllServices() async {
    final database =
    await $FloorAppDatabase.databaseBuilder('app_database.db').build();
    final servicesDao = database.serviceDao;
    List<Service> list = await servicesDao.getAllServices();


    return list;
  }



  static Future<List<Category>> getCategories() async {
    final db = await DBProvider.database;
    return db.categoryDao.getCategories();
  }

  static Future<List<Provider>> getProviders(String categoryID) async {
    final db = await DBProvider.database;
    return db.providerDao.getProviders(categoryID);
  }


  static Future<void> updateFavService(bool isFav, String serviceID) async {
    final db = await DBProvider.database;
    await db.serviceDao.updateServices(isFav, serviceID);
  }

  //   static Future<void> updateFavService(bool isFav, String serviceID) async {
//     final database =
//         await $FloorAppDatabase.databaseBuilder('app_database.db').build();
//     final servicesDao = database.serviceDao;
//     await servicesDao.updateServices(isFav, serviceID);
//   }

  static Future<String> getProvider(String id) async {
    final db = await DBProvider.database;
    final provider = await db.providerDao.getProvider(id);
    return provider?.icon ?? "";
  }

  static Future<List<Service>> getServices(String providerID) async {
    final db = await DBProvider.database;
    return db.serviceDao.getServices(providerID);
  }

  static Future<List<Parameter>> getParameters(String serviceID) async {
    final db = await DBProvider.database;
    return db.parameterDao.getParameters(serviceID);
  }
}