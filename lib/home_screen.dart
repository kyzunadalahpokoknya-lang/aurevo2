import 'package:flutter/material.dart';
import '../widgets/app_header.dart';
import '../widgets/liquid_glass_navbar.dart';
import '../widgets/dynamic_island.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(child: Column(children: [
      const AppHeader(title: 'AUREVO', subtitle: 'YOUR PERSONAL SOUNDSPACE'),
      Expanded(child: ListView(padding: const EdgeInsets.only(bottom: 16), children: [
        const Padding(padding: EdgeInsets.fromLTRB(22, 12, 22, 4), child: Text('hello there,', style: TextStyle(color: Colors.white54, fontSize: 22))),
        const Padding(padding: EdgeInsets.symmetric(horizontal: 22), child: Text('listener.', style: TextStyle(fontSize: 42, fontWeight: FontWeight.w800, height: 1))),
        const Padding(padding: EdgeInsets.fromLTRB(22, 10, 22, 22), child: Text('Find the sound that feels like you.', style: TextStyle(color: Colors.white60))),
        const AurevoDynamicIsland(),
        const SizedBox(height: 28),
        Padding(padding: const EdgeInsets.symmetric(horizontal: 22), child: Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(color: const Color(0xFF1B1B1B), borderRadius: BorderRadius.circular(24), border: Border.all(color: Colors.white10)),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Text('DISCOVER SOMETHING NEW', style: TextStyle(color: Colors.white54, letterSpacing: 1.5, fontSize: 10)),
            const SizedBox(height: 10),
            const Text('Your next\nfavorite track.', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800, height: 1.1)),
            const SizedBox(height: 18),
            FilledButton.icon(onPressed: () => Navigator.pushNamed(context, '/search'), icon: const Icon(Icons.search), label: const Text('Explore music'), style: FilledButton.styleFrom(backgroundColor: Colors.white, foregroundColor: Colors.black)),
          ]),
        )),
        const SizedBox(height: 28),
        const Padding(padding: EdgeInsets.symmetric(horizontal: 22), child: Text('QUICK ACCESS', style: TextStyle(fontWeight: FontWeight.w700, letterSpacing: 1.5))),
        const SizedBox(height: 14),
        SizedBox(height: 86, child: ListView(scrollDirection: Axis.horizontal, padding: const EdgeInsets.symmetric(horizontal: 18), children: [
          _quick(context, Icons.favorite_border, 'Liked songs'),
          _quick(context, Icons.history, 'Recently played'),
          _quick(context, Icons.download_outlined, 'Downloads'),
        ])),
        const SizedBox(height: 24),
        const Padding(padding: EdgeInsets.symmetric(horizontal: 22), child: Text('MADE FOR YOUR MOMENTS', style: TextStyle(fontWeight: FontWeight.w700, letterSpacing: 1.5))),
        const SizedBox(height: 12),
        SizedBox(height: 145, child: ListView(scrollDirection: Axis.horizontal, padding: const EdgeInsets.symmetric(horizontal: 18), children: const [
          _MoodCard(title: 'slow mornings', icon: Icons.wb_twilight),
          _MoodCard(title: 'late night', icon: Icons.nightlight_round),
          _MoodCard(title: 'deep focus', icon: Icons.headphones),
        ])),
      ])),
      LiquidGlassNavbar(currentIndex: 0, onTap: (i) => _navigate(context, i)),
    ])),
  );

  static Widget _quick(BuildContext context, IconData icon, String title) => GestureDetector(
    onTap: () => Navigator.pushNamed(context, '/library'),
    child: Container(width: 145, margin: const EdgeInsets.symmetric(horizontal: 4), padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: const Color(0xFF191919), borderRadius: BorderRadius.circular(18)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        Icon(icon, color: Colors.white70), Text(title, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
      ]),
    ),
  );

  static void _navigate(BuildContext context, int i) {
    final routes = ['/home', '/search', '/library', '/profile'];
    if (i != 0) Navigator.pushReplacementNamed(context, routes[i]);
  }
}

class _MoodCard extends StatelessWidget {
  final String title; final IconData icon;
  const _MoodCard({required this.title, required this.icon});
  @override
  Widget build(BuildContext context) => Container(
    width: 145, margin: const EdgeInsets.symmetric(horizontal: 4), padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(gradient: const LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Color(0xFF3A3A3A), Color(0xFF151515)]), borderRadius: BorderRadius.circular(20)),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
      Icon(icon, size: 28), Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
    ]),
  );
}
