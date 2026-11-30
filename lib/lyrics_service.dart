import 'dart:convert';
import 'package:http/http.dart' as http;

class LyricsResult {
  final String trackName;
  final String artistName;
  final String? plainLyrics;
  final String? syncedLyrics;
  final bool instrumental;

  const LyricsResult({
    required this.trackName,
    required this.artistName,
    this.plainLyrics,
    this.syncedLyrics,
    required this.instrumental,
  });

  factory LyricsResult.fromJson(Map<String, dynamic> json) => LyricsResult(
    trackName: (json['trackName'] ?? json['name'] ?? 'Unknown track').toString(),
    artistName: (json['artistName'] ?? 'Unknown artist').toString(),
    plainLyrics: json['plainLyrics'] as String?,
    syncedLyrics: json['syncedLyrics'] as String?,
    instrumental: json['instrumental'] == true,
  );
}

class LyricsService {
  static const _base = 'https://lrclib.net';
  static const _headers = {
    'User-Agent': 'AUREVO/1.0 (https://aurevo.app)',
    'Accept': 'application/json',
  };

  Future<LyricsResult?> findLyrics({
    required String trackName,
    required String artistName,
  }) async {
    final uri = Uri.parse('$_base/api/get').replace(queryParameters: {
      'track_name': trackName,
      'artist_name': artistName,
    });
    final response = await http.get(uri, headers: _headers);
    if (response.statusCode == 404) return null;
    if (response.statusCode == 429) {
      throw Exception('LRCLIB rate limit. Please wait before searching again.');
    }
    if (response.statusCode != 200) {
      throw Exception('Lyrics service error (${response.statusCode}).');
    }
    return LyricsResult.fromJson(jsonDecode(response.body) as Map<String, dynamic>);
  }

  Future<List<LyricsResult>> search(String query) async {
    final uri = Uri.parse('$_base/api/search').replace(queryParameters: {'q': query});
    final response = await http.get(uri, headers: _headers);
    if (response.statusCode == 429) {
      throw Exception('LRCLIB rate limit. Please wait before searching again.');
    }
    if (response.statusCode != 200) {
      throw Exception('Lyrics service error (${response.statusCode}).');
    }
    final rows = jsonDecode(response.body) as List<dynamic>;
    return rows.map((e) => LyricsResult.fromJson(e as Map<String, dynamic>)).toList();
  }
}
