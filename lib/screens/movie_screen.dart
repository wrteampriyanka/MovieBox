import 'package:flutter/material.dart';
import 'package:movie_box/screens/movie_favorite_screen.dart';

import 'movie_list_screen.dart';

class MovieScreen extends StatefulWidget {
  const MovieScreen({super.key});

  @override
  State<MovieScreen> createState() => _MovieScreenState();
}

class _MovieScreenState extends State<MovieScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            icon: Icon(Icons.favorite, color: Colors.white, size: 30),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => MovieFavoriteScreen()),
              );
            },
          ),
        ],
        title: Text(
          'Movie Vault',
          style: TextStyle(
            color: Colors.white,
            fontSize: 30,
            fontStyle: FontStyle.normal,
            fontWeight: FontWeight.w500,
          ),
        ),
        backgroundColor: Colors.grey[800],
      ),
      body: MovieListScreen(),
    );
  }
}
