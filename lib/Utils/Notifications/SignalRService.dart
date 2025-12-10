import 'package:mogapayment/Utils/AppUrl.dart';
import 'package:signalr_core/signalr_core.dart';

class SignalRService {
  late HubConnection connection;

  Future<void> startConnection(String token, Function(String) onMessage) async {
    final hubUrl =
        "https://newpay.mogapay.org/MobNotificationsPioneersPay?access_token=$token";

    print("🌐 Trying to connect to: $hubUrl");

    connection = HubConnectionBuilder()
        .withUrl(
      hubUrl,
      HttpConnectionOptions(
        transport: HttpTransportType.webSockets,
      ),
    )
        .withAutomaticReconnect()
        .build();

    // Events for connection state
    connection.onclose((error) {
      print("🛑 SignalR connection closed: $error");
    });

    connection.onreconnecting((error) {
      print("🔄 SignalR reconnecting... $error");
    });

    connection.onreconnected((connectionId) {
      print("✅ SignalR reconnected successfully. ConnectionId: $connectionId");
    });

    // استماع للرسائل من السيرفر
    connection.on("MobileNotifiy", (arguments) {
      final message =
      arguments?.isNotEmpty == true ? arguments![0].toString() : null;
      if (message != null) {
        print("📩 إشعار جديد من MobileNotifiy: $message");
        onMessage(message);
      }
    });

    try {
      await connection.start();
      print("✅ SignalR متصل بالـ Hub بنجاح");
    } catch (e, st) {
      // هنا نمسك أي نوع خطأ حتى _CastError
      print("❌ فشل الاتصال بـ SignalR:");
      print("⚠️ النوع: ${e.runtimeType}");
      print("🧩 التفاصيل: $e");
      print(st);
    }
  }

  Future<void> stopConnection() async {
    try {
      await connection.stop();
      print("🛑 SignalR تم فصله بنجاح");
    } catch (e) {
      print("⚠️ خطأ أثناء فصل SignalR: $e");
    }
  }
}
