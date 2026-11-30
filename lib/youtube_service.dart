import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/song.dart';
import '../config/youtube_config.dart';

class YoutubeService {
  static const _apiKey = YoutubeConfig.apiKey;

  Future<List<Song>> search(String query) async {
    if (_apiKey.isEmpty) {
      throw Exception('YouTube API key belum diatur. Tambahkan YOUTUBE_API_KEY melalui --dart-define.');
    }
    final uri = Uri.https('www.googleapis.com', '/youtube/v3/search', {
      'part': 'snippet',
      'type': 'video',
      'videoCategoryId': '10',
      'maxResults': '20',
      'q': query,
      'key': _apiKey,
    });
    final response = await http.get(uri);
    if (response.statusCode != 200) {
      final body = jsonDecode(response.body);
      throw Exception(body['error']?['message'] ?? 'YouTube API request failed (${response.statusCode})');
    }
    final data = jsonDecode(response.body) as Map<String, dynamic>;
    final items = (data['items'] as List<dynamic>? ?? []);
    return items
        .map((item) => Song.fromYoutube(item as Map<String, dynamic>))
        .where((song) => song.id.isNotEmpty)
        .toList();
  }
}
