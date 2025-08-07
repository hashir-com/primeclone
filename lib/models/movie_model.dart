class Movie {
  final int id;
  final String title;
  final String thumbnailUrl;
  final String videoUrl;
  final String description;
  final String genre;
  final double rating;
  final bool isTrending;
  final bool isRecommended;
  final bool isTopPick;
  bool isWatchlisted;
  final bool isPrime;

  Movie({
    required this.id,
    required this.title,
    required this.thumbnailUrl,
    required this.videoUrl,
    required this.description,
    required this.genre,
    required this.rating,
    required this.isTrending,
    required this.isRecommended,
    required this.isTopPick,
    this.isWatchlisted = false,
    required this.isPrime,
  });

  factory Movie.fromJson(Map<String, dynamic> json) {
    return Movie(
      id: json['id'],
      title: json['title'],
      thumbnailUrl: json['thumbnailUrl'],
      videoUrl: json['videoUrl'],
      description: json['description'],
      genre: json['genre'],
      rating: (json['rating'] as num).toDouble(),
      isTrending: json['isTrending'],
      isRecommended: json['isRecommended'],
      isTopPick: json['isTopPick'],
      isWatchlisted: json['isWatchlisted'] ?? false,
      isPrime: json['isPrime'],
    );
  }
}
