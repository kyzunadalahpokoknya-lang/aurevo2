import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/song.dart';

class NowPlayingScreen extends StatelessWidget {
  final Song? song;
  const NowPlayingScreen({super.key, this.song});

  @override
  Widget build(BuildContext context) {
    final current = song;
    return Scaffold(
      appBar: AppBar(title: const Text('NOW PLAYING')),
      body: Padding(padding: const EdgeInsets.all(24), child: Column(
        children: [
          const Spacer(),
          ClipRRect(borderRadius: BorderRadius.circular(24), child: current?.thumbnail.isNotEmpty == true
            ? Image.network(current!.thumbnail, width: 280, height: 280, fit: BoxFit.cover)
            : Container(width: 280, height: 280, color: const Color(0xFF222222), child: const Icon(Icons.music_note, size: 100))),
          const SizedBox(height: 28),
          Text(current?.title ?? 'No track selected', textAlign: TextAlign.center, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
          const SizedBox(height: 8),
          Text(current?.channel ?? 'Choose a track from Search', style: const TextStyle(color: Colors.white54)),
          const SizedBox(height: 34),
          const Text('YouTube playback opens in the official YouTube app or browser.', textAlign: TextAlign.center, style: TextStyle(color: Colors.white38, fontSize: 11)),
          const SizedBox(height: 14),
          SizedBox(width: double.infinity, child: ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.white, foregroundColor: Colors.black, padding: const EdgeInsets.all(17)),
            onPressed: current == null ? null : () => launchUrl(Uri.parse('https://www.youtube.com/watch?v=${current.id}'), mode: LaunchMode.externalApplication),
            child: const Text('OPEN IN YOUTUBE'),
          )),
          TextButton(onPressed: () => Navigator.pushNamed(context, '/lyrics'), child: const Text('Open lyrics')),
          const Spacer(),
        ],
      )),
    );
  }
}
