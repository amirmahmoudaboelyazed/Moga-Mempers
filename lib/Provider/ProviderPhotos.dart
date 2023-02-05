import 'package:flutter/material.dart';

class ProviderPhotos with ChangeNotifier {
  List<String>? listPhotos;

  List<String>? get getPhotos => listPhotos;

  void setPhotos(List<String> list) {
    listPhotos = list;
    notifyListeners();
  }
}
