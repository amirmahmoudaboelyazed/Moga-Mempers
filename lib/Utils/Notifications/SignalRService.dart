import 'package:signalr_core/signalr_core.dart';

class SignalRService {
  late HubConnection connection;

  Future<void> startConnection(String token, Function(String) onMessage) async {
    final hubUrl =
        "https://yourdomain.com/MobNotificationsPioneersPay?access_token=$token";

    connection = HubConnectionBuilder()
        .withUrl(
      hubUrl,
      HttpConnectionOptions(
        transport: HttpTransportType.webSockets,
      ),
    )
        .withAutomaticReconnect()
        .build();

    // استمع للرسائل من MobileNotifiy
    connection.on("MobileNotifiy", (arguments) {
      final message = arguments?.isNotEmpty == true ? arguments![0].toString() : null;
      if (message != null) {
        print("📩 إشعار جديد من MobileNotifiy: $message");
        onMessage(message); // استدعاء الكولباك اللي يوصلك بالـ UI أو Local Notification
      }
    });

    await connection.start();
    print("✅ SignalR متوصل بالـ Hub");
  }

  Future<void> stopConnection() async {
    await connection.stop();
    print("🛑 SignalR اتفصل");
  }
}
