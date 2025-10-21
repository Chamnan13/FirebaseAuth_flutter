import 'package:firebase_3_5/features/app/app.dart';
// Remove duplicate import as it's already imported.
import 'package:firebase_3_5/features/auth/auth_page.dart';
import 'package:firebase_3_5/firebase_options.dart';
import 'package:firebase_3_5/utils/stores/pref.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(MyApp(isNotLoggedIn: await AppPref.getDeviceLoggedIn()));
}



class MyApp extends StatelessWidget {
  const MyApp({super.key, required this.isNotLoggedIn});

  final bool isNotLoggedIn;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: !isNotLoggedIn ? AuthPage() : App(),
    );
  }
}
