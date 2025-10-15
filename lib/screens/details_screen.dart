// screens/details_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/movies_provider.dart';
import '../providers/favorites_provider.dart';

class DetailsScreen extends StatelessWidget {
  final int movieId;

  const DetailsScreen({required this.movieId, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Obtenemos la película desde el provider
    final movie = Provider.of<MoviesProvider>(context).getMovieById(movieId);
    final favProv = Provider.of<FavoritesProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(movie.title),
        actions: [
          IconButton(
            icon: Icon(
              favProv.isFavorite(movie.id)
                  ? Icons.favorite
                  : Icons.favorite_border,
            ),
            onPressed: () => favProv.toggleFavorite(movie),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Imagen del póster
            Image.network(
              movie.posterPath,
              height: 300,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  height: 300,
                  color: Colors.grey[300],
                  child: const Icon(Icons.broken_image, size: 80),
                );
              },
            ),

            // Información detallada
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    movie.title,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(Icons.calendar_today, size: 16),
                      const SizedBox(width: 6),
                      Text(movie.releaseDate),
                      const SizedBox(width: 16),
                      const Icon(Icons.star, size: 16, color: Colors.amber),
                      const SizedBox(width: 6),
                      Text(movie.voteAverage.toString()),
                    ],
                  ),
                  const SizedBox(height: 12),
                  // Géneros con null safety
                  Text('Géneros: ${movie.genres?.join(', ') ?? 'Sin géneros'}'),
                  const SizedBox(height: 12),
                  const Text(
                    'Sinopsis',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 6),
                  Text(movie.overview),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
