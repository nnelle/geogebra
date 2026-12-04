import 'package:flutter/material.dart';
import 'package:geogebra/menu/types_of_conics.dart';

class MoreExamples extends StatelessWidget {
  const MoreExamples({super.key});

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
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => const Menu(), // Replace with your Home page
            ),
          );
        },
        backgroundColor: const Color.fromARGB(255, 244, 174, 9),
        child:
            const Icon(Icons.arrow_back_ios_outlined), // Changed icon to 'home'
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Background image
            Image.asset(
              'assets/images/more_problems.png', // Replace with your image path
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
