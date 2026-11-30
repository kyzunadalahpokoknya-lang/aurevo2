import 'package:flutter/material.dart';
import '../services/lyrics_service.dart';

class LyricsScreen extends StatefulWidget {
  const LyricsScreen({super.key});
  @override
  State<LyricsScreen> createState() => _LyricsScreenState();
}
class _LyricsScreenState extends State<LyricsScreen> {
  final query = TextEditingController();
  final service = LyricsService();
  LyricsResult? result;
  bool loading = false;
  String? error;

  Future<void> search() async {
    if (query.text.trim().isEmpty) return;
    setState(() { loading = true; error = null; result = null; });
    try {
      final matches = await service.search(query.text.trim());
      if (!mounted) return;
      setState(() {
        if (matches.isNotEmpty) result = matches.first;
        else error = 'No lyrics found for this track.';
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => error = e.toString().replaceFirst('Exception: ', ''));
    } finally { if (mounted) setState(() => loading = false); }
  }

  @override
  void dispose() { query.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('LYRICS')),
    body: Column(children: [
      Padding(padding: const EdgeInsets.all(18), child: TextField(
        controller: query, textInputAction: TextInputAction.search, onSubmitted: (_) => search(),
        decoration: InputDecoration(hintText: 'Track title or artist', prefixIcon: const Icon(Icons.lyrics_outlined), suffixIcon: IconButton(onPressed: search, icon: const Icon(Icons.search))),
      )),
      Expanded(child: loading ? const Center(child: CircularProgressIndicator(color: Colors.white)) :
        error != null ? Center(child: Padding(padding: const EdgeInsets.all(24), child: Text(error!, textAlign: TextAlign.center, style: const TextStyle(color: Colors.white60)))) :
        result == null ? const Center(child: Text('Search for a track to find its lyrics.', style: TextStyle(color: Colors.white54))) :
        ListView(padding: const EdgeInsets.fromLTRB(24, 10, 24, 30), children: [
          Text(result!.trackName, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
          const SizedBox(height: 5),
          Text(result!.artistName, style: const TextStyle(color: Colors.white54)),
          const SizedBox(height: 25),
          Text(result!.instrumental ? 'Instrumental track' : (result!.syncedLyrics ?? result!.plainLyrics ?? 'Lyrics are unavailable.'), style: const TextStyle(fontSize: 16, height: 1.8)),
        ]),
      ),
    ]),
  );
}
