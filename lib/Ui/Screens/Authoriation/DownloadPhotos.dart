// import 'dart:io';
//
// import 'package:dio/dio.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:mogapayment/Utils/AppUrl.dart';
// import 'package:path_provider/path_provider.dart';
// import 'package:percent_indicator/linear_percent_indicator.dart';
// import 'package:permission_handler/permission_handler.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:mogapayment/Datebase/Entity/Provider.dart';
// import 'package:mogapayment/Datebase/Entity/Service.dart';
// import 'package:mogapayment/Utils/Colors/GeneralColor.dart';
// import '../../../../Model/Response/HomeResponse/credit_response.dart';
//
// import '../../../Datebase/Datebase/datebase.dart';
// import '../../../Datebase/DatebaseRepositry.dart';
// import '../../../Utils/Common.dart';
// import '../../../Utils/Language/translation_strings.dart';
// import '../../Utils/UtilsFunctions.dart';
// import '../Home/Home.dart';
// import '../Home/MainHome.dart';
//
// class DownloadPhotos extends StatefulWidget {
//   const DownloadPhotos({
//     Key? key,
//   }) : super(key: key);
//
//   @override
//   _DownloadPhotos createState() => _DownloadPhotos();
// }
//
// class _DownloadPhotos extends State<DownloadPhotos> {
//   List<CreditResponseData> data = [];
//   int downloaded = 0;
//
//   @override
//   void initState() {
//     super.initState();
//     setPermissions();
//     // getAllImage();
//   }
//
//   Future<bool> _onWillPop() async {
//     return (await showDialog(
//       context: context,
//       builder: (context) => new AlertDialog(
//         title: Row(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Text(
//               "خروج",
//               style: TextStyle(color: Colors.red),
//             ),
//           ],
//         ),
//         content: Row(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Expanded(
//                 child: Text(
//               "هل انت متأكد من المغادرة",
//               textAlign: TextAlign.center,
//               style: TextStyle(
//                   color: Colors.black,
//                   fontFamily: "Cairo",
//                   fontWeight: FontWeight.bold),
//             )),
//           ],
//         ),
//         actions: <Widget>[
//           new TextButton(
//             onPressed: () => Navigator.of(context).pop(false),
//             child: Text("لا"),
//           ),
//           new TextButton(
//             onPressed: () =>
//                 Platform.isAndroid ? SystemNavigator.pop() : exit(0),
//             child: Text("نعم"),
//           ),
//         ],
//       ),
//     ));
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     double screenWidth = MediaQuery.of(context).size.width;
//     double screenHeight = MediaQuery.of(context).size.height;
//     return WillPopScope(
//       onWillPop: () => _onWillPop(),
//       child: Scaffold(
//         resizeToAvoidBottomInset: false,
//         body: Container(
//           color: GeneralColor.white,
//           width: screenWidth,
//           height: screenHeight,
//           child: SingleChildScrollView(
//             child: Column(
//               children: [
//                 Container(
//                   margin: const EdgeInsets.fromLTRB(20, 90, 20, 20),
//                   // decoration: BoxDecoration(
//                   //   border: Border.all(width: 2, color: GeneralColor.appColor),
//                   //   borderRadius: BorderRadius.circular(15.0),
//                   // ),
//                   child: Container(
//                     padding: const EdgeInsets.fromLTRB(5, 0, 5, 25),
//                     child: Column(
//                       children: [
//                         Container(
//                           margin: const EdgeInsets.fromLTRB(0, 20, 0, 0),
//                           child: Center(
//                             child: Image.asset(
//                               "assets/images/app_logo.png",
//                               height: 150,
//                               width: 250,
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//                 SizedBox(
//                   height: 20,
//                 ),
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//
//                   children: [
//                     Expanded(
//                       child: Text(
//                         "برجاء الانتظار حتي يتم تحميل صور الخدمات",
//                         style: TextStyle(fontSize: 18),
//                         textAlign: TextAlign.center,
//                       ),
//                     ),
//                   ],
//                 ),
//                 SizedBox(
//                   height: 20,
//                 ),
//                 SizedBox(
//                   height: 20,
//                 ),
//                 data.isEmpty
//                     ? SizedBox()
//                     : Center(
//                         child: Padding(
//                           padding: EdgeInsets.only(left: 30, right: 30),
//                           child: Center(
//                             child: LinearPercentIndicator(
//                               animation: true,
//                               lineHeight: 25.0,
//                               animationDuration: 20,
//                               percent: ((downloaded / data.length.toDouble())),
//                               center: Text(
//                                 "${((downloaded / data.length.toDouble()) * 100).floorToDouble()}%",
//                                 style: TextStyle(color: Colors.white),
//                               ),
//                               linearStrokeCap: LinearStrokeCap.roundAll,
//                               progressColor: Colors.blue,
//                             ),
//                           ),
//                         ),
//                       ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
//   Future<String> downloadImage(String uri, name) async {
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//
//     final appDir = await getApplicationDocumentsDirectory();
//
//     String fullUrl = "https://${AppUrl.AppDomain}/$uri";
//     var path = '${appDir.path}/$name';
//     String status = "";
//     Dio dio = Dio();
//     dio
//         .download(
//       fullUrl,
//       path,
//       onReceiveProgress: (rcv, total) {},
//       deleteOnError: true,
//     )
//         .then((value) {
//       setState(() {
//         downloaded++;
//         if (downloaded == data.length) {
//           print("downloaded$downloaded");
//           // Common.speak("welcome");
//           // UtilsFunctions.createToast(Translations.of(context)!.updateSuccess);
//           prefs.setString(Common.ImageDownloaded, "ImageDownloaded");
//           Navigator.pushAndRemoveUntil<dynamic>(
//             context,
//             MaterialPageRoute<dynamic>(
//               builder: (BuildContext context) => MainHome(),
//             ),
//             (route) => false, //if you want to disable back feature set to false
//           );
//         } else {}
//       });
//     }).catchError((onError) {
//       print(onError);
//       print(uri);
//       if(onError.toString().contains("404")){
//         setState(() {
//           downloaded++;
//           if (downloaded == data.length) {
//             print("downloaded$downloaded");
//             // Common.speak("welcome");
//             // UtilsFunctions.createToast(Translations.of(context)!.updateSuccess);
//             prefs.setString(Common.ImageDownloaded, "ImageDownloaded");
//             Navigator.pushAndRemoveUntil<dynamic>(
//               context,
//               MaterialPageRoute<dynamic>(
//                 builder: (BuildContext context) => MainHome(),
//               ),
//                   (route) => false, //if you want to disable back feature set to false
//             );
//           } else {}
//         });
//       }else{
//         downloadImage(uri, name);
//       }
//
//         });
//     return status;
//   }
//
//   setPermissions() async {
//     await Permission.accessMediaLocation.request();
//     var status = await Permission.accessMediaLocation.status;
//     var statusMediaLocation = await Permission.accessMediaLocation.status;
//     if (status.isDenied) {
//       await Permission.accessMediaLocation.request().then((value) async {
//         if (value.isDenied) {
//           SystemNavigator.pop();
//         } else if (value.isPermanentlyDenied) {
//           UtilsFunctions.createToast("برجاء منح التطبيق الصلاحيات الازمه");
//           Future.delayed(Duration(milliseconds: 1500), () {
//             openAppSettings();
//           });
//           // SystemNavigator.pop();
//
//         } else {
//           print("here");
//         }
//       });
//       // await Permission.accessMediaLocation.request();
//       // We didn't ask for permission yet or the permission has been denied before but not permanently.
//     }
// //     else if (await Permission.storage.isPermanentlyDenied) {
// //       openAppSettings();
// //
// // // ask user to grant storage
// //
// //     }
// //     if (statusMediaLocation.isDenied) {
// //       await Permission.accessMediaLocation.request();
// //     }
//
//     if (await Permission.accessMediaLocation.status.isGranted) {
//       getAllImage();
//     } else {
//       SystemNavigator.pop();
//     }
//
//     // await Permission.accessMediaLocation.request().isGranted.then((value) {
//     //   print("isGranted");
//     // });
//   }
//
//   Future<void> getAllImage() async {
//     final database =
//         await $FloorAppDatabase.databaseBuilder('app_database.db').build();
//     final servicesDao = database.serviceDao;
//     final providerDao = database.providerDao;
//     var categories = await DataBaseRepositry.getCategories();
//     List<Provider> providers = await providerDao.getAllProviders();
//     List<Service> services = await servicesDao.getAllServices();
//     setState(() {
//       categories.forEach((element) {
//         data.add(
//             CreditResponseData(key: element.icon, value: "${element.icon.split("/").last}"));
//       });
//       providers.forEach((element) {
//         data.add(
//             CreditResponseData(key: element.icon, value: "${element.icon.split("/").last}"));
//       });
//       // services.forEach((element) {
//       //   data.add(
//       //       CreditResponseData(key: element.icon, value: "${element.icon.split("/").last}"));
//       // });
//     });
//     print("data.length");
//     print(data.length);
//     downloadAllImages();
//   }
//
//   downloadAllImages() async {
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//
//
//
//     final appDir = await getApplicationDocumentsDirectory();
//
//
//
//     for (int i = 0; i < data.length; i++) {
//       if (await File('${appDir.path}/${data[i].value}')
//           .exists()) {
//         print("exists");
//         downloaded++;
//         if (downloaded == data.length) {
//           prefs.setString(Common.ImageDownloaded, "ImageDownloaded");
//           print("downloaded$downloaded");
//           Navigator.pushAndRemoveUntil<dynamic>(
//             context,
//             MaterialPageRoute<dynamic>(
//               builder: (BuildContext context) => MainHome(),
//             ),
//             (route) => false, //if you want to disable back feature set to false
//           );
//         } else {}
//       } else {
//         downloadImage(data[i].key, data[i].value).then((value) {
//           print("downloading");
//         });
//       }
//     }
//   }
// }
