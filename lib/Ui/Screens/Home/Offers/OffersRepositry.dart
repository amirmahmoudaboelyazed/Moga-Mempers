import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:http/http.dart' as http;

import '../../../../Repositry/ApiClient.dart';
import '../../../../Utils/AppUrl.dart';
import '../../../../Utils/Common.dart';
import 'OfferResponse.dart';


Future<OffersResponse> getOffersApi() async {

  try {
    final String path = "api/V1/Offers/GetOffersData";
    final machineSerial = await Common.getMachineSerial();
    final response = await ApiClient.dio.get(
      path,
      queryParameters: {
        "machineSerial": machineSerial,
      },
    );
    print(response.statusCode);
    final localMap = Map<String, dynamic>.from(response.data);
    final offersResponse = OffersResponse.fromJson(localMap);
    return offersResponse;

  } on DioException catch (e) {
    if (e.type == DioExceptionType.connectionTimeout || e.type == DioExceptionType.receiveTimeout) {
      throw Exception("انتهت مهلة الاتصال بالخادم، يرجى المحاولة لاحقاً");
    }
    throw Exception("لا يمكن الوصول للمزود حالياً، شيك على الإنترنت");
  } catch (e) {
    print(e);
    throw Exception("حدث خطأ أثناء جلب البيانات");
  }

}

// Future<OffersResponse> getOffersApi() async {
//   try {
//     var url = "api/V1/Offers/GetOffersData";
//     var header = await Common.requestHeaderWithToken();
//     return http
//         .get(
//       Uri(scheme: "https", host: AppUrl.AppDomain, path: url),
//       headers: header,
//     )
//         .then((http.Response response) async {
//       OffersResponse offersResponse =
//       OffersResponse.fromJson(json.decode(response.body));
//       return offersResponse;
//     });
//   } catch (e) {
//     throw Exception("Error while fetching data");
//   }
// }