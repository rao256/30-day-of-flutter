import 'package:flutter/material.dart';
import 'package:practice/screens/home_page.dart';
import 'package:practice/screens/login_page.dart';
import 'package:practice/screens/routes.dart';
import 'package:practice/widgets/themes.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  // *day 11 we learn about context
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      themeMode: ThemeMode.system,
      theme: MyThemes.lightTheme(context),
      darkTheme: MyThemes.darkTheme(context),
      initialRoute: MyRoute.loginpage,
      debugShowCheckedModeBanner: false,
      routes: {
        MyRoute.loginpage: (context) => LoginPage(),
        MyRoute.homepage: (context) => HomePage(),
      },
    );
  }
}
