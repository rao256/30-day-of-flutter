import 'package:flutter/material.dart';
import 'package:practice/products/products.dart';
import 'package:practice/screens/about_page.dart';
import 'package:practice/screens/cart_page.dart';
import 'package:practice/screens/catagory.dart';
import 'package:practice/screens/contact_page.dart';
import 'package:practice/screens/deatil.dart';
import 'package:practice/screens/fav.dart';
import 'package:practice/screens/home_page.dart';
import 'package:practice/screens/login_page.dart';
import 'package:practice/screens/routes.dart';
import 'package:practice/screens/setting.dart';
import 'package:practice/widgets/themes.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      themeMode: ThemeMode.system,
      theme: MyThemes.lightTheme(context),
      darkTheme: MyThemes.darkTheme(context),
      initialRoute: MyRoute.homepage,
      debugShowCheckedModeBanner: false,
      routes: {
        MyRoute.loginpage: (context) => LoginPage(),
        MyRoute.homepage: (context) => HomePage(),
        MyRoute.favpage: (context) => FavPage(),
        MyRoute.detailpage: (context) {
          final item = ModalRoute.of(context)!.settings.arguments as Item;
          return DetailPage(item: item);
        },
        MyRoute.cartpage: (context) => Cartpage(),
        MyRoute.aboutpage: (context) => AboutPage(),
        MyRoute.contactpage: (context) => ContactSupportPage(),
        MyRoute.settingpage: (context) => SettingsPage(),
        MyRoute.catagoriespage: (context) => CategoryPage(),
      },
    );
  }
}
