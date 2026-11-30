import 'package:flutter/material.dart';
import '../services/youtube_service.dart';
import '../models/song.dart';
import '../widgets/song_tile.dart';
import '../widgets/liquid_glass_navbar.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});
  @override
  State<SearchScreen> createState() => _SearchScreenState();
}
class _SearchScreenState extends State<SearchScreen> {
  final controller = TextEditingController();
  final service = YoutubeService();
  List<Song> songs = [];
  bool loading = false;
  String? error;

  Future<void> search() async {
    final query = controller.text.trim();
    if (query.isEmpty) return;
    setState(() { loading = true; error = null; });
    try {
      final result = await service.search(query);
      if (!mounted) return;
      setState(() => songs = result);
    } catch (e) {
      if (!mounted) return;
      setState(() => error = e.toString().replaceFirst('Exception: ', ''));
    } finally {
      if (mounted) setState(() => loading = false);
    }
  }
  @override
  void dispose() { controller.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(child: Column(children: [
      Padding(padding: const EdgeInsets.fromLTRB(20, 18, 20, 12), child: Row(children: [
        const Expanded(child: Text('SEARCH', style: TextStyle(fontSize: 19, fontWeight: FontWeight.w800, letterSpacing: 3))),
        IconButton(onPressed: () => Navigator.pushNamed(context, '/profile'), icon: const Icon(Icons.person_outline)),
      ])),
      Padding(padding: const EdgeInsets.symmetric(horizontal: 18), child: TextField(
        controller: controller, textInputAction: TextInputAction.search, onSubmitted: (_) => search(),
        decoration: InputDecoration(hintText: 'Songs, artists, videos...', prefixIcon: const Icon(Icons.search), suffixIcon: IconButton(onPressed: search, icon: const Icon(Icons.arrow_forward))),
      )),
      const SizedBox(height: 12),
      Expanded(child: loading ? const Center(child: CircularProgressIndicator(color: Colors.white)) :
        error != null ? Center(child: Padding(padding: const EdgeInsets.all(24), child: Text(error!, textAlign: TextAlign.center, style: const TextStyle(color: Colors.white70)))) :
        songs.isEmpty ? const Center(child: Padding(padding: EdgeInsets.all(30), child: Text('Search YouTube music videos to discover tracks.', textAlign: TextAlign.center, style: TextStyle(color: Colors.white54)))) :
        ListView.builder(itemCount: songs.length, itemBuilder: (_, i) => SongTile(song: songs[i]))),
      LiquidGlassNavbar(currentIndex: 1, onTap: (i) => _navigate(context, i)),
    ])),
  );
  void _navigate(BuildContext context, int i) {
    final routes = ['/home', '/search', '/library', '/profile'];
    if (i != 1) Navigator.pushReplacementNamed(context, routes[i]);
  }
}
