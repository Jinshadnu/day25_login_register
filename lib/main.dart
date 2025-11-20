import 'package:day25_login_register_ui/screens/home_screen.dart';
import 'package:day25_login_register_ui/screens/login_screen.dart';
import 'package:day25_login_register_ui/screens/registration_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/' : (_) => LoginScreen(),
        '/register' : (_) => RegistrationScreen(),
        '/home' : (_) => HomeScreen()
      },
    );
  }
}


