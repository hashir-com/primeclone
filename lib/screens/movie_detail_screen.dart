import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import '../models/movie_model.dart';

class MovieDetailScreen extends StatefulWidget {
  final Movie movie;
  final String heroTag;

  const MovieDetailScreen({
    Key? key,
    required this.movie,
    required this.heroTag,
  }) : super(key: key);

  @override
  State<MovieDetailScreen> createState() => _MovieDetailScreenState();
}

class _MovieDetailScreenState extends State<MovieDetailScreen> {
  late bool isWatchlisted;

  @override
  void initState() {
    super.initState();
    isWatchlisted = widget.movie.isWatchlisted;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Text(widget.movie.title),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadiusGeometry.circular(20),
              child: Hero(
                tag: widget.heroTag,
                child: CachedNetworkImage(
                  imageUrl: widget.movie.thumbnailUrl,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  widget.movie.title,
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: getResponsiveFontSize(
                      context,
                      widget.movie.title,
                    ),
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  softWrap: true,
                  textAlign: TextAlign.start,
                ),
                IconButton(
                  icon: Icon(
                    isWatchlisted ? Icons.bookmark : Icons.bookmark_border,
                    color: Colors.white,
                  ),
                  onPressed: () {
                    setState(() {
                      isWatchlisted = !isWatchlisted;
                      widget.movie.isWatchlisted = isWatchlisted;
                    });
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          isWatchlisted
                              ? "Added to Watchlist"
                              : "Removed from Watchlist",
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(Icons.star, color: Colors.amber, size: 20),
                const SizedBox(width: 4),
                Text(
                  "${widget.movie.rating}",
                  style: const TextStyle(color: Colors.white70),
                ),
                const SizedBox(width: 16),
                Text(
                  widget.movie.genre,
                  style: const TextStyle(color: Colors.white54),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              widget.movie.description,
              style: const TextStyle(color: Colors.white, fontSize: 16),
            ),
            const SizedBox(height: 30),
            Center(
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueAccent,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 30,
                    vertical: 12,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Playing ${widget.movie.title}...")),
                  );
                },
                icon: const Icon(Icons.play_arrow),
                label: const Text("Watch Now"),
              ),
            ),
          ],
        ),
      ),
    );
  }

  double getResponsiveFontSize(BuildContext context, String text) {
    final screenWidth = MediaQuery.of(context).size.width;

    
    double baseFontSize = screenWidth * 0.045;

   
    if (text.length > 25) {
      return baseFontSize * 1; 
    } else if (text.length > 15) {
      return baseFontSize * 1.26;
    } else {
      return baseFontSize * 1.6;
    }
  }
}
