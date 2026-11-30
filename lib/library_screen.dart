import 'package:flutter/material.dart';
import '../widgets/liquid_glass_navbar.dart';

class LibraryScreen extends StatelessWidget {
  const LibraryScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(child: Column(children: [
      const Padding(padding: EdgeInsets.fromLTRB(22, 24, 22, 20), child: Align(alignment: Alignment.centerLeft, child: Text('YOUR LIBRARY', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, letterSpacing: 2)))),
      Expanded(child: ListView(children: const [
        _LibraryItem(Icons.favorite_border, 'Liked songs', 'Your favorite tracks'),
        _LibraryItem(Icons.queue_music, 'Playlists', 'Your personal collections'),
        _LibraryItem(Icons.album_outlined, 'Albums', 'Saved albums'),
        _LibraryItem(Icons.history, 'Listening history', 'Recently played music'),
        _LibraryItem(Icons.download_outlined, 'Downloads', 'Available offline'),
      ])),
      LiquidGlassNavbar(currentIndex: 2, onTap: (i) => _nav(context, i)),
    ])),
  );
  static void _nav(BuildContext c, int i) {
    final routes = ['/home', '/search', '/library', '/profile'];
    if (i != 2) Navigator.pushReplacementNamed(c, routes[i]);
  }
}
class _LibraryItem extends StatelessWidget {
  final IconData icon; final String title; final String subtitle;
  const _LibraryItem(this.icon, this.title, this.subtitle);
  @override
  Widget build(BuildContext context) => ListTile(
    contentPadding: const EdgeInsets.symmetric(horizontal: 22, vertical: 8),
    leading: Container(width: 48, height: 48, decoration: BoxDecoration(color: Colors.white10, borderRadius: BorderRadius.circular(14)), child: Icon(icon)),
    title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
    subtitle: Text(subtitle, style: const TextStyle(color: Colors.white54)),
    trailing: const Icon(Icons.chevron_right, color: Colors.white38),
  );
}
