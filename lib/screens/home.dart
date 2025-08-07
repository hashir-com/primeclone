import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:primeclone/widgets/bottomnavigation.dart';
import 'package:primeclone/widgets/noInternet.dart';
import 'package:shimmer/shimmer.dart';
import '../models/movie_model.dart';
import '../services/api_service.dart';
import '../widgets/movie_section.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Future<List<Movie>>? _moviesFuture;
  bool hasInternet = true;

  @override
  void initState() {
    super.initState();
    _checkInternetAndFetch();
  }

  Future<void> _checkInternetAndFetch() async {
    final connectivityResults = await Connectivity().checkConnectivity();
    if (connectivityResults.contains(ConnectivityResult.none)) {
      setState(() {
        hasInternet = false;
      });
    } else {
      setState(() {
        hasInternet = true;
        _moviesFuture = ApiService.fetchMovies();
      });
    }
  }

  Widget _buildMovieSections(List<Movie> movies) {
    return ListView(
      children: [
        if (movies.any((m) => m.isTrending))
          MovieSection(
            title: "Trending Now",
            movies: movies.where((m) => m.isTrending).toList()..shuffle(),
          ),
        if (movies.any((m) => m.isRecommended))
          MovieSection(
            title: "Recommended For You",
            movies:
                movies.where((m) => m.isRecommended).toList().reversed.toList(),
          ),
        if (movies.any((m) => m.isTopPick))
          MovieSection(
            title: "Top Picks",
            movies: movies.where((m) => m.isTopPick).toList(),
          ),
      ],
    );
  }

  Widget _buildLoadingPlaceholder() {
    final sectionTitles = ['Trending Now', 'Recommended For You', 'Top Picks'];
    return ListView(
      children: List.generate(3, (sectionIndex) {
        final title = sectionTitles[sectionIndex];
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Text(
                title,
                style: TextStyle(
                  color: Colors.white54,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            SizedBox(
              height: 200,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: 4,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                itemBuilder: (context, index) {
                  return Shimmer.fromColors(
                    baseColor: Colors.grey[800]!,
                    highlightColor: Colors.grey[700]!,
                    child: Container(
                      width: 120,
                      height: 180,
                      margin: const EdgeInsets.only(right: 12),
                      decoration: BoxDecoration(
                        color: Colors.grey[850],
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        );
      }),
    );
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
            child: Image.asset(
              "asset/Prime-Video-Logo-PNG.png",
              width: 120,
              fit: BoxFit.contain,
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
            return _buildLoadingPlaceholder(); 
          } else if (snapshot.hasData) {
            return _buildMovieSections(snapshot.data!);
          } else if (snapshot.hasError) {
            return const Center(child: Text('Error loading movies'));
          } else {
            return NoInternetWidget();
          }
        },
      ),
      bottomNavigationBar: const CustomBottomNavBar(currentIndex: 0),
    );
  }
}
