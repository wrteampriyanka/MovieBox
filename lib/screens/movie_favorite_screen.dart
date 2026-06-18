import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_box/cubit/movie_cubit.dart';
import 'package:movie_box/models/movie_model.dart';

class MovieFavoriteScreen extends StatelessWidget {
  const MovieFavoriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.grey[800],
        title: const Text(
          'Favorite',
          style: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.w600,
          ),
        ),

        centerTitle: true,
      ),
      body: Container(
        color: Colors.grey[900],
        child: BlocBuilder<MovieCubit, List<MovieItem>>(
          builder: (context, state) {
            if (state.isEmpty) {
              return Center(
                child: Column(
                  spacing: 12,
                  mainAxisAlignment: MainAxisAlignment.center,

                  children: [
                    Icon(
                      Icons.favorite_border_outlined,
                      size: 30,
                      color: Colors.white,
                    ),
                    Text(
                      'No Favorite Movies ',
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.white,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              );
            } else {
              return ListView.separated(
                padding: const EdgeInsets.all(12),
                itemBuilder: (context, index) {
                  final movie = state[index];

                  return Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.grey[600],
                      borderRadius: BorderRadius.circular(12),
                    ),

                   child: Row(
                      spacing: 12,
                      children: [
                        Image.asset(
                          movie.assetpath,
                          height: 100,
                          fit: BoxFit.cover,
                        ),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                movie.name,
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.white,
                                ),
                              ),

                              Text(
                                movie.information,
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w300,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),

                        SizedBox(
                          width: 140,
                          child: ElevatedButton(
                            style: ButtonStyle(
                              backgroundColor: WidgetStateColor.resolveWith(
                                (_) => Colors.red,
                              ),
                            ),
                            onPressed: () {
                              context.read<MovieCubit>().favorite(movie);
                            },
                            child: Text(
                              'Remove From Favorite',
                              textAlign: TextAlign.center,
                              style: TextStyle(color: Colors.white),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
                separatorBuilder: (context, index) {
                  return SizedBox(height: 12);
                },
                itemCount: state.length,
              );
            }
          },
        ),
      ),
    );
  }
}
