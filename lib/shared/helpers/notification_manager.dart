// import 'package:firebase_core/firebase_core.dart';
// import 'package:firebase_messaging/firebase_messaging.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_local_notifications/flutter_local_notifications.dart';
// import 'package:mysanji_vendor_app/flutter_flow/flutter_flow_util.dart';
// import 'package:mysanji_vendor_app/flutter_flow/logger.dart';
// import 'package:mysanji_vendor_app/shared/auth/firebase_auth/firebase_auth_manager.dart';
// import 'package:permission_handler/permission_handler.dart';

// /// top level isolated fn
// @pragma('vm:entry-point')
// Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
//   // If you're going to use other Firebase services in the background, such as Firestore,
//   // make sure you call `initializeApp` before using other Firebase services.
//   await Firebase.initializeApp();

//   Logger.i("Handling a background message: ${message.messageId}");
//   final GlobalKey<NavigatorState> _navigatorKey = GlobalKey<NavigatorState>();

//   NotificationManager manager =
//       NotificationManager(navigatorKey: _navigatorKey);
//   manager.init();

//   manager.showNotification(
//     id: message.hashCode,
//     body: message.notification?.body,
//     title: message.notification?.title,
//   );
// }

// class NotificationManager {
//   final GlobalKey<NavigatorState> navigatorKey;

//   NotificationManager({required this.navigatorKey});

//   final FlutterLocalNotificationsPlugin notificationsPlugin =
//       FlutterLocalNotificationsPlugin();

//   Future<void> init() async {
//     AndroidInitializationSettings initializationSettingsAndroid =
//         const AndroidInitializationSettings('ic_launcher');

//     var initializationSettingsIOS = DarwinInitializationSettings(
//       requestAlertPermission: true,
//       requestBadgePermission: true,
//       requestSoundPermission: true,
//       onDidReceiveLocalNotification: (
//         int id,
//         String? title,
//         String? body,
//         String? payload,
//       ) async {},
//     );

//     var initializationSettings = InitializationSettings(
//       android: initializationSettingsAndroid,
//       iOS: initializationSettingsIOS,
//     );
//     await notificationsPlugin.initialize(
//       initializationSettings,
//       onDidReceiveNotificationResponse: (
//         NotificationResponse notificationResponse,
//       ) async {},
//     );
//     await requestPermissions();
//     await getToken();
//     startListening();
//   }

//   void startListening() {
//     FirebaseMessaging.onMessage.listen((RemoteMessage message) {
//       Logger.i('Got a message whilst in the foreground!');
//       Logger.i('Message data: ${message.data}');

//       if (message.notification != null) {
//         Logger.i(
//             'Message also contained a notification: ${message.notification}');
//       }

//       showNotification(
//         id: hashCode,
//         body: message.notification?.body,
//         title: message.notification?.title,
//       );
//     });
//   }

//   Future<void> getToken() async {
//     final fcmToken = await FirebaseMessaging.instance.getToken(
//       vapidKey:
//           'BFkaR7dZVF3EFFQnD2NGHF3xjP_wGU97dvTZd7EAjMqr4G62moYkDThRFxsP8KMJuEjmA6o7ct1T-GBMImmBIrI',
//     );
//     Logger.i("User FCM Token: $fcmToken");
//     if (currentUser == null || FFAppState().branchId == null) {
//       return;
//     }
//     final res = await FirebaseFirestore.instance
//         .collection('branches')
//         .where('branch_code', isEqualTo: FFAppState().branchId!)
//         .get();

//     await res.docs.first.reference.set(
//       {"fcm_token": fcmToken},
//       SetOptions(merge: true),
//     );
//   }

//   NotificationDetails notificationDetails() {
//     return const NotificationDetails(
//       android: AndroidNotificationDetails(
//         'general',
//         'General',
//         importance: Importance.max,
//       ),
//       iOS: DarwinNotificationDetails(),
//     );
//   }

//   Future<void> requestPermissions() async {
//     final enabled = await notificationsPlugin
//             .resolvePlatformSpecificImplementation<
//                 AndroidFlutterLocalNotificationsPlugin>()
//             ?.areNotificationsEnabled() ??
//         false;
//     if (await Permission.notification.isGranted || enabled) {
//       return;
//     }

//     await FirebaseMessaging.instance.requestPermission(
//       provisional: true,
//       alert: true,
//       announcement: false,
//       badge: true,
//       carPlay: false,
//       criticalAlert: false,
//       sound: true,
//     );
//     await notificationsPlugin
//         .resolvePlatformSpecificImplementation<
//             AndroidFlutterLocalNotificationsPlugin>()
//         ?.requestNotificationsPermission();
//   }

//   Future showNotification({
//     int id = 0,
//     String? title,
//     String? body,
//     String? payLoad,
//   }) async {
//     return notificationsPlugin.show(
//       id,
//       title,
//       body,
//       notificationDetails(),
//     );
//   }

//   /// handle notification tap from background, or terminated;
//   Future<void> setupInteractedMessage() async {
//     // Get any messages which caused the application to open from
//     // a terminated state.
//     RemoteMessage? initialMessage =
//         await FirebaseMessaging.instance.getInitialMessage();

//     // If the message also contains a data property with a "type" of "chat",
//     // navigate to a chat screen
//     if (initialMessage != null) {
//       _handleMessage(initialMessage);
//     }

//     // Also handle any interaction when the app is in the background via a
//     // Stream listener
//     FirebaseMessaging.onMessageOpenedApp.listen(_handleMessage);
//   }

//   void _handleMessage(RemoteMessage message) async {
//     final context = navigatorKey.currentContext;
//     if (context == null) {
//       print('No valid context found. Unable to navigate.');
//       return;
//     }

//     if (message.data['type'] == 'queue_order') {
//       GoRouter.of(context).push('/queuedOrdersList');
//     }
//   }
// }
