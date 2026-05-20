import 'package:dio/dio.dart';
import 'package:movies_app/movie_with_me/models/movies.dart';

class MoviesService {
  final dio = Dio();
  Future<Movies> fetchMoviesById(String id) async {
    final response = await dio.get(
      'http://www.omdbapi.com/?i=$id&apikey=718cdd26',
    );
    return Movies.fromMap(response.data); //convert map to movies obj
  }

  Future<List<Movies>> searchMovies(String query) async {
    final response = await dio.get(
      'http://www.omdbapi.com/?s=$query&apikey=718cdd26',
    );
    if (response.data['Response'] == 'False') return [];
    final data = response.data['Search'];
    return (data as List).map((e) => Movies.fromMap(e)).toList();
  }
}
