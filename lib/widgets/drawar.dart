import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Mydrawar extends StatelessWidget {
  final TextStyle textStyle = const TextStyle(
    color: Colors.white,
    fontSize: 16,
  );
  final Color iconColor = Colors.white;

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: const Color(0xFF004D40),
      width: 260,
      elevation: 100,
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          const UserAccountsDrawerHeader(
            decoration: BoxDecoration(color: Color(0xFF004D40)),
            accountName: Padding(
              padding: EdgeInsets.only(top: 10),
              child: Text(
                "Hi Rao",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
            ),
            accountEmail: Padding(
              padding: EdgeInsets.only(bottom: 0),
              child: Text("rao@gmail.com"),
            ),
            currentAccountPicture: Padding(
              padding: EdgeInsets.all(0),
              child: CircleAvatar(
                backgroundImage: AssetImage("assets/images/login.png"),
              ),
            ),
          ),

          ListTile(
            leading: Icon(CupertinoIcons.home, color: iconColor),
            title: Text('Home', style: textStyle),
            onTap: () {},
          ),
          ListTile(
            leading: Icon(CupertinoIcons.square_grid_2x2, color: iconColor),
            title: Text('Categories', style: textStyle),
            onTap: () {},
          ),
          ListTile(
            leading: Icon(CupertinoIcons.sparkles, color: iconColor),
            title: Text('New Arrivals', style: textStyle),
            onTap: () {},
          ),

          const Divider(color: Colors.white24, thickness: 1),
          ListTile(
            leading: Icon(CupertinoIcons.cart, color: iconColor),
            title: Text('My Cart', style: textStyle),
            onTap: () {},
          ),
          ListTile(
            leading: Icon(CupertinoIcons.bag, color: iconColor),
            title: Text('My Orders', style: textStyle),
            onTap: () {},
          ),
          ListTile(
            leading: Icon(CupertinoIcons.heart, color: iconColor),
            title: Text('Wishlist', style: textStyle),
            onTap: () {},
          ),

          const Divider(color: Colors.white24, thickness: 1),
          ListTile(
            leading: Icon(CupertinoIcons.info_circle, color: iconColor),
            title: Text('About Us', style: textStyle),
            onTap: () {},
          ),
          ListTile(
            leading: Icon(CupertinoIcons.phone, color: iconColor),
            title: Text('Contact Support', style: textStyle),
            onTap: () {},
          ),

          const Divider(color: Colors.white24, thickness: 1),
          ListTile(
            leading: Icon(CupertinoIcons.settings, color: iconColor),
            title: Text('Settings', style: textStyle),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.redAccent),
            title: const Text(
              'Logout',
              style: TextStyle(color: Colors.redAccent, fontSize: 16),
            ),
            onTap: () {},
          ),

          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
