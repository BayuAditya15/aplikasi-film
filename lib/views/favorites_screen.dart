import 'package:flutter/material.dart';
import '../models/movie.dart';
import '../widgets/movie_card.dart';

class FavoritesScreen extends StatelessWidget {
  final List<Movie> favorites;
  final void Function(Movie movie) onToggleFavorite;

  const FavoritesScreen({
    super.key,
    required this.favorites,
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
          'Favorites',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
      ),
      body: favorites.isEmpty
          ? const Center(
              child: Text(
                'Belum ada favorit 😅',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
            )
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                for (final m in favorites)
                  MovieCard(
                    movie: m,
                    showHeart: true,
                    isFavorite: true,
                    onHeartTap: () => onToggleFavorite(m),
                  ),
              ],
            ),
    );
  }
}
