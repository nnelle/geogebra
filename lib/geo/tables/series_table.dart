import 'package:flutter/material.dart';
import 'package:geogebra/geo/buttom_nav/series.dart';

class SeriesTable extends StatelessWidget {
  const SeriesTable({super.key});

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
              builder: (context) =>
                  const Series(), // Replace with your Home page
            ),
          );
        },
        backgroundColor: const Color.fromARGB(255, 244, 174, 9),
        child:
            const Icon(Icons.arrow_back_ios_outlined), // Changed icon to 'home'
      ),
      body: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Row(
            children: [
              Column(
                children: [
                  Image.asset(
                    'assets/images/series_table.png',
                    fit: BoxFit.cover,
                  ),
                  // Add other vertically scrollable widgets here
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
