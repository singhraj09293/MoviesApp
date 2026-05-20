import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:movies_app/movie_with_me/provider/movies_provider.dart';
import 'package:movies_app/movie_with_me/screen/movies_detail.dart';

final queryProvider = StateProvider((ref) => 'avengers');

class MoviesHome extends ConsumerStatefulWidget {
  const MoviesHome({super.key});

  @override
  ConsumerState<MoviesHome> createState() => _MoviesHomeState();
}

class _MoviesHomeState extends ConsumerState<MoviesHome> {
  final searchController = TextEditingController();

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final serchProvider = ref.watch(
      searchMoviesProvider(ref.watch(queryProvider)),
    );
    return Scaffold(
      backgroundColor: Color(0xFF121212),
      appBar: AppBar(
        title: Text('Movies', style: TextStyle(color: Colors.white)),
        backgroundColor: Color(0xFF121212),
      ),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          children: [
            TextField(
              onSubmitted: (value) =>
                  ref.read(queryProvider.notifier).state = value,
              controller: searchController,
              textAlign: TextAlign.start,
              decoration: InputDecoration(
                filled: true,
                fillColor: Color(0xFF1F1F1F),
                border: InputBorder.none,
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: BorderSide.none,
                ),
                hintText: 'Search Movies..',
                hintStyle: TextStyle(fontSize: 20, color: Colors.white),
              ),
            ),
            SizedBox(height: 10),
            Expanded(
              child: serchProvider.when(
                data: (value) {
                  if (value.isEmpty) {
                    return Center(
                      child: Text(
                        'Movie not found 🎬',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    );
                  }
                  return GridView.builder(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 8, //horizontal gap
                      mainAxisSpacing: 8, //vertical gap
                      childAspectRatio: 0.7, // makes cards taller for posters
                    ),
                    itemCount: value.length,
                    itemBuilder: (context, index) {
                      return GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  MoviesDetail(imbdId: value[index].imdbID),
                            ),
                          );
                        },
                        child: GridTile(
                          footer: GridTileBar(
                            backgroundColor: Colors.black54,
                            title: Text(
                              value[index].title,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(fontSize: 15),
                            ),
                            subtitle: Text(
                              '📅 ${value[index].year}',
                              style: TextStyle(fontSize: 14),
                            ),
                          ),
                          child: Image.network(
                            value[index].poster,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) =>
                                Container(
                                  color: Color(0xFF1F1F1F),
                                  child: Icon(
                                    Icons.movie,
                                    color: Colors.grey,
                                    size: 50,
                                  ),
                                ),
                          ),
                        ),
                      );
                    },
                  );
                },
                error: (e, st) => Text(e.toString()),
                loading: () => Center(child: CircularProgressIndicator()),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
