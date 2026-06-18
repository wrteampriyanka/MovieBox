import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_box/cubit/movie_cubit.dart';
import 'package:movie_box/models/movie_model.dart';

class MovieDetailsScreen extends StatelessWidget {
  final MovieItem items;

  const MovieDetailsScreen({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: Colors.grey[850],
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: DecoratedBox(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white60,
            ),
            child: IconButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              icon: Icon(Icons.arrow_back, color: Colors.black),
            ),
          ),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Hero(
            tag: items.assetpath,
            child: Image.asset(
              items.assetpath,
              height: 500,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Hero(
                tag: items.name,
                child: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Text(
                    items.name,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 30,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              Spacer(),

              BlocBuilder<MovieCubit, List<MovieItem>>(
                builder: (context, state) {
                  final bool isfavorite = state.contains(items);

                  return IconButton(
                    icon: Icon(
                      isfavorite ? Icons.favorite : Icons.favorite_outline,
                      color: isfavorite ? Colors.red : Colors.white,
                      size: 30,
                    ),
                    onPressed: () {
                      context.read<MovieCubit>().favorite(items);
                    },
                  );
                },
              ),
            ],
          ),
          Text(
            items.information,
            style: TextStyle(color: Colors.white, fontSize: 20),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Divider(color: Colors.grey),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              items.detalis ?? '',
              style: TextStyle(color: Colors.white, fontSize: 18),
            ),
          ),
        ],
      ),
    );
  }
}
