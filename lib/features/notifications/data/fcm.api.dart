import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:upply_app/features/notifications/data/notification_repo.dart';

class FcmApi {
  final firebaseMessaging = FirebaseMessaging.instance;


  iniNotifactions() async {
  await firebaseMessaging.requestPermission(); 

  final fcmToken = await firebaseMessaging.getToken();
  print("TOKEN: $fcmToken");

  if (fcmToken != null) {
    await NotificationRepo().sendDeviceToken(fcmToken);
  }

  
  FirebaseMessaging.onMessage.listen((RemoteMessage message) {
    print("Foreground Notification");
    print("title : ${message.notification?.title}");
    print("body : ${message.notification?.body}");
  });

  
  FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
    print("User clicked notification");
  });

  
  FirebaseMessaging.onBackgroundMessage(handleBackgroundFcm);

  
  FirebaseMessaging.instance.onTokenRefresh.listen((newToken) {
    NotificationRepo().sendDeviceToken(newToken);
  });
}
}

Future<void> handleBackgroundFcm(RemoteMessage message) async {
  await Firebase.initializeApp();

  print("title : ${message.notification?.title}");
  print("body : ${message.notification?.body}");
}
