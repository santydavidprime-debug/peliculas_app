// screens/search_delegate.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/movies_provider.dart';
import 'details_screen.dart';

class MoviesSearchDelegate extends SearchDelegate {
  MoviesSearchDelegate() : super(searchFieldLabel: 'Buscar películas');

  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      if (query.isNotEmpty)
        IconButton(
          icon: Icon(Icons.clear),
          onPressed: () => query = '',
        ),
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return BackButton();
  }

  @override
  Widget buildResults(BuildContext context) {
    return _buildResultsList(context);
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    return _buildResultsList(context);
  }

  Widget _buildResultsList(BuildContext context) {
    final prov = Provider.of<MoviesProvider>(context);
    final movies = prov.movies;

    // Si no hay texto, muestra mensaje
    if (query.isEmpty) {
      return Center(child: Text('Escribe para buscar...'));
    }

    // Filtrar películas localmente (por título)
    final results = movies
        .where((m) =>
            m.title.toLowerCase().contains(query.toLowerCase().trim()))
        .toList();

    if (results.isEmpty) {
      return Center(child: Text('No se encontraron resultados.'));
    }

    return ListView.builder(
      itemCount: results.length,
      itemBuilder: (context, index) {
        final m = results[index];
        return ListTile(
          leading: Image.network(m.posterPath, width: 50, fit: BoxFit.cover),
          title: Text(m.title),
          subtitle: Text('Puntuación: ${m.voteAverage}'),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => DetailsScreen(movieId: m.id),
              ),
            );
          },
        );
      },
    );
  }
}
