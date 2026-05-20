import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:movies_app/movie_with_me/models/movies.dart';
import 'package:movies_app/movie_with_me/service/movies_service.dart';

final searchMoviesProvider = FutureProvider.family<List<Movies>, String>(
  (ref, query) => MoviesService().searchMovies(query),
);
final movieDetailProvider = FutureProvider.family<Movies, String>(
  (ref, id) => MoviesService().fetchMoviesById(id),
);
