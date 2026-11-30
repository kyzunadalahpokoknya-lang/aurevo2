import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../services/auth_service.dart';
import '../widgets/liquid_glass_navbar.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;
    return Scaffold(
      body: SafeArea(child: Column(children: [
        const Padding(padding: EdgeInsets.fromLTRB(22, 24, 22, 22), child: Align(alignment: Alignment.centerLeft, child: Text('PROFILE', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, letterSpacing: 3)))),
        const SizedBox(height: 22),
        CircleAvatar(radius: 42, backgroundColor: const Color(0xFF292929), child: Text((user?.displayName?.isNotEmpty == true ? user!.displayName![0] : 'A').toUpperCase(), style: const TextStyle(fontSize: 30, color: Colors.white))),
        const SizedBox(height: 14),
        Text(user?.displayName ?? 'Guest listener', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),
        const SizedBox(height: 5),
        Text(user?.email ?? 'Sign in to sync your music library', style: const TextStyle(color: Colors.white54, fontSize: 12)),
        const SizedBox(height: 18),
        if (user == null)
          OutlinedButton(onPressed: () => Navigator.pushNamed(context, '/login'), child: const Text('SIGN IN / CREATE ACCOUNT'))
        else
          OutlinedButton(onPressed: () async {
            await AuthService().logout();
            if (context.mounted) Navigator.pushNamedAndRemoveUntil(context, '/', (_) => false);
          }, child: const Text('SIGN OUT')),
        const SizedBox(height: 30),
        const _Setting(Icons.equalizer, 'Audio settings'),
        const _Setting(Icons.notifications_none, 'Notifications'),
        const _Setting(Icons.privacy_tip_outlined, 'Privacy'),
        const _Setting(Icons.info_outline, 'About AUREVO'),
        const Spacer(),
        LiquidGlassNavbar(currentIndex: 3, onTap: (i) => _nav(context, i)),
      ])),
    );
  }
  static void _nav(BuildContext c, int i) {
    final routes = ['/home', '/search', '/library', '/profile'];
    if (i != 3) Navigator.pushReplacementNamed(c, routes[i]);
  }
}
class _Setting extends StatelessWidget {
  final IconData icon; final String title;
  const _Setting(this.icon, this.title);
  @override
  Widget build(BuildContext context) => ListTile(leading: Icon(icon, color: Colors.white70), title: Text(title), trailing: const Icon(Icons.chevron_right, color: Colors.white38));
}
