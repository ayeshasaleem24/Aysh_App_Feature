import 'package:flutter/material.dart';
import 'screens/google_ads_screen.dart';
import 'screens/google_map_screen.dart';
import 'screens/camscanner_screen.dart';
import 'screens/fingerprint_screen.dart';
import 'screens/audio_video_screen.dart';
import 'screens/push_notification_screen.dart';
import 'screens/stripe_payment_screen.dart';
import 'screens/webview_screen.dart';
import 'screens/dark_theme_screen.dart';
import 'screens/localization_screen.dart';
import 'screens/qr_scanner_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final features = [
      {
        "title": "Google Ads",
        "icon": Icons.ad_units,
        "screen": GoogleAdsScreen(),
        "color": Color(0xffe0c3fc)
      },
      {
        "title": "Google Map",
        "icon": Icons.map,
        "screen": GoogleMapScreen(),
        "color": Color(0xffc3fce0)
      },
      {
        "title": "Cam Scanner",
        "icon": Icons.document_scanner,
        "screen": CamScannerScreen(),
        "color": Color(0xffffe0b3)
      },
      {
        "title": "Fingerprint",
        "icon": Icons.fingerprint,
        "screen": FingerprintScreen(),
        "color": Color(0xffc3d9ff)
      },
      {
        "title": "Audio / Video",
        "icon": Icons.mic,
        "screen": AudioVideoScreen(),
        "color": Color(0xffffcccc)
      },
      {
        "title": "Push Notification",
        "icon": Icons.notifications,
        "screen": const PushNotificationScreen(),
        "color": Color(0xffffc3f2)
      },
      {
        "title": "Stripe Payment",
        "icon": Icons.payment,
        "screen": StripePaymentScreen(),
        "color": Color(0xffc3ffd9)
      },
      {
        "title": "WebView",
        "icon": Icons.web,
        "screen": WebViewScreen(),
        "color": Color(0xffd9e6ff)
      },
      {
        "title": "Dark Theme",
        "icon": Icons.dark_mode,
        "screen": DarkThemeScreen(),
        "color": Color(0xffe0e0e0)
      },
      {
        "title": "Localization",
        "icon": Icons.language,
        "screen": LocalizationScreen(),
        "color": Color(0xffc3ffff)
      },
      {
        "title": "QR Scanner",
        "icon": Icons.qr_code_scanner,
        "screen": QRScannerScreen(),
        "color": Color(0xfffff0b3)
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xffF5F7FB),
      appBar: AppBar(
        title: const Text("Aysh App Features"),
        centerTitle: true,
        elevation: 0,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            color: Color.fromARGB(255, 188, 152, 202),
          ),
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: features.length,
        itemBuilder: (context, index) {
          final item = features[index];
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => item["screen"] as Widget),
              );
            },
            child: Container(
              margin: const EdgeInsets.only(bottom: 24),
              height: 140,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(22),
                color: item["color"] as Color,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.08),
                    blurRadius: 6,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircleAvatar(
                    radius: 32,
                    backgroundColor: Colors.white,
                    child: Icon(
                      item["icon"] as IconData,
                      size: 32,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    item["title"] as String,
                    style: const TextStyle(
                      color: Colors.black87,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      shadows: [
                        Shadow(
                          color: Colors.black12,
                          offset: Offset(0, 1),
                          blurRadius: 2,
                        )
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
