import 'package:flutter/material.dart';
import 'package:geogebra/custom_effects/custom_transition.dart';
import 'package:geogebra/geo/geo_page.dart';
import 'package:geogebra/trigo/trigo_page.dart';

class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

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
                onPressed: () {
                  Navigator.of(context).push(
                    CustomPageRoute(child: const GeometryPage()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  foregroundColor: const Color.fromARGB(255, 15, 15, 15),
                  backgroundColor: const Color.fromARGB(255, 244, 174, 9),
                  padding: EdgeInsets.symmetric(
                      horizontal: 0.13 * screenWidth,
                      vertical: 0.02 * screenHeight),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                    side: const BorderSide(color: Colors.white, width: 2),
                  ),
                  shadowColor: Colors.black,
                  elevation: 8,
                ),
                child: Text(
                  "Geometry",
                  style: TextStyle(
                    fontSize: 0.06 * screenWidth,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Arial',
                  ),
                ),
              ),
              SizedBox(height: 0.03 * screenHeight),
              ElevatedButton(
                onPressed: () {
                  Navigator.of(context).push(
                    CustomPageRoute(child: const TrigonometryPage()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  foregroundColor: const Color.fromARGB(255, 15, 15, 15),
                  backgroundColor: const Color.fromARGB(255, 244, 174, 9),
                  padding: EdgeInsets.symmetric(
                      horizontal: 0.13 * screenWidth,
                      vertical: 0.02 * screenHeight),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                    side: const BorderSide(color: Colors.white, width: 2),
                  ),
                  shadowColor: Colors.black,
                  elevation: 8,
                ),
                child: Text(
                  "Trigonometry",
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
    );
  }
}
