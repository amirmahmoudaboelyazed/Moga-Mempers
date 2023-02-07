import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skycash/Model/Body/AuthorizationBody/LoginBody.dart';
import 'package:skycash/Model/Response/AuthorizationResponse/AddressResponse.dart';
import 'package:skycash/Model/Response/AuthorizationResponse/GeneralResponse.dart';
import 'package:skycash/Model/Response/AuthorizationResponse/LoginResponse.dart'
    as c1;
import 'package:skycash/Model/Response/ServicesResponse/ServicesListResponse.dart'
    as c2;
import 'package:skycash/Model/Response/AuthorizationResponse/AddressResponse.dart'
    as c3;
import 'package:skycash/Repositry/AuthorizationRepositry.dart';
import 'package:skycash/Repositry/ServicesRepositry.dart';
import 'package:skycash/Ui/Screens/Authoriation/Login.dart';
import 'package:skycash/Datebase/DatebaseRepositry.dart';

import 'dart:convert';
import 'package:http/http.dart' as http;

import 'package:skycash/Ui/Screens/Home/Home.dart';
import 'package:skycash/Ui/Utils/Progress.dart';
import 'package:skycash/Ui/Utils/UtilsFunctions.dart';
import 'package:skycash/Utils/Common.dart';
import 'package:skycash/Utils/Language/translation_strings.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../Model/Body/AuthorizationBody/CreateNewAccountBody.dart';
import '../../Model/Response/AuthorizationResponse/AttachmentsResponse.dart';
import '../../Model/Response/AuthorizationResponse/CreateNewAccountResponse.dart';

part 'AuthState.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(InitialAuthState());

  static AuthCubit get(context) => BlocProvider.of(context);

  login(LoginBody loginBody, BuildContext context) async {
    try {
      var response = await loginApi(loginBody);
      if (response.code == 200) {
        checkDatebase(context, response.data!);
      } else if (response.code == 401) {
        Progress.dismiss();
        UtilsFunctions.createToast(Translations.of(context)!.userNotFound);
      } else {
        Progress.dismiss();
        UtilsFunctions.createToast(response.message!);
      }
    } catch (e) {
      Progress.dismiss();
      UtilsFunctions.createToast(Translations.of(context)!.errorPleaseTryAgain);
    }
  }

  getServices(BuildContext context, c1.Data loginData) async {
    try {
      var response = await getServicesListApi();
      if (response.code == 200) {
        updateServices(context, loginData, response.data!);
      } else if (response.code == 401) {
        Progress.dismiss();
        UtilsFunctions.createToast(Translations.of(context)!.userNotFound);
      } else {
        Progress.dismiss();
        Common.logout();
        Navigator.push(
            context, MaterialPageRoute(builder: (context) => Login()));
      }
    } catch (e) {
      UtilsFunctions.createToast(e.toString());

      Progress.dismiss();
      UtilsFunctions.createToast(Translations.of(context)!.errorPleaseTryAgain);
    }
  }

  checkDatebase(BuildContext context, c1.Data loginData) async {
    var response = await DataBaseRepositry.getCategories();

    if (response.isEmpty) {
      updateApp(context, loginData);
    } else {
      saveUserData(context, loginData);
    }
  }

  updateApp(BuildContext context, c1.Data loginData) async {
    bool isDeleted = await removeAllData(context);
    if (isDeleted) {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      prefs.setString(Common.AccessToken, loginData.accessToken!);
      getServices(context, loginData);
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

  updateServices(
      BuildContext context, c1.Data loginData, c2.Data servicesData) async {
    try {
      await DataBaseRepositry.storeData(servicesData, context);
      SharedPreferences prefs = await SharedPreferences.getInstance();
      prefs.setString(Common.Version, servicesData.version!.api!);
      saveUserData(context, loginData);
    } catch (e) {
      print("EE : " + e.toString());
      errorMessage(context);
    }
  }

  errorMessage(BuildContext context) {
    Progress.dismiss();
    UtilsFunctions.createToast(Translations.of(context)!.errUpdate);
  }

  saveUserData(BuildContext context, c1.Data data) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setString(Common.AccessToken, data.accessToken!);
    prefs.setString(Common.RefreshToken, data.refreshToken!);
    prefs.setBool(Common.isLogin, true);

    Progress.dismiss();
    Navigator.push(context, MaterialPageRoute(builder: (context) => Home()));
  }

  createNewAccount(BuildContext context, CreateNewAccountBody body) async {
    try {
      http.Response response = await createNewAccountApi(body);
      int statusCode = response.statusCode;
      Progress.dismiss();
      if (statusCode == 200) {
        CreateNewAccountResponse res =
            CreateNewAccountResponse.fromJson(json.decode(response.body));
        if (res.code == 200) {
          UtilsFunctions.createToast(res.message!);
          Navigator.push(
              context, MaterialPageRoute(builder: (context) => Login()));
        } else {
          UtilsFunctions.createToast(res.message!);
        }
      } else if (statusCode == 401) {
        Common.logout();
        Navigator.push(
            context, MaterialPageRoute(builder: (context) => Login()));
      } else {
        UtilsFunctions.createToast(
            Translations.of(context)!.errorPleaseTryAgain);
      }
    } catch (ex) {
      Progress.dismiss();
      UtilsFunctions.createToast(ex.toString());
    }
  }

  getAddress(BuildContext context) async {
    try {
      emit(AddressLoadState());
      AddressResponse response = await getAddressApi();
      int statusCode = response.code!;
      if (statusCode == 200) {
        emit(AddressSuccessState(response.data!));
      } else if (statusCode == 401) {
        Common.logout();
        Navigator.push(
            context, MaterialPageRoute(builder: (context) => Login()));
      } else {
        emit(AddressErrorState(Translations.of(context)!.errorPleaseTryAgain));
      }
    } catch (ex) {
      emit(AddressErrorState(ex.toString()));
    }
  }

  addAttachments(List<String> listImages,
      CreateNewAccountBody createNewAccountBody, BuildContext context) async {
    try {
      var response = await addAttachmentsApi(listImages);
      String body = await response.stream.bytesToString();
      print("res" + body.toString());

      AttachmentsResponse attachmentsResponse =
          AttachmentsResponse.fromJson(json.decode(body));
      if (attachmentsResponse.code == 200) {
        createNewAccountBody.attachmentsIds = attachmentsResponse.data!;
        createNewAccount(context, createNewAccountBody);
        print("success");
      } else {
        Progress.dismiss();
        UtilsFunctions.createToast(attachmentsResponse.message!);
      }
    } catch (e) {
      Progress.dismiss();
      UtilsFunctions.createToast(Translations.of(context)!.errorPleaseTryAgain);
    }
  }
}
