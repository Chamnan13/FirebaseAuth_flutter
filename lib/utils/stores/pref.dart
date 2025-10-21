import 'dart:developer';

import 'package:firebase_3_5/utils/device/device.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppPref {
  static Future<void> saveDeviceLogedIn() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final saved = await prefs.setBool(await Devices.localHostname(), true);
    log(saved
        ? "Saved ${await Devices.localHostname()} successfully"
        : "Error saving device log in");
  }

  static Future<bool> getDeviceLoggedIn() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getBool(await Devices.localHostname()) ?? false;
  }
}
