class Song {
  final String id;
  final String title;
  final String channel;
  final String thumbnail;
  final String description;

  const Song({
    required this.id,
    required this.title,
    required this.channel,
    required this.thumbnail,
    this.description = '',
  });

  factory Song.fromYoutube(Map<String, dynamic> json) {
    final snippet = (json['snippet'] as Map<String, dynamic>?) ?? {};
    final thumbs = (snippet['thumbnails'] as Map<String, dynamic>?) ?? {};
    final image = (thumbs['high'] ?? thumbs['medium'] ?? thumbs['default'])
        as Map<String, dynamic>?;
    final idJson = (json['id'] as Map<String, dynamic>?) ?? {};
    return Song(
      id: (idJson['videoId'] ?? '').toString(),
      title: (snippet['title'] ?? 'Untitled').toString(),
      channel: (snippet['channelTitle'] ?? 'Unknown artist').toString(),
      thumbnail: (image?['url'] ?? '').toString(),
      description: (snippet['description'] ?? '').toString(),
    );
  }
}
