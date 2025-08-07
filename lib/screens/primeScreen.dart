import 'package:flutter/material.dart';
import 'package:primeclone/models/movie_model.dart';
import 'package:primeclone/screens/movie_detail_screen.dart';
import 'package:primeclone/services/api_service.dart';
import 'package:primeclone/widgets/autocorousel.dart';
import 'package:primeclone/widgets/bottomnavigation.dart';
import 'package:primeclone/widgets/movie_section.dart'; 

class PrimeScreen extends StatefulWidget {
  const PrimeScreen({super.key});

  @override
  State<PrimeScreen> createState() => _PrimeScreenState();
}

class _PrimeScreenState extends State<PrimeScreen> {
  late Future<List<Movie>> _moviesFuture;

  @override
  void initState() {
    super.initState();
    _moviesFuture = ApiService.fetchMovies();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(70),
        child: AppBar(
          backgroundColor: Colors.black,
          title: Padding(
            padding: const EdgeInsets.only(top: 10),
            child: Text(
              "Prime",
              style: TextStyle(fontWeight: FontWeight.w900, fontSize: 26),
            ),
          ),
          centerTitle: false,
          actions: const [
            Icon(Icons.cast, color: Colors.white),
            SizedBox(width: 15),
            Icon(Icons.account_circle, color: Colors.white),
            SizedBox(width: 10),
          ],
        ),
      ),
      body: FutureBuilder<List<Movie>>(
        future: _moviesFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(color: Colors.white),
            );
          } else if (snapshot.hasError) {
            return Center(
              child: Text(
                "Error: ${snapshot.error}",
                style: const TextStyle(color: Colors.white),
              ),
            );
          } else {
            final movies = snapshot.data!;

            final randomMovies = List<Movie>.from(movies)..shuffle();
            randomMovies.take(5).map((m) => m.thumbnailUrl).toList();

            return ListView(
              children: [
                MovieCarousel(
                  movies: randomMovies.take(5).toList(), 
                  onTap: (movie) {
                    Navigator.push(
                      context,
                        MaterialPageRoute(
                        builder: (context) => MovieDetailScreen(
                          movie: movie,
                          heroTag: movie.thumbnailUrl, 
                        ),
                        ),
                    );
                  },
                ),

                SizedBox(height: 20),
                if (movies.any((m) => m.isTrending))
                  MovieSection(
                    title: "Watch with Prime",
                    movies:
                        movies.where((m) => m.isTrending).toList()..shuffle(),
                  ),
              ],
            );
          }
        },
      ),
      bottomNavigationBar: const CustomBottomNavBar(currentIndex: 1),
    );
  }
}
