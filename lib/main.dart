import 'package:first_app1/firebase_options.dart';
import 'package:first_app1/first_page.dart';
import 'package:first_app1/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/services.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform
  );
  SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
          statusBarColor: Colors.red,
        systemNavigationBarColor: Colors.red,
      ));
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  ThemeMode _themeMode = ThemeMode.system;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(),
      darkTheme: ThemeData.dark(),
      //themeMode: ThemeMode.system,
      debugShowCheckedModeBanner: false,
      home: SplashScreen(),//FirstPage(),
    );
  }
  void changeTheme(ThemeMode themeMode){
    setState(() {
      _themeMode = themeMode;
    });
  }
}

