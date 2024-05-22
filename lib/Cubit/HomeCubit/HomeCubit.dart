import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mogapayment/Cubit/ServicesCubit/ServicesCubit.dart';
import 'package:mogapayment/Datebase/DatebaseRepositry.dart';
import 'package:mogapayment/Datebase/Entity/Category.dart';
import 'package:mogapayment/Model/Response/HomeResponse/AccountInfoResponse.dart'
    as c2;
import 'package:mogapayment/Model/Response/HomeResponse/BalanceResponse.dart' as c3;
import 'package:mogapayment/Model/Response/HomeResponse/AppInfoResponse.dart' as c4;
import 'package:mogapayment/Model/Response/ServicesResponse/ServicesListResponse.dart';
import 'package:mogapayment/Repositry/ServicesRepositry.dart';
import 'package:mogapayment/Repositry/HomeRepositry.dart';
import 'package:mogapayment/Ui/Screens/Authoriation/Login.dart';
import 'package:mogapayment/Ui/Utils/Progress.dart';
import 'package:mogapayment/Ui/Screens/Home/Home.dart';
import 'package:mogapayment/Ui/Utils/ServicesProgress.dart';
import 'package:mogapayment/Ui/Utils/UtilsFunctions.dart';
import 'package:mogapayment/Utils/Common.dart';
import 'package:mogapayment/Utils/Language/translation_strings.dart';
import 'package:mogapayment/Datebase/DatebaseRepositry.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../Datebase/Entity/Service.dart';
import '../../Ui/Screens/Home/MainHome.dart';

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
      var response = await DataBaseRepositry.getCategories();
      emit(CategoriesSuccessState(response));
    } catch (ex) {
      emit(CategoriesErrorState(ex.toString()));
    }
  }

  getFavServices(BuildContext context) async {
    try {
      emit(FavouritesLoadState());

      var response = await DataBaseRepositry.getFavServices();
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
          UtilsFunctions.createToast(res.message!);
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
        ServicesProgress.dismiss();
        UtilsFunctions.createToast(Translations.of(context)!.userNotFound);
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
      Progress.dismiss();
      UtilsFunctions.createToast(Translations.of(context)!.errorPleaseTryAgain);
    }
  }
  getPartialServices(BuildContext context, String serviceID) async {
    try {
      var response = await getPartialServicesListApi(serviceID);
      if (response.code == 200) {
        updateServiceApp(context,response.data!,serviceID);
      } else if (response.code == 401) {
        ServicesProgress.dismiss();
        UtilsFunctions.createToast(Translations.of(context)!.userNotFound);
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

      Progress.dismiss();
      UtilsFunctions.createToast(Translations.of(context)!.errorPleaseTryAgain);
    }
  }

  updateApp(BuildContext context, Data data) async {
    bool isDeleted = await removeAllData(context);
    if (isDeleted) {
      // print("Data Parameter: ${data.item.parameters.toString()}")
      updateServices(context, data);
    } else {
      errorMessage(context);
    }
  }
  updateServiceApp(BuildContext context, Data data, String serviceId) async {
    bool isDeleted = await removeOneServiceData(context,serviceId);
    if (isDeleted) {
      updateOneService(context,data);
    } else {
      errorMessage(context);
    }
  }
  Future<bool> removeAllData(BuildContext context) async {
    try {
      bool deleteParameters =
          await DataBaseRepositry.removeParametersFromDateBase();
      if (deleteParameters) {
        bool deleteProviders =
            await DataBaseRepositry.removeProvidersFromDateBase();
        if (deleteProviders) {
          bool deleteServices =
              await DataBaseRepositry.removeServicesFromDateBase();
          if (deleteServices) {
            bool deleteCategories =
                await DataBaseRepositry.removeCategoriesFromDateBase();
            if (deleteCategories) {
              return true;
            } else {
              errorMessage(context);
              return false;
            }
          } else {
            errorMessage(context);
            return false;
          }
        } else {
          errorMessage(context);
          return false;
        }
      } else {
        errorMessage(context);
        return false;
      }
    } catch (e) {
      errorMessage(context);
      return false;
    }
  }

  Future<bool> removeOneServiceData(BuildContext context,String serviceId) async {
    try {
      bool deleteParameters=false;
      try{
        deleteParameters = await DataBaseRepositry.removeParametersForOneServiceFromDateBase(serviceId);
      }catch(e){
        print("deleteParameters: ${e.toString()}");
      }
      print("deleteParameters1: $deleteParameters");
      if (deleteParameters) {
        bool deleteService = await DataBaseRepositry.removeOneServiceFromDateBase(serviceId);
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

  updateServices(BuildContext context, Data servicesData) async {
    try {
      await DataBaseRepositry.storeData(servicesData, context);
      SharedPreferences prefs = await SharedPreferences.getInstance();
      prefs.setString(Common.Version, servicesData.version!.api!);
      ServicesProgress.dismiss();
      Common.speak("update_done");
      UtilsFunctions.createToast(Translations.of(context)!.updateSuccess);
      Navigator.pushAndRemoveUntil<dynamic>(
        context,
        MaterialPageRoute<dynamic>(
          builder: (BuildContext context) => MainHome(false,""),
        ),
        (route) => false,
      );
    } catch (e) {
      ServicesProgress.dismiss();
      errorMessage(context);
    }
  }
  updateOneService(BuildContext context,Data data) async {
    try {
      // print("updateOneServiceData: ${data.toString()}");
      await DataBaseRepositry.storePartialData(data, context);
      SharedPreferences prefs = await SharedPreferences.getInstance();
      prefs.setString(Common.Version, data.version!.api!);
      ServicesProgress.dismiss();
      Future.delayed(Duration(milliseconds: 2400), () {
        Common.speak("service_has_been_updated");
      });

      UtilsFunctions.createToast(Translations.of(context)!.updateSuccess);
      /*Navigator.pushAndRemoveUntil<dynamic>(
        context,
        MaterialPageRoute<dynamic>(
          builder: (BuildContext context) => MainHome(false,""),
        ),
            (route) => false,
      );*/
      Future.delayed(Duration(milliseconds: 1000), () {
        Navigator.push<dynamic>(
          context,
          MaterialPageRoute<dynamic>(
            builder: (BuildContext context) => Home(),
          ),

        );
      });
      /*Navigator.push<dynamic>(
        context,
        MaterialPageRoute<dynamic>(
          builder: (BuildContext context) => Home(),
        ),

      );*/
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
      http.Response response = await getAccountInfoApi();
      int statusCode = response.statusCode;
      if (statusCode == 200) {
        c2.AccountInfoResponse accountInfoResponse =
            c2.AccountInfoResponse.fromJson(json.decode(response.body));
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

  getBalance(BuildContext context,bool isUpdate) async {
    try {
      emit(BalanceLoadingState());
      http.Response response = await getBalanceApi();
      int statusCode = response.statusCode;
      if (statusCode == 200) {
        c3.BalanceResponse balanceResponse =
            c3.BalanceResponse.fromJson(json.decode(response.body));
        if(balanceResponse.data!.serviceCredit! < 500){
          if(!isUpdate){
            Future.delayed(Duration(milliseconds: 1500), () {

              Common.speak("low_balance") ;
            });

        }else {
            Future.delayed(Duration(milliseconds: 5500), () {

              Common.speak("low_balance") ;
            });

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
