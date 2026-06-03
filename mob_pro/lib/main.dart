import 'package:flutter/material.dart';
//import 'package:go_pharma/moduls/2_login/login_screen.dart';
import 'moduls/1_welcome/welcomescreen.dart';
import 'moduls/user/user_preferences.dart';
//import 'moduls/1_welcome/welcomescreen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await LikedPharmacies.instance.loadLikedPharmacies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Gopharma',
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.system,
      home: Welcomscreen(),
    );
  }
}
