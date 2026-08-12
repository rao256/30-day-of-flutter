import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:practice/screens/routes.dart';

class Mydrawar extends StatefulWidget {
  const Mydrawar({super.key});

  @override
  State<Mydrawar> createState() => _MydrawarState();
}

class _MydrawarState extends State<Mydrawar> {
  String selected = 'Home';

  static const Color bgColor = Color(0xFF004D40);
  static const Color accentColor = Color(0xFF26A69A);
  final Color iconColor = Colors.white;

  final TextStyle textStyle = const TextStyle(
    color: Colors.white,
    fontSize: 15.5,
    fontWeight: FontWeight.w500,
  );

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: bgColor,
      width: 270,
      elevation: 6,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.horizontal(right: Radius.circular(24)),
      ),
      child: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(3),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: accentColor, width: 2),
                    ),
                    child: const CircleAvatar(
                      radius: 30,
                      backgroundImage: AssetImage("assets/images/login.png"),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Hi Rao",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 19,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          "rao@gmail.com",
                          style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.7),
                            fontSize: 12.5,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            Divider(
              color: Colors.white.withValues(alpha: 0.12),
              thickness: 1,
              height: 1,
              indent: 20,
              endIndent: 20,
            ),

            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(vertical: 10),
                children: [
                  _drawerTile(
                    icon: CupertinoIcons.home,
                    label: 'Home',
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.pushNamed(context, MyRoute.homepage);
                    },
                  ),
                  _drawerTile(
                    icon: CupertinoIcons.square_grid_2x2,
                    label: 'Categories',
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.pushNamed(context, MyRoute.catagoriespage);
                    },
                  ),
                  _drawerTile(
                    icon: CupertinoIcons.sparkles,
                    label: 'New Arrivals',
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.pushNamed(context, MyRoute.newarrivalspage);
                    },
                  ),

                  _sectionDivider(),

                  _drawerTile(
                    icon: CupertinoIcons.cart,
                    label: 'My Cart',
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.pushNamed(context, MyRoute.cartpage);
                    },
                  ),
                  _drawerTile(
                    icon: CupertinoIcons.bag,
                    label: 'My Orders',
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.pushNamed(context, MyRoute.orderpage);
                    },
                  ),
                  _drawerTile(
                    icon: CupertinoIcons.heart,
                    label: 'Wishlist',
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.pushNamed(context, MyRoute.favpage);
                    },
                  ),

                  _sectionDivider(),

                  _drawerTile(
                    icon: CupertinoIcons.info_circle,
                    label: 'About Us',
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.pushNamed(context, MyRoute.aboutpage);
                    },
                  ),
                  _drawerTile(
                    icon: CupertinoIcons.phone,
                    label: 'Contact Support',
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.pushNamed(context, MyRoute.contactpage);
                    },
                  ),

                  _sectionDivider(),

                  _drawerTile(
                    icon: CupertinoIcons.settings,
                    label: 'Settings',
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.pushNamed(context, MyRoute.settingpage);
                    },
                  ),
                ],
              ),
            ),

            Divider(
              color: Colors.white.withValues(alpha: 0.12),
              thickness: 1,
              height: 1,
              indent: 20,
              endIndent: 20,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  borderRadius: BorderRadius.circular(14),
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.pushNamed(context, MyRoute.loginpage);
                  },
                  child: const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                    child: Row(
                      children: [
                        Icon(
                          Icons.logout_rounded,
                          color: Colors.redAccent,
                          size: 22,
                        ),
                        SizedBox(width: 16),
                        Text(
                          'Logout',
                          style: TextStyle(
                            color: Colors.redAccent,
                            fontSize: 15.5,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 14, top: 2),
              child: Text(
                "v1.0.0",
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.35),
                  fontSize: 11,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _drawerTile({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    final bool isSelected = selected == label;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 3),
      child: Material(
        color: isSelected
            ? accentColor.withValues(alpha: 0.18)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(14),
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: () {
            setState(() {
              selected = label;
            });
            onTap();
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            child: Row(
              children: [
                Icon(
                  icon,
                  color: isSelected ? accentColor : iconColor,
                  size: 21,
                ),
                const SizedBox(width: 16),
                Text(
                  label,
                  style: textStyle.copyWith(
                    color: isSelected ? accentColor : Colors.white,
                    fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                  ),
                ),
                if (isSelected) ...[
                  const Spacer(),
                  Container(
                    width: 6,
                    height: 6,
                    decoration: BoxDecoration(
                      color: accentColor,
                      shape: BoxShape.circle,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _sectionDivider() => Divider(
    color: Colors.white.withValues(alpha: 0.1),
    thickness: 1,
    height: 22,
    indent: 20,
    endIndent: 20,
  );
}
