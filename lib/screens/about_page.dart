import 'package:flutter/material.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    final isDarkTheme = Theme.of(context).brightness == Brightness.dark;
    final primary = Theme.of(context).primaryColor;
    final textColor = isDarkTheme ? Colors.white : const Color(0xFF1B1B1B);
    final descColor = isDarkTheme ? Colors.grey.shade400 : Colors.grey.shade600;
    final cardColor = Theme.of(context).colorScheme.surface;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(title: const Text('About Us'), centerTitle: true),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
        children: [
          Center(
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: primary.withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.storefront_rounded,
                    size: 48,
                    color: primary,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  "Catalog App",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: textColor,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  "Version 1.0.0",
                  style: TextStyle(fontSize: 13, color: descColor),
                ),
              ],
            ),
          ),
          const SizedBox(height: 28),
          _sectionCard(
            cardColor: cardColor,
            isDarkTheme: isDarkTheme,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Who we are",
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: textColor,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  "Catalog App brings together the latest tech, gadgets and "
                  "everyday essentials in one simple, easy-to-browse "
                  "storefront. We're a small team passionate about making "
                  "online shopping fast, transparent, and enjoyable — "
                  "no clutter, no noise, just great products.",
                  style: TextStyle(
                    fontSize: 13.5,
                    height: 1.6,
                    color: descColor,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _statCard(
                  icon: Icons.inventory_2_outlined,
                  label: "Products",
                  value: "50+",
                  primary: primary,
                  textColor: textColor,
                  descColor: descColor,
                  cardColor: cardColor,
                  isDarkTheme: isDarkTheme,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _statCard(
                  icon: Icons.local_shipping_outlined,
                  label: "Fast Delivery",
                  value: "24-48h",
                  primary: primary,
                  textColor: textColor,
                  descColor: descColor,
                  cardColor: cardColor,
                  isDarkTheme: isDarkTheme,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _sectionCard(
            cardColor: cardColor,
            isDarkTheme: isDarkTheme,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.flag_rounded, color: primary, size: 18),
                    const SizedBox(width: 8),
                    Text(
                      "Our mission",
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: textColor,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  "To give everyone access to quality products at fair "
                  "prices, backed by dependable service and a shopping "
                  "experience that respects your time.",
                  style: TextStyle(
                    fontSize: 13.5,
                    height: 1.6,
                    color: descColor,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _sectionCard(
            cardColor: cardColor,
            isDarkTheme: isDarkTheme,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Follow us",
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: textColor,
                  ),
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    _socialIcon(Icons.language_rounded, primary),
                    const SizedBox(width: 12),
                    _socialIcon(Icons.camera_alt_outlined, primary),
                    const SizedBox(width: 12),
                    _socialIcon(Icons.alternate_email_rounded, primary),
                    const SizedBox(width: 12),
                    _socialIcon(Icons.facebook_rounded, primary),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          Center(
            child: Text(
              "Made with care 💚",
              style: TextStyle(fontSize: 12.5, color: descColor),
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionCard({
    required Widget child,
    required Color cardColor,
    required bool isDarkTheme,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: isDarkTheme
              ? Colors.white.withValues(alpha: 0.06)
              : Colors.black.withValues(alpha: 0.04),
        ),
      ),
      child: child,
    );
  }

  Widget _statCard({
    required IconData icon,
    required String label,
    required String value,
    required Color primary,
    required Color textColor,
    required Color descColor,
    required Color cardColor,
    required bool isDarkTheme,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: isDarkTheme
              ? Colors.white.withValues(alpha: 0.06)
              : Colors.black.withValues(alpha: 0.04),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: primary, size: 22),
          const SizedBox(height: 10),
          Text(
            value,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: textColor,
            ),
          ),
          const SizedBox(height: 2),
          Text(label, style: TextStyle(fontSize: 12, color: descColor)),
        ],
      ),
    );
  }

  Widget _socialIcon(IconData icon, Color primary) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: primary.withValues(alpha: 0.1),
        shape: BoxShape.circle,
      ),
      child: Icon(icon, color: primary, size: 20),
    );
  }
}
