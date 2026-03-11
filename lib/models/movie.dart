class Movie {
  final String id;
  final String title;
  final String genre;
  final double rating; // misal 8.7 / 10
  final String posterUrl;

  const Movie({
    required this.id,
    required this.title,
    required this.genre,
    required this.rating,
    required this.posterUrl,
  });
}
