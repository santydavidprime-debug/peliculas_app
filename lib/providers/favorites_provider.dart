// providers/favorites_provider.dart
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../modelos/movie.dart';

class FavoritesProvider extends ChangeNotifier {
  static const String _key = 'favorites_movies_v1';
  List<Movie> favorites = [];

  FavoritesProvider() {
    _load();
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_key);
    if (raw != null) {
      final List decoded = json.decode(raw);
      favorites = decoded.map((e) => Movie.fromJson(Map<String, dynamic>.from(e))).toList();
    }
    notifyListeners();
  }

  Future<void> _save() async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = json.encode(favorites.map((m) => m.toJson()).toList());
    await prefs.setString(_key, encoded);
  }

  bool isFavorite(int movieId) => favorites.any((m) => m.id == movieId);

  Future<void> toggleFavorite(Movie movie) async {
    final exists = favorites.indexWhere((m) => m.id == movie.id);
    if (exists >= 0) {
      favorites.removeAt(exists);
    } else {
      favorites.insert(0, movie);
    }
    await _save();
    notifyListeners();
  }
}
