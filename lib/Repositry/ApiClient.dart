import 'dart:io';

import 'package:dio/dio.dart';
import 'package:dio/io.dart';
import 'package:flutter/foundation.dart';

import '../Utils/AppUrl.dart';
import '../Utils/Common.dart';

class ApiClient {
  static final Dio dio = Dio(
    BaseOptions(
      baseUrl: "https://${AppUrl.AppDomain}/",
      responseType: ResponseType.json,
      validateStatus: (status) => status! < 600,
    ),
  );

  static void init() {
    final adapter = dio.httpClientAdapter as IOHttpClientAdapter;

    adapter.createHttpClient = () {
      final client = HttpClient();

      client.idleTimeout = const Duration(minutes: 5);
      client.maxConnectionsPerHost = 10;

      return client;
    };

    dio.interceptors.clear();

    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          // final sw = Stopwatch()..start();

          final headers = await Common.requestHeaderWithToken();
        //
        //   sw.stop();
        //
        // debugPrint(
        //     "requestHeaderWithToken = ${sw.elapsedMilliseconds} ms",
        //   );

          options.headers.addAll(headers);

          handler.next(options);
        },
        onResponse: (response, handler) {
          // print(response.headers.map);
          handler.next(response);
        },
        onError: (error, handler) {
          handler.next(error);
        },
      ),
    );
  }
}