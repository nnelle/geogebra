// ignore_for_file: use_build_context_synchronously
import 'package:geogebra/main.dart'; // to access the global `player`

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:geogebra/custom_effects/custom_transition.dart';
import 'package:geogebra/geo/buttom_nav/geo_quiz.dart';
import 'package:geogebra/geo/buttom_nav/more_examples.dart';
import 'package:geogebra/geo/buttom_nav/series.dart';
import 'package:geogebra/geo/circle.dart';
import 'package:geogebra/geo/ellipse.dart';
import 'package:geogebra/geo/hyperbola.dart';
import 'package:geogebra/geo/parabola.dart';
// import 'package:geogebra/menu/menu.dart';

final AudioPlayer sfxplayer = AudioPlayer();

class Menu extends StatefulWidget {
  const Menu({super.key});

  @override
  State<Menu> createState() => _MenuState();
}

class _MenuState extends State<Menu> {
  bool isPlaying = true;

  void toggleMusic() async {
    setState(() {
      isPlaying = !isPlaying;
    });

    if (isPlaying) {
      await player.resume();
    } else {
      await player.pause();
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage(
                'assets/images/menu.png'), // Replace with your image path
            fit: BoxFit.cover,
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                height: 0.6 * screenHeight,
              ),
              ElevatedButton(
                onPressed: () async {
                  await sfxplayer.play(AssetSource('sounds/pick.mp3'),
                      volume: 1.0);
                  Navigator.of(context).push(
                    CustomPageRoute(child: const Circle()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  foregroundColor: const Color.fromARGB(255, 15, 15, 15),
                  backgroundColor: const Color.fromARGB(255, 244, 174, 9),
                  padding: EdgeInsets.symmetric(
                      horizontal: 0.22 * screenWidth,
                      vertical: 0.005 * screenHeight),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                    side: const BorderSide(color: Colors.white, width: 2),
                  ),
                  shadowColor: Colors.black,
                  elevation: 8,
                ),
                child: Text(
                  "Circle",
                  style: TextStyle(
                    fontSize: 0.06 * screenWidth,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Arial',
                  ),
                ),
              ),
              SizedBox(height: 0.01 * screenHeight),
              ElevatedButton(
                onPressed: () async {
                  await sfxplayer.play(AssetSource('sounds/pick.mp3'),
                      volume: 1.0);
                  Navigator.of(context).push(
                    CustomPageRoute(child: const Ellipse()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  foregroundColor: const Color.fromARGB(255, 15, 15, 15),
                  backgroundColor: const Color.fromARGB(255, 244, 174, 9),
                  padding: EdgeInsets.symmetric(
                      horizontal: 0.21 * screenWidth,
                      vertical: 0.005 * screenHeight),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                    side: const BorderSide(color: Colors.white, width: 2),
                  ),
                  shadowColor: Colors.black,
                  elevation: 8,
                ),
                child: Text(
                  "Ellipse",
                  style: TextStyle(
                    fontSize: 0.06 * screenWidth,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Arial',
                  ),
                ),
              ),
              SizedBox(height: 0.01 * screenHeight),
              ElevatedButton(
                onPressed: () async {
                  await sfxplayer.play(AssetSource('sounds/pick.mp3'),
                      volume: 1.0);
                  Navigator.of(context).push(
                    CustomPageRoute(child: const Parabola()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  foregroundColor: const Color.fromARGB(255, 15, 15, 15),
                  backgroundColor: const Color.fromARGB(255, 244, 174, 9),
                  padding: EdgeInsets.symmetric(
                      horizontal: 0.18 * screenWidth,
                      vertical: 0.005 * screenHeight),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                    side: const BorderSide(color: Colors.white, width: 2),
                  ),
                  shadowColor: Colors.black,
                  elevation: 8,
                ),
                child: Text(
                  "Parabola",
                  style: TextStyle(
                    fontSize: 0.06 * screenWidth,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Arial',
                  ),
                ),
              ),
              SizedBox(height: 0.01 * screenHeight),
              ElevatedButton(
                onPressed: () async {
                  await sfxplayer.play(AssetSource('sounds/pick.mp3'),
                      volume: 1.0);
                  Navigator.of(context).push(
                    CustomPageRoute(child: const Hyperbola()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  foregroundColor: const Color.fromARGB(255, 15, 15, 15),
                  backgroundColor: const Color.fromARGB(255, 244, 174, 9),
                  padding: EdgeInsets.symmetric(
                      horizontal: 0.16 * screenWidth,
                      vertical: 0.005 * screenHeight),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                    side: const BorderSide(color: Colors.white, width: 2),
                  ),
                  shadowColor: Colors.black,
                  elevation: 8,
                ),
                child: Text(
                  "Hyperbola",
                  style: TextStyle(
                    fontSize: 0.06 * screenWidth,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Arial',
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: const Color.fromARGB(255, 61, 127, 94),
        selectedItemColor: const Color.fromARGB(255, 255, 255, 255),
        unselectedItemColor: const Color.fromARGB(255, 255, 255, 255),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.menu_book),
            label: 'More Examples',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.quiz),
            label: 'Start Quiz',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.auto_stories),
            label: 'Series',
          ),
        ],
        onTap: (index) async {
          await sfxplayer.play(AssetSource('sounds/menu.mp3'), volume: 1.0);
          if (index == 0) {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (context) =>
                    const MoreExamples(), // Replace with the "More Examples" page
              ),
            );
          } else if (index == 1) {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (context) =>
                    const Quiz1(), // Replace with the "Start Quiz" page
              ),
            );
          } else if (index == 2) {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (context) =>
                    const Series(), // Replace with the "Series" page
              ),
            );
          }
        },
      ),
      floatingActionButton: FloatingActionButton.small(
        onPressed: toggleMusic,
        backgroundColor: isPlaying ? Colors.green : Colors.grey,
        tooltip: isPlaying ? 'Turn Off Music' : 'Turn On Music',
        shape: const CircleBorder(), // ensures it's perfectly round
        child: Icon(
          isPlaying ? Icons.music_note : Icons.music_off,
          color: Colors.white,
          size: 30, // make the icon smaller
        ),
      ),
    );
  }
}
