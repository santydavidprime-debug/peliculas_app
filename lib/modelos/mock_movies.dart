// lib/modelos/mock_movies.dart
import 'movie.dart';

// Datos simulados usando el modelo canonical `Movie` (mismo tipo que el resto de la app)
final List<Movie> mockMovies = [
  Movie(
    id: 1,
    title: 'Inception',
    overview:
        'Un ladrón que roba secretos corporativos a través del uso de la tecnología de los sueños es encargado con la tarea inversa de plantar una idea.',
    posterPath: 'https://m.media-amazon.com/images/I/51oD3CzA3LL._AC_SY679_.jpg',
    backdropPath: '',
    voteAverage: 8.8,
    releaseDate: '2010-07-16',
    genreIds: <int>[],
    genres: <String>['Acción', 'Ciencia ficción'],
  ),
  Movie(
    id: 2,
    title: 'Interstellar',
    overview:
        'Un grupo de exploradores viaja a través de un agujero de gusano en el espacio en un intento por asegurar la supervivencia de la humanidad.',
    posterPath: 'https://m.media-amazon.com/images/I/71y8yVJY5CL._AC_SY679_.jpg',
    backdropPath: '',
    voteAverage: 8.6,
    releaseDate: '2014-11-07',
    genreIds: <int>[],
    genres: <String>['Drama', 'Aventura', 'Ciencia ficción'],
  ),
  Movie(
    id: 3,
    title: 'The Dark Knight',
    overview: 'Batman enfrenta su mayor desafío cuando el Joker desata el caos en Gotham City.',
    posterPath: 'https://m.media-amazon.com/images/I/51G8cQ3F7-L._AC_SY679_.jpg',
    backdropPath: '',
    voteAverage: 9.0,
    releaseDate: '2008-07-18',
    genreIds: <int>[],
    genres: <String>['Acción', 'Crimen', 'Drama'],
  ),
];
