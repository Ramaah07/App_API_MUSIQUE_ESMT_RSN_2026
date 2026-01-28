class Music {
  final String title;
  final String artist;
  final String album;
  final String albumCover;

  Music({
    required this.title,
    required this.artist,
    required this.album,
    required this.albumCover,
  });

  factory Music.fromJson(Map<String, dynamic> json) {
    return Music(
      title: json['title'],
      artist: json['artist']['name'],
      album: json['album']['title'],
      albumCover: json['album']['cover_medium'],
    );
  }
}
