import 'dart:convert';
import 'package:http/http.dart' as http;

import '../../../../Utils/AppUrl.dart';
import '../../../../Utils/Common.dart';
import 'OfferResponse.dart';


Future<OffersResponse> getOffersApi() async {
  try {
    var url = "api/V1/Offers/GetOffersData";
    var header = await Common.requestHeaderWithToken();
    return http
        .get(
      Uri(scheme: "https", host: AppUrl.AppDomain, path: url),
      headers: header,
    )
        .then((http.Response response) async {
      print("statusCode" + response.statusCode.toString());
      print("res" + response.body.toString());
      // UtilsFunctions.createToast(response.body.toString());

      OffersResponse offersResponse =
      OffersResponse.fromJson(json.decode(response.body));
      return offersResponse;
    });
  } catch (e) {
    throw Exception("Error while fetching data");
  }
}