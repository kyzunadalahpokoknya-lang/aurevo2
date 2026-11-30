import 'package:flutter/material.dart';
import '../models/song.dart';
import '../screens/now_playing_screen.dart';

class SongTile extends StatelessWidget {
  final Song song;
  const SongTile({super.key, required this.song});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 3),
      leading: ClipRRect(
        borderRadius: BorderRadius.circular(9),
        child: song.thumbnail.isEmpty
          ? Container(width: 52, height: 52, color: Colors.white12, child: const Icon(Icons.music_note))
          : Image.network(song.thumbnail, width: 52, height: 52, fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(width: 52, height: 52, color: Colors.white12, child: const Icon(Icons.music_note))),
      ),
      title: Text(song.title, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
      subtitle: Text(song.channel, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(color: Colors.white54, fontSize: 11)),
      trailing: const Icon(Icons.more_horiz, color: Colors.white54),
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => NowPlayingScreen(song: song))),
    );
  }
}
