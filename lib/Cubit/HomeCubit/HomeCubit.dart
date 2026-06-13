import 'dart:convert';
import 'dart:developer';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;
import 'package:mogapayment/Cubit/ServicesCubit/ServicesCubit.dart';
import 'package:mogapayment/Datebase/DatebaseRepositry.dart';
import 'package:mogapayment/Model/Response/HomeResponse/AccountInfoResponse.dart'
    as c2;
import 'package:mogapayment/Model/Response/HomeResponse/AppInfoResponse.dart'
    as c4;
import 'package:mogapayment/Model/Response/HomeResponse/BalanceResponse.dart'
    as c3;
import 'package:mogapayment/Model/Response/ServicesResponse/ServicesListResponse.dart'
    as serviceListResponse;
import 'package:mogapayment/Repositry/HomeRepositry.dart';
import 'package:mogapayment/Repositry/ServicesRepositry.dart';
import 'package:mogapayment/Ui/Screens/Authoriation/Login.dart';
import 'package:mogapayment/Ui/Screens/Home/Home.dart';
import 'package:mogapayment/Ui/Screens/Services/SearchByService.dart';
import 'package:mogapayment/Ui/Utils/Progress.dart';
import 'package:mogapayment/Ui/Utils/ServicesProgress.dart';
import 'package:mogapayment/Ui/Utils/UtilsFunctions.dart';
import 'package:mogapayment/Utils/Common.dart';
import 'package:mogapayment/Utils/Language/translation_strings.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../Datebase/DatebaseRepositry2.dart';
import '../../Datebase/Entity/Service.dart';
import '../../Model/Body/ServicesBody/SearchForServiceBody.dart';
import '../../Ui/Screens/Authoriation/DownloadPhotos.dart';
import '../../Ui/Screens/Home/MainHome.dart';
import 'package:mogapayment/Datebase/Entity/Category.dart' as db;

part 'HomeState.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(InitialHomeState());

  static HomeCubit get(context) => BlocProvider.of(context);
  List<Service> searchedList = [];

//////get all services /////////
  getAllServices(BuildContext context, id) async {
    try {
      emit(FavouritesLoadState());
      searchedList = [];
      searchedList = await DataBaseRepositry.getAllServices(id);
      emit(FavouritesSuccessState(searchedList));
    } catch (ex) {
      emit(FavouritesErrorState(ex.toString()));
    }
  }

  //////////////// Categories ////////////////////

  getLocalCategories(BuildContext context) async {
    try {
      var response = await DataBaseRepositry2.getCategories();
      emit(CategoriesSuccessState(response));
    } catch (ex) {
      emit(CategoriesErrorState(ex.toString()));
    }
  }

  getFavServices(BuildContext context) async {
    try {
      emit(FavouritesLoadState());

      var response = await DataBaseRepositry2.getFavServices();
      emit(FavouritesSuccessState(response));
    } catch (ex) {
      emit(FavouritesErrorState(ex.toString()));
    }
  }

  //////////////// Update Fav ////////////////////

  updateFavStatus(BuildContext context, String serviceID, bool isFav) async {
    try {
      http.Response response = await updateFavApi(serviceID, isFav);
      int statusCode = response.statusCode;
      Progress.dismiss();
      if (statusCode == 200) {
        c2.AccountInfoResponse res =
            c2.AccountInfoResponse.fromJson(json.decode(response.body));
        if (res.code == 200) {
          BlocProvider.of<ServicesCubit>(context)
              .updateFavServices(context, isFav, serviceID);
          // UtilsFunctions.createToast(res.message!);
        } else {
          UtilsFunctions.createToast(res.message!);
        }
      } else if (statusCode == 401) {
        Common.logout();
        Navigator.pushAndRemoveUntil<dynamic>(
          context,
          MaterialPageRoute<dynamic>(
            builder: (BuildContext context) => Login(),
          ),
          (route) => false,
        );
      } else {
        UtilsFunctions.createToast(
            Translations.of(context)!.errorPleaseTryAgain);
      }
    } catch (ex) {
      Progress.dismiss();
      UtilsFunctions.createToast(ex.toString());
    }
  }

  //////////////// update services ////////////////////

  getServices(BuildContext context) async {
    try {
      var response = await getServicesListApi();
      if (response.code == 200) {
        updateApp(context, response.data!);
      } else if (response.code == 401) {
        // ServicesProgress.dismiss();
        UtilsFunctions.createToast(Translations.of(context)!.userNotFound);
      } else {
        // ServicesProgress.dismiss();
        Common.logout();
        Navigator.pushAndRemoveUntil<dynamic>(
          context,
          MaterialPageRoute<dynamic>(
            builder: (BuildContext context) => Login(),
          ),
          (route) => false,
        );
      }
    } catch (e) {
      // Progress.dismiss();
      UtilsFunctions.createToast(Translations.of(context)!.errorPleaseTryAgain);
    }
  }

  downloadServiceFromApi({
    required BuildContext context,
    required String searchKey,
    required Function onSuccess,
    required Function(String? msg) onError,
  }) async {
    try {
      ServicesProgress.show(context);

      SearchForServiceBody body = SearchForServiceBody(
        searchText: searchKey,
      );

      await getServiceBySearchText(context, body);

      ServicesProgress.dismiss();

      onSuccess();
    } catch (e) {
      ServicesProgress.dismiss();
      onError(e.toString());
    }
  }

  getServiceBySearchText(
      BuildContext context, SearchForServiceBody serviceBody) async {
    try {
      var response = await getServiceBySearchTextApi(serviceBody);
      print("ServiceBySearchText.code: ${response.code}");

      if (response.code == 200 && response.data != null) {
        final data = response.data!;

        // print('ServiceBySearchCategories: ${response.data!.item!.categories!.first.nameAr}');
        // print('ServiceBySearchProviders: ${response.data!.item!.providers!.first.nameAr}');
        // print('ServiceBySearchServices: ${response.data!.item!.services!.first.nameAr}');
        // print('ServiceBySearchParameters: ${response.data!.item!.parameters!.first.nameAr}');
        saveSearchedService(context, data);
      } else if (response.code == 404) {
        ServicesProgress.dismiss();
        UtilsFunctions.createToast("الخدمة غير متاحة حاليًا");
      } else if (response.code == 401) {
        ServicesProgress.dismiss();
        UtilsFunctions.createToast(Translations.of(context)!.userNotFound);
      } else if (response.code == 500) {
        ServicesProgress.dismiss();
        UtilsFunctions.createToast(
            Translations.of(context)!.errorPleaseTryAgain);
      } else {
        Common.logout();
        Navigator.pushAndRemoveUntil<dynamic>(
          context,
          MaterialPageRoute<dynamic>(
            builder: (BuildContext context) => Login(),
          ),
          (route) => false,
        );
      }
    } catch (e) {
      print("ServiceBySearchTextEX: ${e.toString()}");
      ServicesProgress.dismiss();
      UtilsFunctions.createToast(e.toString());
    }
  }

  getServiceDetails(BuildContext context, String serviceID) async {
    ServicesProgress.show(context);
    try {
      var response = await getServiceDetailsListApi(serviceID);
      print("response.code: ${response.code}");
      if (response.code == 200) {
        updateOneServiceInApp(context, response.data!, serviceID);
      } else if (response.code == 401) {
        ServicesProgress.dismiss();
        UtilsFunctions.createToast(Translations.of(context)!.userNotFound);
      } else if (response.code == 500) {
        ServicesProgress.dismiss();
        UtilsFunctions.createToast(
            Translations.of(context)!.errorPleaseTryAgain);
      } else {
        ServicesProgress.dismiss();
        Common.logout();
        Navigator.pushAndRemoveUntil<dynamic>(
          context,
          MaterialPageRoute<dynamic>(
            builder: (BuildContext context) => Login(),
          ),
          (route) => false,
        );
      }
    } catch (e) {
      print("PartialServicesEx: ${e.toString()}");
      UtilsFunctions.createToast(e.toString());

      ServicesProgress.dismiss();
      UtilsFunctions.createToast(e.toString());
    }
  }

  getPartialServices(
      BuildContext context, String serviceID, bool isBulk) async {
    try {
      var response = await getPartialServicesListApi(serviceID, isBulk);
      print("response.code: ${response.code}");
      print(
          "response.data.removedCategories!: ${response.data!.removedCategories}");
      print(
          "response.data.removedProviders!: ${response.data!.removedProviders}");

      if (response.code == 200) {
        final data = response.data!;

        // compare removedServices
        if (data.removedServices != null) {
          final oldServices = await Common.getCachedRemovedServices();
          final newServices = [...data.removedServices!]..sort();

          if (!listEquals(oldServices, newServices)) {
            await removeServicesIfExistInApp(context, data);
            await Common.cacheRemovedServices(newServices); // update cache
          } else {
            print("removedServices unchanged → skipping DB operation");
          }
        }

        // compare removedProviders
        if (data.removedProviders != null) {
          final oldProviders = await Common.getCachedRemovedProviders();
          final newProviders = [...data.removedProviders!]..sort();

          if (!listEquals(oldProviders, newProviders)) {
            await removeProvidersIfExistInApp(context, data);
            await Common.cacheRemovedProviders(newProviders); // update cache
          } else {
            print("removedProviders unchanged → skipping DB operation");
          }
        }

        // compare removedCategories
        if (data.removedCategories != null) {
          final oldCategories = await Common.getCachedRemovedCategories();
          final newCategories = [...data.removedCategories!]..sort();

          if (!listEquals(oldCategories, newCategories)) {
            await removeCategoriesIfExistInApp(context, data);
            await Common.cacheRemovedCategories(newCategories); // update cache
          } else {
            print("removedCategories unchanged → skipping DB operation");
          }
        }

        // handle services update
        if (isBulk) {
          updateServices(context, data);
        } else {
          updateOneServiceInApp(context, data, serviceID);
        }
      } else if (response.code == 401) {
        ServicesProgress.dismiss();
        UtilsFunctions.createToast(Translations.of(context)!.userNotFound);
      } else if (response.code == 500) {
        ServicesProgress.dismiss();
        UtilsFunctions.createToast(
            Translations.of(context)!.errorPleaseTryAgain);
      } else {
        ServicesProgress.dismiss();
        Common.logout();
        Navigator.pushAndRemoveUntil<dynamic>(
          context,
          MaterialPageRoute<dynamic>(
            builder: (BuildContext context) => Login(),
          ),
          (route) => false,
        );
      }
    } catch (e) {
      print("PartialServicesEx: ${e.toString()}");
      ServicesProgress.dismiss();
      UtilsFunctions.createToast(e.toString());
    }
  }

  getUnsavedItems(BuildContext context, String itemId, int type) async {
    ServicesProgress.show(context);
    Common.speak("services_update_wait");
    try {
      var response = await getUnsavedItemsApi(itemId, type);
      if (response.code == 200) {
        updateUnsavedData(context, response.data!);
      } else if (response.code == 401) {
        ServicesProgress.dismiss();
        UtilsFunctions.createToast(Translations.of(context)!.userNotFound);
      } else if (response.code == 500) {
        ServicesProgress.dismiss();
        UtilsFunctions.createToast(
            Translations.of(context)!.errorPleaseTryAgain);
      } else {
        ServicesProgress.dismiss();
        Common.logout();
        Navigator.pushAndRemoveUntil<dynamic>(
          context,
          MaterialPageRoute<dynamic>(
            builder: (BuildContext context) => Login(),
          ),
          (route) => false,
        );
      }
    } catch (e) {
      print("UnsavedItemsEx: ${e.toString()}");
      UtilsFunctions.createToast(e.toString());

      ServicesProgress.dismiss();
      UtilsFunctions.createToast(e.toString());
    }
  }

  updateApp(BuildContext context, serviceListResponse.Data data) async {
    bool isDeleted = await removeAllData(context);
    if (isDeleted) {
      // print("Data Parameter: ${data.item.parameters.toString()}")
      updateServices(context, data);
    } else {
      errorMessage(context);
    }
  }

  updateOneServiceInApp(BuildContext context, serviceListResponse.Data data,
      String serviceId) async {
    bool isDeleted = await removeOneServiceData(context, serviceId);
    if (isDeleted) {
      updateOneService(context, data);
    } else {
      errorMessage(context);
    }
  }

  removeServicesIfExistInApp(
      BuildContext context, serviceListResponse.Data data) async {
    var servicesId = data.removedServices!;
    if (servicesId.isNotEmpty) {
      servicesId.forEach((element) async {
        bool deleteParameters =
            await DataBaseRepositry.removeParametersForOneServiceFromDateBase(
                element.toString());
        if (deleteParameters) {
          bool isDeleted =
              await removeOneServiceData(context, element.toString());
          if (!isDeleted) {
            print("couldn't delete service with id: $element");
          }
        } else {
          print("No Parameters To Delete");
        }
      });
    } else {
      print("No Services To Delete");
    }
  }

  removeCategoriesIfExistInApp(
      BuildContext context, serviceListResponse.Data data) async {
    var categoriesId = data.removedCategories!;

    if (categoriesId.isNotEmpty) {
      categoriesId.forEach((element) async {
        bool isDeleted =
            await DataBaseRepositry.removeCategoriesIfExistFromDateBase(
                element.toString());
        if (!isDeleted) {
          print("couldn't delete Category with id: $element");
        }
      });
    } else {
      print("No Categories To Delete");
    }
  }

  removeProvidersIfExistInApp(
      BuildContext context, serviceListResponse.Data data) async {
    var providerId = data.removedProviders!;
    if (providerId.isNotEmpty) {
      providerId.forEach((element) async {
        bool isDeleted =
            await DataBaseRepositry.removeProvidersIfExistFromDateBase(
                element.toString());
        if (!isDeleted) {
          print("couldn't delete provider with id: $element");
        }
      });
    } else {
      print("No providers To Delete");
    }
  }

  Future<bool> removeAllData(BuildContext context) async {
    try {
      // bool deleteParameters =
      //     await DataBaseRepositry2.removeParametersFromDateBase();
      // if (deleteParameters) {
      //   bool deleteProviders =
      //       await DataBaseRepositry2.removeProvidersFromDateBase();
      //   if (deleteProviders) {
      //     bool deleteServices =
      //         await DataBaseRepositry2.removeServicesFromDateBase();
      //     if (deleteServices) {
      //       bool deleteCategories =
      //           await DataBaseRepositry2.removeCategoriesFromDateBase();
      //       if (deleteCategories) {
      //         return true;
      //       } else {
      //         errorMessage(context);
      //         return false;
      //       }
      //     } else {
      //       errorMessage(context);
      //       return false;
      //     }
      //   } else {
      //     errorMessage(context);
      //     return false;
      //   }
      // } else {
      //   errorMessage(context);
      //   return false;
      // }

      return await DataBaseRepositry2.clearAllDatabase();
    } catch (e) {
      errorMessage(context);
      return false;
    }
  }

  Future<bool> removeOneServiceData(
      BuildContext context, String serviceId) async {
    try {
      bool deleteParameters = false;
      try {
        deleteParameters =
            await DataBaseRepositry.removeParametersForOneServiceFromDateBase(
                serviceId);
      } catch (e) {
        print("deleteParameters: ${e.toString()}");
      }
      print("deleteParameters1: $deleteParameters");
      if (deleteParameters) {
        bool deleteService =
            await DataBaseRepositry.removeOneServiceFromDateBase(serviceId);
        print("deleteService: $deleteService");
        if (deleteService) {
          return true;
        } else {
          errorMessage(context);
          return false;
        }
      } else {
        errorMessage(context);
        return false;
      }
    } catch (e) {
      print("deleteParameters2: ${e.toString()}");
      errorMessage(context);
      return false;
    }
  }

  updateServices(
      BuildContext context, serviceListResponse.Data servicesData) async {
    try {
      await DataBaseRepositry2.storeData(servicesData, context);
      SharedPreferences prefs = await SharedPreferences.getInstance();
      prefs.setString(Common.Version, servicesData.version?.api ?? "");
      prefs.setBool(Common.isNewServices, false);
      if (servicesData.lastServiceID != null) {
        prefs.setInt(Common.LastServiceID, servicesData.lastServiceID!);
      }
      if (servicesData.serviceListVersion != null) {
        prefs.setInt(
            Common.ServiceListVersion, servicesData.serviceListVersion!);
      }

      // ServicesProgress.dismiss();
      Common.speak("update_done");
      Navigator.pushAndRemoveUntil<dynamic>(
        context,
        MaterialPageRoute<dynamic>(
          builder: (BuildContext context) => MainHome(),
        ),
        (route) => false,
      );
      // Navigator.pushAndRemoveUntil<dynamic>(
      //   context,
      //   MaterialPageRoute<dynamic>(
      //     builder: (BuildContext context) => DownloadPhotos(),
      //   ),
      //       (route) => false, //if you want to disable back feature set to false
      // );
    } catch (e) {
      errorMessage(context);
    }
  }

  // updateServices(
  //     BuildContext context,
  //     serviceListResponse.Data servicesData,
  //     ) async {
  //   try {
  //
  //
  //     final item = servicesData.item;
  //
  //     // check if item موجود و فيه بيانات
  //     final hasData = item != null &&
  //         ((item.categories?.isNotEmpty ?? false) ||
  //             (item.providers?.isNotEmpty ?? false) ||
  //             (item.services?.isNotEmpty ?? false) ||
  //             (item.parameters?.isNotEmpty ?? false));
  //
  //     SharedPreferences prefs = await SharedPreferences.getInstance();
  //     prefs.setString(Common.Version, servicesData.version?.api ?? "");
  //     prefs.setBool(Common.isNewServices, false);
  //     if(servicesData.lastServiceID !=null){
  //       prefs.setInt(Common.LastServiceID, servicesData.lastServiceID!);
  //     }
  //     if (servicesData.serviceListVersion != null) {
  //       prefs.setInt(Common.ServiceListVersion, servicesData.serviceListVersion! );
  //     }
  //
  //
  //
  //     if (hasData) {
  //       await DataBaseRepositry.storePartialData(servicesData, context);
  //
  //       ServicesProgress.dismiss();
  //       Common.speak("update_done");
  //       UtilsFunctions.createToast(Translations.of(context)!.updateSuccess);
  //
  //       Navigator.pushAndRemoveUntil<dynamic>(
  //         context,
  //         MaterialPageRoute<dynamic>(
  //           builder: (BuildContext context) => MainHome(),
  //         ),
  //             (route) => false,
  //       );
  //     } else {
  //       ServicesProgress.dismiss();
  //       UtilsFunctions.createToast("لا توجد بيانات للتحديث");
  //     }
  //   } catch (e) {
  //     ServicesProgress.dismiss();
  //     errorMessage(context);
  //   }
  // }

  saveSearchedService(
      BuildContext context, serviceListResponse.Data data) async {
    try {
      final item = data.item;
      final hasData = item != null &&
          ((item.categories?.isNotEmpty ?? false) ||
              (item.providers?.isNotEmpty ?? false) ||
              (item.services?.isNotEmpty ?? false) ||
              (item.parameters?.isNotEmpty ?? false));

      if (hasData) {
        await DataBaseRepositry.storePartialData(data, context);

        ServicesProgress.dismiss();
        Common.speak("update_done");
        UtilsFunctions.createToast(Translations.of(context)!.updateSuccess);

        Navigator.pushAndRemoveUntil<dynamic>(
          context,
          MaterialPageRoute<dynamic>(
            builder: (BuildContext context) => MainHome(),
          ),
          (route) => false,
        );
      } else {
        ServicesProgress.dismiss();
        UtilsFunctions.createToast("لا توجد بيانات للتحديث");
      }
      // }
    } catch (e) {
      ServicesProgress.dismiss();
      print("updateOneService: ${e.toString()}");
      errorMessage(context);
    }
  }

  updateUnsavedData(
      BuildContext context, serviceListResponse.Data servicesData) async {
    try {
      await DataBaseRepositry.storeUnsavedData(servicesData, context);
      SharedPreferences prefs = await SharedPreferences.getInstance();
      prefs.setString(Common.Version, servicesData.version!.api!);
      ServicesProgress.dismiss();
      Common.speak("update_done");
      UtilsFunctions.createToast(Translations.of(context)!.updateSuccess);

      Navigator.pushAndRemoveUntil<dynamic>(
        context,
        MaterialPageRoute<dynamic>(
          builder: (BuildContext context) => MainHome(),
        ),
        (route) => false,
      );
    } catch (e) {
      ServicesProgress.dismiss();
      errorMessage(context);
    }
  }

  updateOneService(BuildContext context, serviceListResponse.Data data) async {
    try {
      await DataBaseRepositry.storePartialServiceData(data, context);
      SharedPreferences prefs = await SharedPreferences.getInstance();
      prefs.setString(Common.Version, data.version!.api!);
      ServicesProgress.dismiss();
      Future.delayed(Duration(milliseconds: 1500), () {
        Common.speak("service_has_been_updated");
      });

      UtilsFunctions.createToast(Translations.of(context)!.updateSuccess);
      Future.delayed(Duration(milliseconds: 1000), () {
        Navigator.push<dynamic>(
          context,
          MaterialPageRoute<dynamic>(
            builder: (BuildContext context) => Home(),
          ),
        );
      });
      // }
    } catch (e) {
      ServicesProgress.dismiss();
      print("updateOneService: ${e.toString()}");
      errorMessage(context);
    }
  }

  errorMessage(BuildContext context) {
    ServicesProgress.dismiss();
    UtilsFunctions.createToast(Translations.of(context)!.errUpdate);
  }

  //////////////// Account info ////////////////////

  getAccountInfo(BuildContext context) async {
    try {
      emit(AccountInfoLoadState());
      var response = await getAccountInfoApi();
      final statusCode = response.statusCode;
      if (statusCode == 200) {
        final localMap = Map<String, dynamic>.from(response.data);
        final accountInfoResponse = c2.AccountInfoResponse.fromJson(localMap);

        // c2.AccountInfoResponse accountInfoResponse =
        //     c2.AccountInfoResponse.fromJson(json.decode(response.body));
        emit(AccountInfoSuccessState(accountInfoResponse));
      } else if (statusCode == 401) {
        Common.logout();
        Navigator.pushAndRemoveUntil<dynamic>(
          context,
          MaterialPageRoute<dynamic>(
            builder: (BuildContext context) => Login(),
          ),
          (route) => false,
        );
      } else {
        emit(AccountInfoErrorState(
            Translations.of(context)!.errorPleaseTryAgain));
      }
    } catch (ex) {
      emit(AccountInfoErrorState(ex.toString()));
    }
  }

  /////////////// Balance //////////////////////

  getBalance(BuildContext context, bool isUpdate) async {
    try {
      emit(BalanceLoadingState());
      final response = await getBalanceApi();
      final statusCode = response.statusCode;
      if (statusCode == 200) {
        final localMap = Map<String, dynamic>.from(response.data);
        log(localMap.toString());
        final balanceResponse = c3.BalanceResponse.fromJson(localMap);

        // Common.IsGomlaCashMerchant =
        //     balanceResponse.data!.IsGomlaCashMerchant ?? false;
        // c3.BalanceResponse balanceResponse =
        //     c3.BalanceResponse.fromJson(json.decode(response.body));
        if (!isUpdate) {
          SharedPreferences prefs = await SharedPreferences.getInstance();
          double total = balanceResponse.data!.serviceCredit! +
              balanceResponse.data!.cashCredit! +
              balanceResponse.data!.AirTimeCredit!;
          prefs.setDouble(Common.CurrentServiceBalance,
              balanceResponse.data!.serviceCredit!);
          if (total < 500) {
            if (prefs.getDouble(Common.CurrentBalance) != total) {
              Future.delayed(Duration(milliseconds: 1500), () {
                Common.speak("low_balance");
                prefs.setDouble(Common.CurrentBalance, total);
              });
            }
          }
        }

        emit(BalanceSuccessState(balanceResponse));
      } else if (statusCode == 401) {
        Common.logout();
        Navigator.pushAndRemoveUntil<dynamic>(
          context,
          MaterialPageRoute<dynamic>(
            builder: (BuildContext context) => Login(),
          ),
          (route) => false,
        );
      } else {
        emit(BalanceErrorState(Translations.of(context)!.errorPleaseTryAgain));
      }
    } catch (ex) {
      emit(BalanceErrorState(ex.toString()));
    }
  }

  //////////////////// app info //////////////

  getAppInfo(BuildContext context) async {
    try {
      emit(AppInfoLoadingState());
      var response = await getAppInfoApi();
      emit(AppInfoSuccessState(response));
    } catch (ex) {
      emit(AppInfoErrorState(ex.toString()));
    }
  }
}
