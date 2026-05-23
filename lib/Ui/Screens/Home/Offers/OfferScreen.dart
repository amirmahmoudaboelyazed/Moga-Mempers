// import 'package:carousel_slider/carousel_slider.dart';
// import 'package:flutter/material.dart';
// import 'package:mogapayment/Ui/Screens/Home/Offers/OfferResponse.dart';
// import '../../../../Utils/AppUrl.dart';
// import '../../../../Utils/Colors/GeneralColor.dart';
// import '../../../../Utils/FontSizeFile.dart';
// import '../../../../Utils/Language/translation_strings.dart';
// import '../../../Utils/AppBarCustom.dart';
// import 'OffersRepositry.dart';
//
// class OffersScreen extends StatefulWidget {
//   const OffersScreen({Key? key}) : super(key: key);
//
//   @override
//   State<OffersScreen> createState() => _OffersScreenState();
// }
//
// class _OffersScreenState extends State<OffersScreen> {
//   OffersResponse? offersResponse;
//
//   @override
//   void initState() {
//     // TODO: implement initState
//     super.initState();
//     getOffersList();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     MediaQueryData mediaQuery = MediaQuery.of(context);
//     double marginTop = mediaQuery.padding.top;
//     double screenWidth = MediaQuery.of(context).size.width;
//     return Scaffold(
//       backgroundColor: GeneralColor.white,
//       body: Column(
//         children: [
//           Container(
//             margin: EdgeInsets.fromLTRB(0, marginTop, 0, 30),
//
//           ),
//           Expanded(
//             child: offersResponse == null
//                 ? Center(
//                     child: CircularProgressIndicator(),
//                   )
//                 : SingleChildScrollView(
//                     physics: const ClampingScrollPhysics(),
//                     child: Container(
//                       margin: const EdgeInsets.fromLTRB(0, 0, 0, 0),
//                       child: MediaQuery.removePadding(
//                         context: context,
//                         removeTop: true,
//                         child: ListView.builder(
//                           physics: const NeverScrollableScrollPhysics(),
//                           shrinkWrap: true,
//                           itemCount: offersResponse!.data!.length,
//                           itemBuilder: (context, index) => Padding(
//                             padding: const EdgeInsets.all(8.0),
//                             child: Card(
//                               elevation: 3,
//                               shape: RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(10.0),
//                               ),
//                               margin: const EdgeInsets.fromLTRB(0, 0, 0, 0),
//                               child: Column(
//                                 children: [
//                                   offersResponse!
//                                           .data![index].imageFile!.isEmpty
//                                       ? SizedBox()
//                                       : CarouselSlider(
//                                           options: CarouselOptions(
//                                               height: 200.0, autoPlay: true),
//                                           items: getImages(offersResponse!
//                                                   .data![index].imageFile!)
//                                               .map((i) {
//                                             return Builder(
//                                               builder: (BuildContext context) {
//                                                 return Container(
//                                                     width:
//                                                         MediaQuery.of(context)
//                                                             .size
//                                                             .width,
//                                                     child: _imageView(i));
//                                               },
//                                             );
//                                           }).toList(),
//                                         ),
//                                   Padding(
//                                     padding: const EdgeInsets.all(10.0),
//                                     child: Column(
//                                       mainAxisAlignment:
//                                           MainAxisAlignment.start,
//                                       crossAxisAlignment:
//                                           CrossAxisAlignment.start,
//                                       children: [
//                                         Row(
//                                           children: [
//                                             Expanded(
//                                               child: Text(
//                                                 offersResponse!
//                                                     .data![index].title!,
//                                                 style: TextStyle(
//                                                     color:
//                                                         GeneralColor.appColor,
//                                                     fontSize:
//                                                         FontSizeFile.m_size,
//                                                     fontWeight:
//                                                         FontWeight.bold),
//                                                 textAlign: TextAlign.start,
//                                               ),
//                                             ),
//                                           ],
//                                         ),
//                                         Row(
//                                           children: [
//                                             Expanded(
//                                               child: Text(
//                                                 offersResponse!
//                                                     .data![index].description!,
//                                                 style: TextStyle(
//                                                     color: GeneralColor.black,
//                                                     fontSize:
//                                                         FontSizeFile.m_size,
//                                                     fontWeight:
//                                                         FontWeight.bold),
//                                                 textAlign: TextAlign.start,
//                                               ),
//                                             ),
//                                           ],
//                                         ),
//                                         Text(
//                                           offersResponse!.data![index].date!,
//                                           style: const TextStyle(
//                                               color: Colors.red,
//                                               fontWeight: FontWeight.normal,
//                                               fontSize: 16),
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//           ),
//           // Expanded(child: child),
//         ],
//       ),
//     );
//   }
//
//   Widget _imageView(String image) {
//     return Padding(
//       padding: const EdgeInsets.only(left: 10, right: 10),
//       child: ClipRRect(
//         clipBehavior: Clip.antiAlias,
//         borderRadius: BorderRadius.circular(8),
//         child: Image.network("https://${AppUrl.AppDomain}${image}",
//             fit: BoxFit.fill),
//       ),
//     );
//   }
//
//   getOffersList() {
//     getOffersApi().then((value) {
//       setState(() {
//         offersResponse = value;
//       });
//     }).catchError((onError) {
//       getOffersList();
//       print(onError);
//     });
//   }
//
//   List<String> getImages(List<ImageFile> images) {
//     List<String> allImages = [];
//     images.forEach((element) {
//       allImages.add(element.path!);
//     });
//
//     return allImages;
//   }
// }
