// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class Movies {
  final String title;
  final String year;
  final String rated;
  final String genre;
  final String director;
  final String actors;
  final String plot;
  final String poster;
  final String imdbRating;
  final String imdbID;
  final String boxOffice;

  Movies({
    required this.title,
    required this.year,
    required this.rated,
    required this.genre,
    required this.director,
    required this.actors,
    required this.plot,
    required this.poster,
    required this.imdbRating,
    required this.imdbID,
    required this.boxOffice,
  });

  Movies copyWith({
    String? title,
    String? year,
    String? rated,
    String? genre,
    String? director,
    String? actors,
    String? plot,
    String? poster,
    String? imdbRating,
    String? imdbID,
    String? boxOffice,
  }) {
    return Movies(
      title: title ?? this.title,
      year: year ?? this.year,
      rated: rated ?? this.rated,
      genre: genre ?? this.genre,
      director: director ?? this.director,
      actors: actors ?? this.actors,
      plot: plot ?? this.plot,
      poster: poster ?? this.poster,
      imdbRating: imdbRating ?? this.imdbRating,
      imdbID: imdbID ?? this.imdbID,
      boxOffice: boxOffice ?? this.boxOffice,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'title': title,
      'year': year,
      'rated': rated,
      'genre': genre,
      'director': director,
      'actors': actors,
      'plot': plot,
      'poster': poster,
      'imdbRating': imdbRating,
      'imdbID': imdbID,
      'boxOffice': boxOffice,
    };
  }
factory Movies.fromMap(Map<String, dynamic> map) {
  return Movies(
    title:      map['Title'] ?? 'Unknown',
    year:       map['Year'] ?? 'N/A',
    rated:      map['Rated'] ?? 'N/A',
    genre:      map['Genre'] ?? 'N/A',
    director:   map['Director'] ?? 'N/A',
    actors:     map['Actors'] ?? 'N/A',
    plot:       map['Plot'] ?? 'N/A',
    poster:     map['Poster'] ?? '',
    imdbRating: map['imdbRating'] ?? 'N/A',
    imdbID:     map['imdbID'] ?? '',
    boxOffice:  map['BoxOffice'] ?? 'N/A',
  );
}

  String toJson() => json.encode(toMap());

  factory Movies.fromJson(String source) => Movies.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'Movies(title: $title, year: $year, rated: $rated, genre: $genre, director: $director, actors: $actors, plot: $plot, poster: $poster, imdbRating: $imdbRating, imdbID: $imdbID, boxOffice: $boxOffice)';
  }

  @override
  bool operator ==(covariant Movies other) {
    if (identical(this, other)) return true;
  
    return 
      other.title == title &&
      other.year == year &&
      other.rated == rated &&
      other.genre == genre &&
      other.director == director &&
      other.actors == actors &&
      other.plot == plot &&
      other.poster == poster &&
      other.imdbRating == imdbRating &&
      other.imdbID == imdbID &&
      other.boxOffice == boxOffice;
  }

  @override
  int get hashCode {
    return title.hashCode ^
      year.hashCode ^
      rated.hashCode ^
      genre.hashCode ^
      director.hashCode ^
      actors.hashCode ^
      plot.hashCode ^
      poster.hashCode ^
      imdbRating.hashCode ^
      imdbID.hashCode ^
      boxOffice.hashCode;
  }
}
