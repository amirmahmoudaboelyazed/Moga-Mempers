import 'package:mogapayment/Utils/Common.dart';

class FawryServiceManager {
  static bool _isBound = false;

  static bool get isBound => _isBound;

  static Future<void> bind() async {
    if (_isBound) {
      print("Already Bound");
      return;
    }

    await Common.platform.invokeMethod('BindFAWRY');

    _isBound = true;

    print("FAWRY Bound = $_isBound");
  }

  static Future<void> unbind() async {
    if (!_isBound) return;

    await Common.platform.invokeMethod('UnBindFAWRY');

    _isBound = false;

    print("FAWRY UnBound");
  }
}