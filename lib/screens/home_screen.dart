import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/movies_provider.dart';
import '../screens/details_screen.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final movies = Provider.of<MoviesProvider>(context).movies;

    return Scaffold(
      appBar: AppBar(title: Text('Películas populares')),
      body: ListView.builder(
        itemCount: movies.length,
        itemBuilder: (context, index) {
          final movie = movies[index];
          return ListTile(
            leading: Image.network(movie.posterPath, width: 50, fit: BoxFit.cover),
            title: Text(movie.title),
            subtitle: Text('Puntuación: ${movie.voteAverage}'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => DetailsScreen(movieId: movie.id),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
