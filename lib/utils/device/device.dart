import 'dart:io';

class Devices {
  static Future<String> localHostname() async {
    final devices = Platform.localHostname;
    return devices.replaceAll(" ", "_");
  }
}
