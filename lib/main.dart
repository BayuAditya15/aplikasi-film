import 'package:flutter/material.dart';

import 'data/mock_movies.dart';
import 'models/movie.dart';
import 'views/favorites_screen.dart';
import 'views/home_screen.dart';
import 'views/movies_screen.dart';
import 'views/profile_screen.dart';

void main() {
  runApp(const MovieCatalogApp());
}

class MovieCatalogApp extends StatelessWidget {
  const MovieCatalogApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Movie Catalog',
      theme: ThemeData(useMaterial3: true, fontFamily: 'Roboto'),
      home: const MainShell(),
    );
  }
}

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;

  // Simulasi state favorit (biar bisa toggle)
  final Set<String> _favoriteIds = {'m1', 'm2', 'm3', 'm4'};

  void _toggleFavorite(Movie movie) {
    setState(() {
      if (_favoriteIds.contains(movie.id)) {
        _favoriteIds.remove(movie.id);
      } else {
        _favoriteIds.add(movie.id);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<Movie> allMovies = MockMovies.movies;
    final List<Movie> favoriteMovies = allMovies
        .where((m) => _favoriteIds.contains(m.id))
        .toList();

    final pages = [
      HomeScreen(
        featured: MockMovies.featured,
        continueWatching: MockMovies.continueWatching,
      ),
      MoviesScreen(
        movies: allMovies,
        favoriteIds: _favoriteIds,
        onToggleFavorite: _toggleFavorite,
      ),
      FavoritesScreen(
        favorites: favoriteMovies,
        onToggleFavorite: _toggleFavorite,
      ),
      const ProfileScreen(),
    ];

    return Scaffold(
      body: pages[_index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFF2563EB),
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_filled), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.movie), label: 'Movies'),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: 'Favorites',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
