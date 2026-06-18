import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_box/cubit/movie_cubit.dart';
import 'package:movie_box/models/movie_model.dart';
import 'package:movie_box/screens/movie_details_screen.dart';

class MovieListScreen extends StatefulWidget {
  const MovieListScreen({super.key});

  @override
  State<MovieListScreen> createState() => _MovieListScreenState();
}

class _MovieListScreenState extends State<MovieListScreen> {
  List<MovieItem> items = [
    MovieItem(
      name: 'vitch',
      assetpath: 'assets/images/movie-1.jpeg',
      information: '2019-Drama/Thriller',
      detalis:
          'Several universally popular and highly rated movies from global and regional box offices stand out based on historical data and current trends',
    ),
    MovieItem(
      name: 'Vitch',
      assetpath: 'assets/images/movie-2.jpeg',
      information: '2020-Drama/Action',
      detalis:
          'Several universally popular and highly rated movies from global and regional box offices stand out based on historical data and current trends',
    ),
    MovieItem(
      name: 'A Dog Way Home',
      assetpath: 'assets/images/movie-3.jpeg',
      information: '2014-Drama/Action',
      detalis:
          'Several universally popular and highly rated movies from global and regional box offices stand out based on historical data and current trends',
    ),
    MovieItem(
      name: 'Tangled',
      assetpath: 'assets/images/movie-4.jpeg',
      detalis:
          'Several universally popular and highly rated movies from global and regional box offices stand out based on historical data and current trends',
      information: '2023-Drama/Cartoon',
    ),
    MovieItem(
      name: 'Big The Trip',
      assetpath: 'assets/images/movie-5.jpeg',
      information: '2022-Action/Sci-fi',
      detalis:
          'Several universally popular and highly rated movies from global and regional box offices stand out based on historical data and current trends',
    ),
    MovieItem(
      name: 'Avatar',
      assetpath: 'assets/images/movie-6.jpeg',
      information: '2026-Action/Action',
      detalis:
          'Several universally popular and highly rated movies from global and regional box offices stand out based on historical data and current trends',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[900],
      body: GridView.count(
        childAspectRatio: .75,
        crossAxisCount: 2,
        mainAxisSpacing: 15,
        crossAxisSpacing: 15,
        addRepaintBoundaries: true,
        padding: EdgeInsets.all(15),

        children: List.generate(items.length, (i) {
          return Container(
            decoration: BoxDecoration(
              color: Colors.grey[900],
              borderRadius: BorderRadius.circular(20),
            ),
            clipBehavior: Clip.antiAlias,
            child: BlocBuilder<MovieCubit, List<MovieItem>>(
              builder: (context, state) {
                final bool isfavorite = state.contains(items[i]);

                return InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            MovieDetailsScreen(items: items[i]),
                      ),
                    );
                  },

                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Container(
                        foregroundDecoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [Colors.black, Colors.transparent],
                            begin: Alignment.bottomCenter,
                          ),
                          border: Border.all(),
                        ),

                        child: Hero(
                          tag: items[i].assetpath,
                          child: Image.asset(
                            items[i].assetpath,
                            height: 200,
                            width: double.infinity,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),

                      PositionedDirectional(
                        end: 10,
                        top: 10,
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.grey[800],
                            shape: BoxShape.circle,
                          ),
                          child: IconButton(
                            icon: Icon(
                              isfavorite
                                  ? Icons.favorite_outlined
                                  : Icons.favorite_border,
                              color: isfavorite ? Colors.red : Colors.white,
                              size: 30,
                            ),

                            onPressed: () {
                              context.read<MovieCubit>().favorite(items[i]);
                            },
                          ),
                        ),
                      ),

                      Align(
                        alignment: Alignment.bottomLeft,

                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Hero(
                                tag: items[i].name,
                                child: Text(
                                  items[i].name,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 24,
                                    fontWeight: FontWeight.w600,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),

                              Text(
                                items[i].information,

                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 15,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          );
        }),
      ),
    );
  }
}
