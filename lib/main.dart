import 'package:flutter/material.dart';
import 'package:practice/screens/home_page.dart';
import 'package:practice/screens/login_page.dart';
import 'package:practice/screens/routes.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: MyRoute.homepage,
      debugShowCheckedModeBanner: false,
      routes: {
        MyRoute.loginpage: (context) => LoginPage(),
        MyRoute.homepage: (context) => HomePage(),
      },
    );
  }
}
