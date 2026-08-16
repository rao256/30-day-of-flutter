import 'package:flutter/material.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool darkMode = false;
  bool pushNotifications = true;
  bool emailNotifications = true;
  bool locationAccess = false;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final isDarkTheme = Theme.of(context).brightness == Brightness.dark;
    final primary = Theme.of(context).primaryColor;
    final textColor = isDarkTheme ? Colors.white : const Color(0xFF1B1B1B);
    final descColor = isDarkTheme ? Colors.grey.shade400 : Colors.grey.shade600;
    final cardColor = Theme.of(context).colorScheme.surface;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(title: const Text('Settings'), centerTitle: true),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
        children: [
          _sectionLabel("Appearance", descColor),
          _settingsCard(
            cardColor: cardColor,
            isDarkTheme: isDarkTheme,
            children: [
              _switchTile(
                icon: Icons.dark_mode_rounded,
                title: "Dark mode",
                subtitle: "Switch between light and dark theme",
                value: isDarkTheme,
                primary: primary,
                textColor: textColor,
                descColor: descColor,
                onChanged: (val) {
                  setState(() => darkMode = val);
                  // TODO: wire to your ThemeNotifier/Provider to actually
                  // switch MyThemes.lightTheme / MyThemes.darkTheme
                },
              ),
            ],
          ),
          const SizedBox(height: 22),

          _sectionLabel("Notifications", descColor),
          _settingsCard(
            cardColor: cardColor,
            isDarkTheme: isDarkTheme,
            children: [
              _switchTile(
                icon: Icons.notifications_active_rounded,
                title: "Push notifications",
                subtitle: "Order updates and offers",
                value: pushNotifications,
                primary: primary,
                textColor: textColor,
                descColor: descColor,
                onChanged: (val) => setState(() => pushNotifications = val),
              ),
              _divider(isDarkTheme),
              _switchTile(
                icon: Icons.mail_outline_rounded,
                title: "Email notifications",
                subtitle: "Receipts and newsletters",
                value: emailNotifications,
                primary: primary,
                textColor: textColor,
                descColor: descColor,
                onChanged: (val) => setState(() => emailNotifications = val),
              ),
            ],
          ),
          const SizedBox(height: 22),

          _sectionLabel("Account", descColor),
          _settingsCard(
            cardColor: cardColor,
            isDarkTheme: isDarkTheme,
            children: [
              _navTile(
                icon: Icons.person_outline_rounded,
                title: "Edit profile",
                primary: primary,
                textColor: textColor,
                descColor: descColor,
                onTap: () {},
              ),
              _divider(isDarkTheme),
              _navTile(
                icon: Icons.lock_outline_rounded,
                title: "Change password",
                primary: primary,
                textColor: textColor,
                descColor: descColor,
                onTap: () {},
              ),
              _divider(isDarkTheme),
              _switchTile(
                icon: Icons.location_on_outlined,
                title: "Location access",
                subtitle: "Used for delivery estimates",
                value: locationAccess,
                primary: primary,
                textColor: textColor,
                descColor: descColor,
                onChanged: (val) => setState(() => locationAccess = val),
              ),
            ],
          ),
          const SizedBox(height: 22),

          _sectionLabel("Preferences", descColor),
          _settingsCard(
            cardColor: cardColor,
            isDarkTheme: isDarkTheme,
            children: [
              _navTile(
                icon: Icons.language_rounded,
                title: "Language",
                trailingText: "English",
                primary: primary,
                textColor: textColor,
                descColor: descColor,
                onTap: () {},
              ),
              _divider(isDarkTheme),
              _navTile(
                icon: Icons.attach_money_rounded,
                title: "Currency",
                trailingText: "USD",
                primary: primary,
                textColor: textColor,
                descColor: descColor,
                onTap: () {},
              ),
            ],
          ),
          const SizedBox(height: 22),

          _sectionLabel("Support & Legal", descColor),
          _settingsCard(
            cardColor: cardColor,
            isDarkTheme: isDarkTheme,
            children: [
              _navTile(
                icon: Icons.help_outline_rounded,
                title: "Help center",
                primary: primary,
                textColor: textColor,
                descColor: descColor,
                onTap: () {},
              ),
              _divider(isDarkTheme),
              _navTile(
                icon: Icons.privacy_tip_outlined,
                title: "Privacy policy",
                primary: primary,
                textColor: textColor,
                descColor: descColor,
                onTap: () {},
              ),
              _divider(isDarkTheme),
              _navTile(
                icon: Icons.description_outlined,
                title: "Terms of service",
                primary: primary,
                textColor: textColor,
                descColor: descColor,
                onTap: () {},
              ),
            ],
          ),
          const SizedBox(height: 22),
          _settingsCard(
            cardColor: cardColor,
            isDarkTheme: isDarkTheme,
            children: [
              _navTile(
                icon: Icons.logout_rounded,
                title: "Log out",
                primary: Colors.redAccent,
                textColor: Colors.redAccent,
                descColor: descColor,
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Logged out"),
                      behavior: SnackBarBehavior.floating,
                    ),
                  );
                },
              ),
            ],
          ),
          const SizedBox(height: 24),

          Center(
            child: Text(
              "Version 1.0.0",
              style: TextStyle(fontSize: 12, color: descColor),
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionLabel(String text, Color descColor) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10, left: 4),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 12.5,
          fontWeight: FontWeight.w700,
          color: descColor,
          letterSpacing: 0.4,
        ),
      ),
    );
  }

  Widget _settingsCard({
    required List<Widget> children,
    required Color cardColor,
    required bool isDarkTheme,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: isDarkTheme
              ? Colors.white.withValues(alpha: 0.06)
              : Colors.black.withValues(alpha: 0.04),
        ),
      ),
      child: Column(children: children),
    );
  }

  Widget _divider(bool isDarkTheme) {
    return Divider(
      height: 1,
      thickness: 1,
      indent: 56,
      color: isDarkTheme
          ? Colors.white.withValues(alpha: 0.06)
          : Colors.black.withValues(alpha: 0.05),
    );
  }

  Widget _switchTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool value,
    required Color primary,
    required Color textColor,
    required Color descColor,
    required ValueChanged<bool> onChanged,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      child: Row(
        children: [
          Icon(icon, color: primary, size: 20),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                    color: textColor,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: TextStyle(fontSize: 12, color: descColor),
                ),
              ],
            ),
          ),
          Switch(value: value, activeColor: primary, onChanged: onChanged),
        ],
      ),
    );
  }

  Widget _navTile({
    required IconData icon,
    required String title,
    required Color primary,
    required Color textColor,
    required Color descColor,
    required VoidCallback onTap,
    String? trailingText,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
          child: Row(
            children: [
              Icon(icon, color: primary, size: 20),
              const SizedBox(width: 16),
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                    color: textColor,
                  ),
                ),
              ),
              if (trailingText != null)
                Padding(
                  padding: const EdgeInsets.only(right: 6),
                  child: Text(
                    trailingText,
                    style: TextStyle(fontSize: 13, color: descColor),
                  ),
                ),
              Icon(Icons.chevron_right_rounded, color: descColor, size: 20),
            ],
          ),
        ),
      ),
    );
  }
}
