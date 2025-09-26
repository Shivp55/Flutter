import 'dart:math';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:platform20/app/service_provider_app/Home/controllers/home_controller_provider.dart';

import '../../export.dart';

var messageNew = "";

Future _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();

  print('Handling a background message ${message.data}');
}

class PushNotificationsManager {
  PushNotificationsManager._();

  factory PushNotificationsManager() => _instance;
  static final PushNotificationsManager _instance =
      PushNotificationsManager._();
  FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
      new FlutterLocalNotificationsPlugin();
  final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;
  bool _initialized = false;

  Future init() async {
    if (!_initialized) {
      await Firebase.initializeApp();

      try {
        await _firebaseMessaging.requestPermission(alert: true, sound: true);
      } catch (e) {
        print(e);
      }
      await _firebaseMessaging.setForegroundNotificationPresentationOptions(
          alert: true, badge: true, sound: true);

      await _firebaseMessaging.getToken().then((value) {
        deviceToken = value!;
        debugPrint("device token $value");
      });
      getInitialMessage();
      onMessage();
      onAppOpened();

      FirebaseMessaging.onBackgroundMessage(
          _firebaseMessagingBackgroundHandler);

      _initialized = true;
    }
  }

  getInitialMessage() async {
    await Future.delayed(Duration(milliseconds: 500));

    _firebaseMessaging.getInitialMessage().then((message) async {
      if (message != null) {
        debugPrint("message1  listen ${message.data}");
        notificationRedirection(message.data);
      } else {
        // preferenceManger.isNotifyCheck(isNotifiedCheck: false);
      }
    });
  }

  int number = 0;

  onMessage() {
    FirebaseMessaging.onMessage.listen((RemoteMessage message) async {
      debugPrint("message2  action ${message.data['title']}");
      debugPrint(number.toString());
      // app foreground
      var notification = message.data;
      var androids = AndroidInitializationSettings("@drawable/ic_drawable");
      var ios = new DarwinInitializationSettings();
      var platform = new InitializationSettings(android: androids, iOS: ios);

      if (roleType == ROLE_CUSTOMER) {
        if (Get.isRegistered<HomeController>() == true) {
          if (await PreferenceManger().getAuthToken() != null) {
            Get.find<HomeController>().hitUserCheck();
          }
        } else {
          Get.put(HomeController());
          if (await PreferenceManger().getAuthToken() != null) {
            Get.find<HomeController>().hitUserCheck();
          }
        }
      } else {
        if (Get.isRegistered<HomeControllerProvider>() == true) {
          Get.find<HomeControllerProvider>().hitUserCheck();
        } else {
          Get.put(HomeControllerProvider());
          Get.find<HomeControllerProvider>().hitUserCheck();
        }
      }

      flutterLocalNotificationsPlugin.initialize(platform,
          onDidReceiveNotificationResponse: (NotificationResponse data) {
        notificationRedirection(message.data);
      });

      if (Platform.isAndroid) {
        var androidPlatformChannelSpecifics = AndroidNotificationDetails(
          'com.app.platform20',
          'Platform20',
          importance: Importance.max,
          groupKey: "platform20",
          icon: '@drawable/ic_drawable',
          setAsGroupSummary: true,
          groupAlertBehavior: GroupAlertBehavior.all,
          playSound: true,
          enableVibration: true,
        );
        var iOSPlatformChannelSpecifics = DarwinNotificationDetails();
        var platformChannelSpecifics = NotificationDetails(
            android: androidPlatformChannelSpecifics,
            iOS: iOSPlatformChannelSpecifics);

        // debugPrint("details : ${message.data['detail']['title']}");
        debugPrint("jsonData ${message.data.toString()}");
        var rng = Random();
        await flutterLocalNotificationsPlugin.show(
            1, 'Platform20', message.data["title"], platformChannelSpecifics,
            payload: jsonEncode(notification));
      }
    });
  }

  onAppOpened() {
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      // resume app
      debugPrint("message4  openapp ${message.data['action']}");
      notificationRedirection(message.data);
    });
  }

  notificationRedirection(Map data) async {
    roleType = PreferenceManger().getRolee();

    fromNotification = true;

    final action = data['action'];
    switch (action) {
      case 'add':
        Get.toNamed(AppRoutes.bookingDetailScreenProvider,
            arguments: {"booking": data['model_id']});
      case 'send-message':
        Get.toNamed(AppRoutes.msgChatScreen, arguments: {
          "toId": data['from_id'],
          "toName": data['from_full_name'],
          "bookingId": data['booking_id'],
        });
      case 'change-state':
        roleType == 2
            ? Get.toNamed(AppRoutes.serviceDetail,
                arguments: {"id": data['model_id']})
            : Get.toNamed(AppRoutes.bookingDetailScreenProvider,
                arguments: {"booking": data['model_id']});
    }
  }
}

class GlobalVariable {
  static final GlobalKey navState = GlobalKey();
}
