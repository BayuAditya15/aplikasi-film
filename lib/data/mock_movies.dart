import '../models/movie.dart';

class MockMovies {
  static const movies = <Movie>[
    Movie(
      id: 'm1',
      title: 'Interstellar',
      genre: 'Sci-Fi • Adventure',
      rating: 8.7,
      posterUrl:
          'assets/images/interstellar.png', 
    ),
    Movie(
      id: 'm2',
      title: 'Parasite',
      genre: 'Drama • Thriller',
      rating: 8.6,
      posterUrl:
          'assets/images/parasite.png',
    ),
    Movie(
      id: 'm3',
      title: 'Inception',
      genre: 'Action • Sci-Fi',
      rating: 8.8,
      posterUrl:
          'assets/images/inception.png',
    ),
    Movie(
      id: 'm4',
      title: 'The Dark Knight',
      genre: 'Action • Crime',
      rating: 9.0,
      posterUrl: 'assets/images/darkknight.png',
    ),
    Movie(
      id: 'm5',
      title: 'Toy Story',
      genre: 'Animation',
      rating: 8.3,
      posterUrl:
          'assets/images/toystory.png',
    ),
    Movie(
      id: 'm6',
      title: 'Avengers: Endgame',
      genre: 'Action • Adventure',
      rating: 8.4,
      posterUrl:
          'assets/images/avengers.png',
    ),
  ];

  static List<Movie> get featured => movies.take(4).toList();
  static List<Movie> get continueWatching => movies.skip(2).take(2).toList();
}
