import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:primeclone/models/movie_model.dart';

class MovieCarousel extends StatelessWidget {
  final List<Movie> movies; 
  final Function(Movie) onTap;

  MovieCarousel({required this.movies, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return CarouselSlider(
      options: CarouselOptions(
        height: 200.0,
        autoPlay: true,
        autoPlayInterval: Duration(seconds: 3),
        autoPlayAnimationDuration: Duration(milliseconds: 800),
        enlargeCenterPage: true,
        viewportFraction: 0.8,
        aspectRatio: 16 / 9,
        initialPage: 0,
      ),
      items:
          movies.map((movie) {
            return Builder(
              builder: (BuildContext context) {
                return GestureDetector(
                  onTap: () => onTap(movie), 
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.network(
                      movie.thumbnailUrl, 
                      fit: BoxFit.fill,
                      width: double.infinity,
                    ),
                  ),
                );
              },
            );
          }).toList(),
    );
  }
}
