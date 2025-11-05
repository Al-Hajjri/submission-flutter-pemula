import 'package:flutter/material.dart';

import 'detail_screen.dart';
import 'model/movie_list.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 5, 19, 27),
      appBar: AppBar(title: const Text('MovFlix'),backgroundColor: Colors.black,titleTextStyle: TextStyle(color: Colors.white)),
      body: LayoutBuilder(
        builder: (context, constraints) {
          int gridCount = 2;
          if (constraints.maxWidth > 900) {
            gridCount = 6;
          } else if (constraints.maxWidth > 600) {
            gridCount = 4;
          } else if (constraints.maxWidth > 400) {
            gridCount = 3;
          }
          return MovieFilmList(gridCount: gridCount);
        },
      ),
    );
  }
}

//1 berkas sebaiknya satu class (kecuali extend statefull)
class MovieFilmList extends StatelessWidget {
  final int gridCount;

  const MovieFilmList({super.key, required this.gridCount});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: GridView.builder(
        itemBuilder: (context, index) {
          final Movie movie = movieList[index];
          return InkWell(
            // // Membuat area yang merespons sentuhan (tap)
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    return DetailScreen(movie: movie);
                  },
                ),
              );
            },
            child: Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              clipBehavior: Clip.antiAlias,
              margin: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Expanded(
                    child: Image.asset(
                      movie.posterAsset,
                      fit: BoxFit.fill,
                      width: double.infinity,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        Text(
                          movie.title,
                          style: const TextStyle(fontSize: 15.0),
                        ),
                        const SizedBox(height: 10),
                        Text(movie.genre, style: const TextStyle(fontSize: 12)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
        itemCount: movieList.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: gridCount,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          childAspectRatio: 0.7,
        ),
      ),
    );
  }
}
