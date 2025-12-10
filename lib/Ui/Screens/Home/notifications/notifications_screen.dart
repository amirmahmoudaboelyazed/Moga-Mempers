import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../Model/Response/HomeResponse/NotificationsResponse.dart';
import '../../../../Repositry/HomeRepositry.dart';
import '../../../../Utils/Colors/GeneralColor.dart';
import '../../../../Utils/Common.dart';
import '../../../../Utils/FontSizeFile.dart';
import '../../../../Utils/Language/translation_strings.dart';
import '../../../../Utils/Notifications/SignalRService.dart';
import '../../../Utils/AppBarCustom.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({Key? key}) : super(key: key);

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  NotificationsResponse? notificationsResponse;
  final SignalRService _signalRService = SignalRService();

  @override
  void initState() {
    super.initState();
    // getNotificationsList();

    // شغل SignalR
    _startSignalR();
  }

  void _startSignalR() async {
    SharedPreferences _prefs = await SharedPreferences.getInstance();
    String token = _prefs.getString(Common.AccessToken) ?? "";

    await _signalRService.startConnection(token, (message) {
      print('Token:: $token');
      // أي رسالة جاية من MobileNotifiy
      final newNotification = NotificationData(
        id: 1,
        subject: "تنبيه جديد", // أو ممكن السيرفر يبعته مع الرسالة
        body: message,
        createdDate: CreatedDate(
          date: DateTime.now().toString().split(" ").first,
          time: TimeOfDay.now().format(context),
        ),
      );

      setState(() {
        notificationsResponse?.data.insert(0, newNotification);
      });
    });
  }

  @override
  void dispose() {
    _signalRService.stopConnection();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    MediaQueryData mediaQuery = MediaQuery.of(context);
    double marginTop = mediaQuery.padding.top;

    return Scaffold(
      backgroundColor: GeneralColor.white,
      body: Column(
        children: [
          Container(
            margin: EdgeInsets.fromLTRB(0, marginTop, 0, 10),
            child: AppBarCustom(
              Translations.of(context)!.notifications,
                  () {
                Navigator.pop(context);
              },
            ),
          ),
          Expanded(
            child: notificationsResponse == null
                ? const Center(child: CircularProgressIndicator())
                : SingleChildScrollView(
              physics: const ClampingScrollPhysics(),
              child: Container(
                margin: const EdgeInsets.fromLTRB(20, 0, 20, 0),
                child: MediaQuery.removePadding(
                  context: context,
                  removeTop: true,
                  child: ListView.builder(
                    physics: const NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemCount: notificationsResponse!.data.length,
                    itemBuilder: (context, index) {
                      final item = notificationsResponse!.data[index];
                      return Card(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10.0),
                        ),
                        margin:
                        const EdgeInsets.fromLTRB(0, 10, 0, 5),
                        child: Container(
                          padding: const EdgeInsets.all(10),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Icon(
                                Icons.notifications,
                                color: Colors.orange,
                                size: 30,
                              ),
                              const SizedBox(width: 20),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment:
                                  CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      item.subject,
                                      style: TextStyle(
                                        color: GeneralColor.black,
                                        fontSize: FontSizeFile.m_size,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Text(
                                      item.body,
                                      style: TextStyle(
                                        color: GeneralColor.black,
                                        fontSize: FontSizeFile.m_size,
                                      ),
                                    ),
                                    Text(
                                      "${item.createdDate.time} ${item.createdDate.date}",
                                      style: const TextStyle(
                                        color: Colors.red,
                                        fontSize: 16,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  getNotificationsList() {
    getNotificationsApi().then((value) {
      setState(() {
        notificationsResponse = value;
      });
    }).catchError((onError) {
      print(onError);
    });
  }
}
