import 'dart:convert';
import 'dart:io';
import 'dart:ui';
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/services.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../Model/Body/AuthorizationBody/SpriteData.dart';
import '../Model/Response/ServicesResponse/MainPrintResponse.dart';
import 'Colors/HexColor.dart';
import 'dart:ui' as ui;
class Common {
  static const String LANGUAGE = 'language';
  static const String UserName = 'username';
  static const String AccessToken = 'token';
  static const String UserCode = 'userCode';
  static const String RefreshToken = 'refreshToken';
  static const String IpRecord = 'ipRecord';
  static const String ConfirmCode = 'printerType';
  static const String SendFireBaseToken = 'sendFireBaseToken';
  static const String FireBaseToken = 'fireBaseToken';
  static const String Password = 'password';
  static const String isSave = 'isSave';
  static const String LoginName = 'loginName';
  static const String CheckCloseApp = 'checkCloseApp';
  static const String CheckRememberPass = 'checkRememberPass';
  static const String isLogin = 'isLogin';
  static const String isDataSaved = 'isDataSaved';
  static const String PrinterType = 'printerType';
  static const String Version = 'version';
  static const String OldMessage = 'OldMessage';
  static const String StorageGranted = 'StorageGranted';
  static  String version = 'V$VersionId  29-07-2026';
  static  String VersionId = '10.4.4';
  static const String AppVersion = '44';
  static const String ServiceListVersion = 'ServiceListVersion';
  static const String LastServiceID = 'LastServiceID ';
  static const String isNewServices = 'isNewServices';
  static const String isAudioPlaying = 'isAudioPlaying';
  static const String CurrentBalance = 'CurrentBalance';
  static const String CurrentServiceBalance = 'CurrentServiceBalance';
  static const String MachineSerial = 'MachineSerial';
  static const String MachineType = 'MachineType';
  static const _removedServicesKey = "removed_services_cache";
  static const _removedProvidersKey = "removed_providers_cache";
  static const _removedCategoriesKey = "removed_categories_cache";
  static String path = "";
  static const String Khales = 'KHALES';
  static const String Damen = 'DAMEN';
  static const String Fawry = 'FAWRY';
  static const String CM = 'CM';
  static const String Print = 'printMoga';
  static const String PrintCM = 'printCM';
  static const String ReportsDisplay = 'ReportsDisplay';
  static const String appAlertVoice = 'AppAlertVoice';
  static const String ImageDownloaded = 'ImageDownloaded';
  static  bool ? IsGomlaCashMerchant ;

  static Map<String, SpriteData> spriteMap = {};
  static Map<String, ui.Image> sprites = {};


  static const platform = MethodChannel('mogapay.flutter.dev/print');

  static final _audioPlayer = AudioPlayer();
  static bool _isPlaying = false;
  static final _soundQueue = <String>[];

  static Future requestHeader() async {
    Map<String, String> headers = {
      HttpHeaders.contentTypeHeader: "application/json",
      HttpHeaders.acceptCharsetHeader: "charset=utf-8"
    };
    return headers;
  }

  static Future requestHeaderWithToken() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    // print("Bearer ${prefs.getString(Common.AccessToken) ?? ""}");
    Map<String, String> headers = {
      'Content-type': 'application/json',
      "Authorization": "Bearer ${prefs.getString(Common.AccessToken) ?? ""}",
      "app-version": "${Common.AppVersion}"
    };
    return headers;
  }

  // cache services
  static Future<void> cacheRemovedServices(List<int> services) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString(_removedServicesKey, jsonEncode(services));
  }

  static Future<List<int>> getCachedRemovedServices() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonStr = prefs.getString(_removedServicesKey);
    if (jsonStr != null) {
      return List<int>.from(jsonDecode(jsonStr));
    }
    return [];
  }

  // cache providers
  static Future<void> cacheRemovedProviders(List<int> providers) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString(_removedProvidersKey, jsonEncode(providers));
  }


  static Future<List<int>> getCachedRemovedProviders() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonStr = prefs.getString(_removedProvidersKey);
    if (jsonStr != null) {
      return List<int>.from(jsonDecode(jsonStr));
    }
    return [];
  }

  // cache categories
  static Future<void> cacheRemovedCategories(List<int> categories) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString(_removedCategoriesKey, jsonEncode(categories));
  }

  static Future<List<int>> getCachedRemovedCategories() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonStr = prefs.getString(_removedCategoriesKey);
    if (jsonStr != null) {
      return List<int>.from(jsonDecode(jsonStr));
    }
    return [];
  }

  static void setMachineSerial(String machineSerial)async{
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setString(Common.MachineSerial, machineSerial);
  }

  static Future<String> getMachineSerial() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return  prefs.getString(Common.MachineSerial)?? '';
  }

  static void setMachineType(String machineType)async{
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setString(Common.MachineType, machineType);
  }

  static Future<String> getMachineType() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return  prefs.getString(Common.MachineType)?? '';
  }

  static Future<void> logout() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setString(Common.AccessToken, "");
    prefs.setString(Common.RefreshToken, "");
    prefs.setBool(Common.isLogin, false);
    prefs.setDouble(Common.CurrentBalance, -1);
  }

  List<int> sounds = [];
  bool isPlaying = false;
  var player =AudioPlayer();
  void addSounds(sound) {
    sounds.add(sound);
  }

  // static Future<void> speak(i) async {
  //   AudioPlayer().play(AssetSource('sounds/${i}.mp3'));
  //
  //   AudioPlayer().onPlayerComplete.listen((event) {});
  // }

  static Future<void> speak(String i) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    bool soundOption=prefs.getBool(Common.appAlertVoice)??true;
    if(soundOption){
      _soundQueue.add(i);
      if (!_isPlaying) {
        _playNext();
      }
    }

  }

  static void _playNext() async {
    if (_soundQueue.isEmpty) {
      _isPlaying = false;
      return;
    }

    _isPlaying = true;
    final i = _soundQueue.removeAt(0);

    try {
      await _audioPlayer.play(AssetSource('sounds/${i}.mp3'));
      _audioPlayer.onPlayerComplete.listen((_) {
        _playNext(); // Play next sound when current finishes
      });
    } catch (e) {
      print("Error playing sound: $e");
      _playNext(); // Continue queue even if error occurs
    }
  }

  static Future<String> toQrImageData(String refNum) async {
    try {
      final image = await QrPainter(
        data: refNum,
        version: QrVersions.auto,
        gapless: false,
        color: HexColor('#000000'),
        emptyColor: HexColor('#ffffff'),
      ).toImage(300);
      final a = await image.toByteData(format: ImageByteFormat.png);

      final bytes = a!.buffer.asUint8List();
      String base64String = base64Encode(bytes);
      return base64String;
    } catch (e) {
      throw e;
    }
  }

  static String base64EncodeString(String input) {
    // Convert string to bytes
    List<int> bytes = utf8.encode(input);

    // Encode bytes to Base64
    String base64Str = base64.encode(bytes);

    return base64Str;
  }


}
