// screens/favorites_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/favorites_provider.dart';
import '../widgets/movie_tile.dart';
import 'details_screen.dart';

class FavoritesScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final favProv = Provider.of<FavoritesProvider>(context);

    // Lista de favoritos segura
    final favorites = favProv.favorites ?? [];

    return Scaffold(
      appBar: AppBar(title: Text('Favoritos')),
      body: favorites.isEmpty
          ? Center(
              child: Text(
                'No tienes favoritos aún.',
                style: TextStyle(fontSize: 16),
              ),
            )
          : ListView.builder(
              itemCount: favorites.length,
              itemBuilder: (context, index) {
                final movie = favorites[index];

                // Verificación de datos mínimos
                if (movie == null || movie.id == null) {
                  return SizedBox.shrink(); // Ignora entradas inválidas
                }

                return MovieTile(
                  movie: movie,
                  onTap: () {
                    // Navega a DetailsScreen solo si existe el movieId
                    if (movie.id != null) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => DetailsScreen(movieId: movie.id),
                        ),
                      );
                    }
                  },
                );
              },
            ),
    );
  }
}
