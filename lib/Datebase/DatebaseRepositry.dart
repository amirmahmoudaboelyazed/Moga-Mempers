import 'package:flutter/material.dart';
import 'package:mogapayment/Datebase/Datebase/datebase.dart';
import 'package:mogapayment/Datebase/Entity/Category.dart';
import 'package:mogapayment/Datebase/Entity/Parameter.dart';
import 'package:mogapayment/Datebase/Entity/Provider.dart';
import 'package:mogapayment/Datebase/Entity/Service.dart';
import 'package:mogapayment/Model/Response/ServicesResponse/ServicesListResponse.dart';
import 'package:mogapayment/Ui/Utils/UtilsFunctions.dart';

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

  static storePartialData(Data data, BuildContext context) async {
    try {
      await storeServices(data.item!.services!);
      await storeParameters(data.item!.parameters!);
    } catch (e) {
      print("EXPartialData : $e");
    }
  }

  ///////////////// insert //////////////////////////

  static storeCategories(List<Categories> categories) async {
    final database =
        await $FloorAppDatabase.databaseBuilder('app_database.db').build();

    final categoriesDao = database.categoryDao;
    List<Category> list = [];
    for (int i = 0; i < categories.length; i++) {
      Categories item = categories.elementAt(i);
      Category category = Category(
          item.id!, item.nameAr!, item.descriptionAr!, item.icon!, item.sort!);
      list.add(category);
      await categoriesDao.insertCategory(category);
    }
  }

  static storeProviders(List<Providers> providers) async {
    final database =
        await $FloorAppDatabase.databaseBuilder('app_database.db').build();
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
    final database =
        await $FloorAppDatabase.databaseBuilder('app_database.db').build();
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
        );
        // print("serviceVersion: ${item.serviceVersion}");
        try {
          list.add(service);
        } catch (ex) {
          print("storeServicesEx: ${ex.toString()}");
          continue;
        }
        try {
          await servicesDao.insertService(service);
        } catch (ex) {
          print("storeServicesEx1: ${ex.toString()}");
          continue;
        }
      } catch (e) {
        // print("storeServices: ${e.toString()}");
      }
    }
  }

  static storeParameters(List<Parameters> parameters) async {
    final database =
        await $FloorAppDatabase.databaseBuilder('app_database.db').build();
    final parametersDao = database.parameterDao;
    List<Parameter> list = [];
    for (int i = 0; i < parameters.length; i++) {
      try {
        Parameters item = parameters.elementAt(i);
        // Object? paramId=item.id! == Null ? 0 : item.id!;
        // Object? paramNameAr= item.nameAr == Null ? "" : item.nameAr;
        // int paramMinLength=item.minLength! == Null ? 0 : item.minLength!;
        // int paramMaxLength=item.maxLength! == Null ? 0 : item.maxLength!;
        // int paramControleType=item.controleType! == Null ? 0 : item.controleType!;
        // int paramServiceId=item.serviceId! == Null ? 0 : item.serviceId!;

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

  /////////////// get All Services//////////////
  static bool isNumeric(String s) {
    if (s == null) {
      return false;
    }
    return double.tryParse(s) != null;
  }

  static Future<List<Service>> getAllServices(id) async {
    final database =
        await $FloorAppDatabase.databaseBuilder('app_database.db').build();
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
          element.id == int.parse(id) ? searchedList.add(element) : null;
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
    final database =
        await $FloorAppDatabase.databaseBuilder('app_database.db').build();
    final categoriesDao = database.categoryDao;
    List<Category> list = await categoriesDao.getCategories();
    return list;
  }

  static Future<List<Provider>> getProviders(String categoryID) async {
    final database =
        await $FloorAppDatabase.databaseBuilder('app_database.db').build();
    final providersDao = database.providerDao;
    List<Provider> list = await providersDao.getProviders(categoryID);
    return list;
  }

  static Future<List<Service>> getServices(String providerID) async {
    final database =
        await $FloorAppDatabase.databaseBuilder('app_database.db').build();
    final servicesDao = database.serviceDao;
    List<Service> list = await servicesDao.getServices(providerID);
    return list;
  }

  static Future<List<Parameter>> getParameters(String serviceID) async {
    final database =
        await $FloorAppDatabase.databaseBuilder('app_database.db').build();
    final parametersDao = database.parameterDao;
    List<Parameter> list = await parametersDao.getParameters(serviceID);
    return list;
  }

  ///////////////////////// delete ////////////////////////

  static Future<bool> removeCategoriesFromDateBase() async {
    final database =
        await $FloorAppDatabase.databaseBuilder('app_database.db').build();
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
    final database =
        await $FloorAppDatabase.databaseBuilder('app_database.db').build();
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
    final database =
        await $FloorAppDatabase.databaseBuilder('app_database.db').build();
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
    final database = await $FloorAppDatabase.databaseBuilder('app_database.db').build();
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

  static Future<bool> removeParametersFromDateBase() async {
    final database =
        await $FloorAppDatabase.databaseBuilder('app_database.db').build();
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
    final database =
        await $FloorAppDatabase.databaseBuilder('app_database.db').build();
    final servicesDao = database.serviceDao;
    Service? service = await servicesDao.isFavService(serviceID);
    return service;
  }

  static Future<void> updateFavService(bool isFav, String serviceID) async {
    final database =
        await $FloorAppDatabase.databaseBuilder('app_database.db').build();
    final servicesDao = database.serviceDao;
    await servicesDao.updateServices(isFav, serviceID);
  }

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
}
