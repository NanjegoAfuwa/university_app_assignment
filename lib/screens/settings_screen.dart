import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  Widget sectionTitle(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: Colors.grey,
        ),
      ),
    );
  }

  Widget tile({
    required IconData icon,
    required String title,
    String? subtitle,
    VoidCallback? onTap,
  }) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: Colors.indigo.withOpacity(0.1),
        child: Icon(icon, color: Colors.indigo),
      ),
      title: Text(title),
      subtitle: subtitle != null ? Text(subtitle) : null,
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: onTap,
    );
  }

  Widget card(List<Widget> children) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade200,
            blurRadius: 8,
          )
        ],
      ),
      child: Column(children: children),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      appBar: AppBar(
        title: const Text("Settings"),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            sectionTitle("Account"),

            card([
              tile(
                icon: Icons.person,
                title: "Profile",
                subtitle: "View and edit your details",
              ),
              tile(
                icon: Icons.lock,
                title: "Change Password",
                subtitle: "Update your password",
              ),
            ]),

            sectionTitle("Preferences"),

            card([
              tile(
                icon: Icons.notifications,
                title: "Notifications",
                subtitle: "Manage alerts and updates",
              ),
              tile(
                icon: Icons.color_lens,
                title: "Appearance",
                subtitle: "Light / Dark mode",
              ),
            ]),

            sectionTitle("More"),

            card([
              tile(
                icon: Icons.info,
                title: "About",
                subtitle: "App information",
              ),
              tile(
                icon: Icons.help,
                title: "Help & Support",
                subtitle: "Get assistance",
              ),
            ]),
          ],
        ),
      ),
    );
  }
}