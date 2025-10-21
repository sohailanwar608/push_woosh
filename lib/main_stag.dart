import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/cupertino.dart';
import 'package:pushwoosh_flutter/pushwoosh_flutter.dart';

import 'firebase_options.dart';
import 'flavor/flavor_config.dart';
import 'main_prod.dart';
import 'my_app.dart'; // reuse same logic


Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  FlavorConfig(
    flavor: Flavor.stag,
    baseUrl: "https://staging.api.yourapp.com",
    name: "Staging",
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