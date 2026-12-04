// ignore_for_file: use_build_context_synchronously

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:geogebra/custom_effects/custom_transition.dart';
import 'package:geogebra/geo/conic_section.dart';

// import 'package:geogebra/menu/types_of_conics.dart';
final AudioPlayer sfxplayer = AudioPlayer();

class GeometryPage extends StatelessWidget {
  const GeometryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final screenWidth = mediaQuery.size.width;
    final screenHeight = mediaQuery.size.height;

    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(0), // Adjust height here
        child: AppBar(
          automaticallyImplyLeading: false, // Removes the back button
          backgroundColor: const Color.fromARGB(
              255, 173, 180, 185), // Customize the app bar color
          elevation: 0, // Optional: Remove shadow for a sleeker look
        ),
      ),
      body: Container(
        width: screenWidth,
        height: screenHeight,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage(
                'assets/images/geometry.png'), // Replace with your image path
            fit: BoxFit.cover,
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                height: 0.85 * screenHeight,
              ),
              ElevatedButton(
                onPressed: () async {
                  await sfxplayer.play(AssetSource('sounds/click.mp3'),
                      volume: 1.0);
                  Navigator.of(context).push(
                    CustomPageRoute(child: const ConicSection()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  foregroundColor: const Color.fromARGB(255, 15, 15, 15),
                  backgroundColor: const Color.fromARGB(255, 244, 174, 9),
                  padding: EdgeInsets.symmetric(
                      horizontal: 0.04 * screenWidth,
                      vertical: 0.01 * screenHeight),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                    side: const BorderSide(
                        color: Color.fromARGB(255, 99, 98, 98), width: 2),
                  ),
                  shadowColor: Colors.black,
                  elevation: 8,
                ),
                child: Text(
                  "Conic Section",
                  style: TextStyle(
                    fontSize: 0.04 * screenWidth,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Arial',
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
