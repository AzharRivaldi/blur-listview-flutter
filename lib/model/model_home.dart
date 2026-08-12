class ModelHome {
  final String title;
  final String url;
  final String duration;

  ModelHome({
    required this.title,
    required this.url,
    required this.duration,
  });

  factory ModelHome.fromJson(Map<String, dynamic> json) {
    return ModelHome(
      title: json['author'] ?? 'Unknown',
      url: json['download_url'],
      duration: _randomDuration(),
    );
  }

  static String _randomDuration() {
    return "01:${(10 + (50)).toString()}:00";
  }
}
