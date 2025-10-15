import 'package:flutter/material.dart';
import '../modelos/mock_movies.dart';
import '../modelos/movie.dart'; // Asegúrate de importar la clase Movie

class MoviesProvider with ChangeNotifier {
  // Lista de películas simuladas (mock)
  List<Movie> _movies = mockMovies;

  // Getter: devuelve todas las películas
  List<Movie> get movies => _movies;

  // Buscar una película por su ID
  Movie getMovieById(int id) =>
      _movies.firstWhere((movie) => movie.id == id);
}
