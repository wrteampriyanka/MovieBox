import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:movie_box/cubit/movie_cubit.dart';
import 'package:movie_box/models/movie_model.dart';
import 'package:movie_box/screens/movie_screen.dart';

final String movieBox = 'MovieBox';
final String textFieldBox = 'text_field';
Future<void> main() async {
  await Hive.initFlutter();
  // await Hive.openBox(textFieldBox);
  await Hive.openBox(movieBox);

  // await Hive.box('MovieBox').put(
  //   'movie',
  //   MovieItem(
  //     name: 'Razzi',
  //     information: 'dvc',
  //     assetpath: 'assets/images/movie-1.jpeg',
  //   ).tojson(),
  // );
  // final movie = MovieItem.fromjson(Map.from(Hive.box('MovieBox').get('movie')));

  runApp(MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => MovieCubit(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: Scaffold(body: MovieScreen()),
      ),
    );
  }
}
// class MainApp extends StatefulWidget {
//   const MainApp({super.key});

//   @override
//   State<MainApp> createState() => _MainAppState();
// }

// class _MainAppState extends State<MainApp> {
//   // ignore: prefer_final_fields
//   TextEditingController textEditingController = TextEditingController();
//   @override
//   void initState() {
//     textEditingController.text = Hive.box(textFieldBox).get('text');
//     super.initState();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return CupertinoApp(
//       debugShowCheckedModeBanner: false,
//       home: CupertinoPageScaffold(
//         backgroundColor: Colors.grey,
//         navigationBar: CupertinoNavigationBar(middle: Text('App')),
//         child: Center(
//           child: CupertinoTextField(
//             controller: textEditingController,
//             onSubmitted: (value) async {
//               await Hive.box(textFieldBox).put('text', value);
//             },
//           ),
//         ),
//       ),
//     );
//   }
// }
