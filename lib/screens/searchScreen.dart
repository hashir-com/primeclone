import 'package:flutter/material.dart';
import 'package:primeclone/models/movie_model.dart';
import 'package:primeclone/screens/movie_detail_screen.dart';
import 'package:primeclone/services/api_service.dart';
import 'package:primeclone/widgets/bottomnavigation.dart';


class Searchscreen extends StatefulWidget {
  const Searchscreen({super.key});

  @override
  State<Searchscreen> createState() => _SearchscreenState();
}

class _SearchscreenState extends State<Searchscreen> {
  List<Movie> allMovies = [];
  List<Movie> filteredMovies = [];
  String query = '';
  bool isLoading = true;
  late final String title;

  @override
  void initState() {
    super.initState();
    fetchMoviesFromApi();
  }

  Future<void> fetchMoviesFromApi() async {
    try {
      final movies = await ApiService.fetchMovies();
      setState(() {
        allMovies = movies;
        filteredMovies = movies;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        isLoading = false;
      });
      print('Error fetching movies: $e');
    }
  }

  void updateSearchQuery(String newQuery) {
    setState(() {
      query = newQuery;
      filteredMovies =
          allMovies
              .where(
                (movie) =>
                    movie.title.toLowerCase().contains(query.toLowerCase()),
              )
              .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.black,
        body: Column(
          children: [
   
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextField(
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  hintText: 'Search movies...',
                  hintStyle: const TextStyle(color: Colors.white54),
                  prefixIcon: const Icon(Icons.search, color: Colors.white),
                  filled: true,
                  fillColor: Colors.white12,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
                onChanged: updateSearchQuery,
              ),
            ),

            const SizedBox(height: 10),

            // 📽️ Movie List
            Expanded(
              child:
                  isLoading
                      ? const Center(
                        child: CircularProgressIndicator(color: Colors.white),
                      )
                      : filteredMovies.isEmpty
                      ? const Center(
                        child: Text(
                          'No movies found',
                          style: TextStyle(color: Colors.white),
                        ),
                      )
                      : ListView.builder(
                        itemCount: filteredMovies.length,
                        itemBuilder: (context, index) {
                          final movie = filteredMovies[index];
                          return ListTile(
                            leading: ClipRRect(
                              borderRadius: BorderRadiusGeometry.circular(8),
                              child: Hero(
                                tag: 'search_${movie.id}',
                                child: Image.network(
                                  movie.thumbnailUrl,
                                  width: 50,
                                  height: 80,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            title: Text(
                              movie.title,
                              style: const TextStyle(color: Colors.white),
                            ),
                            subtitle: Text(
                              movie.genre,
                              style: const TextStyle(color: Colors.white54),
                            ),
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder:
                                      (context) => MovieDetailScreen(
                                        movie: movie,
                                        heroTag: 'search_${movie.id}',
                                      ),
                                ),
                              );
                            },
                          );
                        },
                      ),
            ),
          ],
        ),

        bottomNavigationBar: const CustomBottomNavBar(currentIndex: 4),
      ),
    );
  }
}
