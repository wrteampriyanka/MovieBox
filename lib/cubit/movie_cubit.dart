import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:movie_box/main.dart';
import 'package:movie_box/models/movie_model.dart';

class MovieCubit extends Cubit<List<MovieItem>> {
  MovieCubit()
    : super(
        (Hive.box(movieBox).get('favourites') as List?)
                ?.map((item) => MovieItem.fromjson(Map.from(item)))
                .toList() ??
            [],
      );

  void favorite(MovieItem movie) {
    List<MovieItem> favList = List.from(state);

    if (favList.contains(movie)) {
      favList.remove(movie);
    } else {
      favList.add(movie);
    }
    

    Hive.box(movieBox).put(
      'favorites',
      List<Map<String, dynamic>>.generate(favList.length, (index) {
        return favList[index].tojson();
      }),
    );
    emit(favList);
  }
  
}
