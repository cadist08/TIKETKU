import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';
import 'main.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  /* ================= LOGOUT ================= */
  Future<void> logout(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('isLogin');

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginPage()),
      (route) => false,
    );
  }

  /* ================= WHATSAPP ================= */
  Future<void> openWhatsApp() async {
    final Uri url = Uri.parse(
      'https://wa.me/6285124566408?text=Halo%20Admin'
    );

    await launchUrl(
      url,
      mode: LaunchMode.externalApplication,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        padding: EdgeInsets.zero,
        children: [
          _header(),
          const SizedBox(height: 20),
          _infoCard(),
          const SizedBox(height: 20),
          _menuSection(),
          const SizedBox(height: 24),
          _logoutButton(context),
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  /* ================= HEADER ================= */
  Widget _header() {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 48, 16, 32),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xff4A6CF7), Color(0xff9333EA)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(32),
          bottomRight: Radius.circular(32),
        ),
      ),
      child: Column(
        children: const [
          CircleAvatar(
            radius: 42,
            backgroundColor: Colors.white,
            child: Icon(Icons.person, size: 42, color: Colors.deepPurple),
          ),
          SizedBox(height: 12),
          Text(
            "ZAEN",
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 4),
          Text(
            "zaen@gmail.com",
            style: TextStyle(color: Colors.white70),
          ),
          SizedBox(height: 8),
          Chip(
            label: Text("Premium Member"),
            backgroundColor: Colors.white,
          ),
        ],
      ),
    );
  }

  /* ================= INFO ================= */
  Widget _infoCard() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Card(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _infoItem(Icons.confirmation_num, "Tickets", "12"),
              _infoItem(Icons.star, "Points", "240"),
              _infoItem(Icons.event, "Events", "6"),
            ],
          ),
        ),
      ),
    );
  }

  Widget _infoItem(IconData icon, String title, String value) {
    return Column(
      children: [
        Icon(icon, color: Colors.deepPurple),
        const SizedBox(height: 6),
        Text(
          value,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        Text(title, style: const TextStyle(color: Colors.grey)),
      ],
    );
  }

  /* ================= MENU ================= */
  Widget _menuSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          _menuItem(Icons.person_outline, "Edit Profile"),
          _menuItem(Icons.credit_card, "Payment Methods"),
          _menuItem(Icons.notifications_none, "Notifications"),
          _menuItem(Icons.lock_outline, "Security"),
          _menuItem(
            Icons.help_outline,
            "Help Center (WhatsApp)",
            onTap: openWhatsApp,
          ),
        ],
      ),
    );
  }

  Widget _menuItem(
    IconData icon,
    String title, {
    VoidCallback? onTap,
  }) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: ListTile(
        leading: Icon(icon, color: Colors.deepPurple),
        title: Text(title),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }

  /* ================= LOGOUT BUTTON ================= */
  Widget _logoutButton(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: ElevatedButton.icon(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.red.shade50,
          foregroundColor: Colors.red,
          elevation: 0,
          padding: const EdgeInsets.symmetric(vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        icon: const Icon(Icons.logout),
        label: const Text(
          "Logout",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        onPressed: () => logout(context),
      ),
    );
  }
}
