import 'package:flutter/material.dart';
import '../models/movie.dart';
import '../widgets/movie_card.dart';

class MoviesScreen extends StatelessWidget {
  final List<Movie> movies;
  final Set<String> favoriteIds;
  final void Function(Movie movie) onToggleFavorite;

  const MoviesScreen({
    super.key,
    required this.movies,
    required this.favoriteIds,
    required this.onToggleFavorite,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'Browse Movies',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
        actions: [IconButton(onPressed: () {}, icon: const Icon(Icons.search))],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          for (final m in movies)
            MovieCard(
              movie: m,
              showHeart: true,
              isFavorite: favoriteIds.contains(m.id),
              onHeartTap: () => onToggleFavorite(m),
            ),
        ],
      ),
    );
  }
}
