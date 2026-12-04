import 'package:flutter/material.dart';
import 'package:geogebra/geo/tables/hyperbola_table1.4.dart';
import 'package:geogebra/geo/tables/hyperbola_table1.5.dart';
import 'package:geogebra/menu/types_of_conics.dart';

class Hyperbola extends StatelessWidget {
  const Hyperbola({super.key});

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
      floatingActionButton: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          FloatingActionButton(
            heroTag: 'info_btn',
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => const Hyperbola3(),
                ),
              );
            },
            backgroundColor: Colors.blueAccent,
            child: const Text(
              "Table\n1.4",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Color.fromARGB(255, 255, 255, 255),
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 16),
          FloatingActionButton(
            heroTag: 'info',
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => const Hyperbola4(),
                ),
              );
            },
            backgroundColor: Colors.blueAccent,
            child: const Text(
              "Table\n1.5",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Color.fromARGB(255, 255, 255, 255),
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 16),
          FloatingActionButton(
            heroTag: 'btn',
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => const Menu(),
                ),
              );
            },
            backgroundColor: const Color.fromARGB(255, 244, 174, 9),
            child: const Icon(Icons.arrow_back_ios_outlined),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Background image
            Image.asset(
              'assets/images/hyperbola.png', // Replace with your image path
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
