import 'package:flutter/material.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

class PushNotificationScreen extends StatefulWidget {
  const PushNotificationScreen({super.key});

  @override
  State<PushNotificationScreen> createState() => _PushNotificationScreenState();
}

class _PushNotificationScreenState extends State<PushNotificationScreen> {
  final FirebaseMessaging messaging = FirebaseMessaging.instance;
  String token = "Press button to get token";

  Future getToken() async {
    await messaging.requestPermission();

    String? newToken = await messaging.getToken();

    setState(() {
      token = newToken ?? "Token not found";
    });

    print("FCM TOKEN: $newToken");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Push Notification")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            ElevatedButton(
              onPressed: getToken,
              child: const Text("Get FCM Token"),
            ),
            const SizedBox(height: 20),
            Text(token),
          ],
        ),
      ),
    );
  }
}
