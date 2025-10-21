import 'package:flutter/material.dart';
import 'package:pushwoosh_flutter/pushwoosh_flutter.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'dart:io' show Platform;
import 'flavor/flavor_config.dart';
import 'my_app.dart';


Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // ✅ Setup production flavor
  FlavorConfig(
    flavor: Flavor.prod,
    baseUrl: "https://api.yourproduction.com",
    name: "Production",
  );

  await _initializeApp();
  runApp(const MyApp());
}

Future<void> _initializeApp() async {
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    print('🔥 Firebase initialized for ${FlavorConfig.instance.name}');

    Pushwoosh.initialize({
      "app_id": "13B73-F929D",
      "sender_id": DefaultFirebaseOptions.android.messagingSenderId,
    });

    final pushwoosh = Pushwoosh.getInstance;
    final handler = PushwooshNotificationHandler();
    handler.setupPushListeners(pushwoosh);

    bool isIOSSimulator = await _isIOSSimulator();
    if (Platform.isAndroid || (Platform.isIOS && !isIOSSimulator)) {
      await pushwoosh.registerForPushNotifications();
      print('Pushwoosh registration successful');
    }
  } catch (e) {
    print('❌ Initialization failed: $e');
  }
}

Future<bool> _isIOSSimulator() async {
  if (!Platform.isIOS) return false;
  try {
    final deviceInfo = DeviceInfoPlugin();
    final iosInfo = await deviceInfo.iosInfo;
    return iosInfo.model.contains('Simulator') || iosInfo.isPhysicalDevice == false;
  } catch (_) {
    return true;
  }
}



class PushwooshNotificationHandler {
  void setupPushListeners(Pushwoosh pushwoosh) {
    pushwoosh.onPushReceived.listen((event) {
      debugPrint("📩 Push received: ${event.pushwooshMessage.payload}");
    });
    pushwoosh.onPushAccepted.listen((event) {
      debugPrint("✅ Push accepted: ${event.pushwooshMessage.payload}");
    });
  }
}
