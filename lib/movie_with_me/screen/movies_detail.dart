import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:movies_app/movie_with_me/provider/movies_provider.dart';

class MoviesDetail extends ConsumerWidget {
  final String imbdId;
  const MoviesDetail({super.key, required this.imbdId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final moviesprovider = ref.watch(movieDetailProvider(imbdId));
    return Scaffold(
      appBar: AppBar(
        title: Text('Movies Details'),
        backgroundColor: Color(0xFF121212),
      ),

      body: moviesprovider.when(
        data: (movies) {
          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 320,
                  child: Stack(
                    fit: StackFit.expand,
                    alignment: Alignment.center,
                    clipBehavior: Clip.hardEdge,
                    children: [
                      Image.network(
                        movies.poster,
                        fit: BoxFit.contain,
                        width: double.infinity,
                        height: double.infinity,
                      ),
                      Positioned(
                        bottom: 2,
                        left: 10,
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            vertical: 8,
                            horizontal: 4,
                          ),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [Colors.transparent, Color(0xFF121212)],
                            ),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                Icons.star,
                                color: Color(0xFFF5C518),
                                size: 14,
                              ),
                              Text(
                                movies.imdbRating,
                                style: TextStyle(
                                  color: Colors.amberAccent,
                                  fontSize: 20,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(14.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        movies.title,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 25,
                          color: Colors.white,
                        ),
                      ),
                      SizedBox(height: 5),
                      Row(
                        children: [
                          Text(
                            movies.rated,
                            style: TextStyle(color: Colors.grey, fontSize: 16),
                          ),
                          SizedBox(width: 5),
                          Text('·'),
                          SizedBox(width: 5),
                          Text(
                            movies.year,
                            style: TextStyle(color: Colors.grey, fontSize: 16),
                          ),
                        ],
                      ),
                      SizedBox(height: 5),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          ...movies.genre
                              .split(', ')
                              .map(
                                (genre) => Container(
                                  margin: EdgeInsets.only(right: 6),
                                  padding: EdgeInsets.symmetric(
                                    vertical: 10,
                                    horizontal: 15,
                                  ),
                                  decoration: BoxDecoration(
                                          color: Color(0xFF1F1F1F),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Text(genre),
                                ),
                              ),
                        ],
                      ),
                      SizedBox(height: 10),
                      Text(
                        'Plot',
                        style: TextStyle(
                          fontSize: 22,
                          color: Colors.grey.shade400,
                        ),
                      ),
                      Text(
                        movies.plot,
                        style: TextStyle(color: Colors.white, fontSize: 16),
                      ),
                      SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Container(
                            width: 170,
                            padding: EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: Color(0xFF1F1F1F),
                              border: Border(
                                left: BorderSide(
                                  color: Color(0xFFF5C518),
                                  width: 3,
                                ), // gold accent
                              ),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  textAlign: TextAlign.start,
                                  'Director',
                                  style: TextStyle(color: Colors.grey.shade400),
                                ),
                                Text(
                                  movies.director,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(width: 20),
                          Container(
                            width: 170,
                            padding: EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: Color(0xFF1F1F1F),
                              border: Border(
                                left: BorderSide(
                                  color: Color(0xFFF5C518),
                                  width: 3,
                                ),
                              ), // gold ac
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Box Office',
                                  style: TextStyle(color: Colors.grey.shade400),
                                ),
                                Text(
                                  textAlign: TextAlign.center,
                                  movies.boxOffice,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 20,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 15),
                      Container(
                        padding: EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: Color(0xFF1F1F1F),
                          border: Border(
                            left: BorderSide(
                              color: Color(0xFFF5C518),
                              width: 3,
                            ), // gold accent
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Actors',
                              style: TextStyle(
                                color: Colors.grey.shade400,
                                fontSize: 16,
                              ),
                            ),
                            Text(
                              movies.actors,
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
        error: (e, st) => Text(e.toString()),
        loading: () => Center(child: CircularProgressIndicator()),
      ),
    );
  }
}
