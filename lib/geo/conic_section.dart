// ignore_for_file: use_build_context_synchronously

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
// import 'package:geogebra/custom_effects/custom_transition.dart';
import 'package:geogebra/menu/types_of_conics.dart';

final AudioPlayer sfxplayer = AudioPlayer();

class ConicSection extends StatelessWidget {
  const ConicSection({super.key});

  @override
  Widget build(BuildContext context) {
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
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await sfxplayer.play(AssetSource('sounds/click.mp3'), volume: 1.0);
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => const Menu(), // Replace with your Home page
            ),
          );
        },
        backgroundColor: const Color.fromARGB(255, 244, 174, 9),
        child: const Icon(Icons.home), // Changed icon to 'home'
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Background image
            Image.asset(
              'assets/images/conic.png', // Replace with your image path
              fit: BoxFit.cover,
            ),
            // Additional scrollable content
            // Simulate long content
          ],
        ),
      ),
    );
  }
}
