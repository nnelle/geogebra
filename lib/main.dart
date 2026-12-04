import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:geogebra/geo/geo_page.dart';
import 'package:geogebra/splash_screen.dart';

// Global audio player instance
final AudioPlayer player = AudioPlayer();
final AudioPlayer sfxplayer = AudioPlayer();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Set player to loop and play the background audio
  await player.setReleaseMode(ReleaseMode.loop);
  await player.setVolume(0.4); // 0.0 to 1.0
  await player.play(AssetSource('sounds/soft.mp3'));

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashScreen(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/frontpage.png'),
            fit: BoxFit.cover,
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                padding: EdgeInsets.all(0.04 * screenHeight),
                child: Text(
                  '',
                  style: TextStyle(
                    fontSize: 0.030 * screenHeight,
                    fontFamily: 'Regular',
                    fontWeight: FontWeight.bold,
                    color: const Color.fromARGB(255, 10, 10, 10),
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 0.1 * screenWidth),
                child: Text(
                  "",
                  style: TextStyle(
                    fontSize: 0.020 * screenHeight,
                    fontFamily: 'Regular',
                    color: const Color.fromARGB(255, 33, 2, 47),
                  ),
                  textAlign: TextAlign.justify,
                ),
              ),
              SizedBox(
                height: 0.7 * screenHeight,
              ),
              ElevatedButton(
                onPressed: () async {
                  await sfxplayer.play(AssetSource('sounds/click.mp3'),
                      volume: 1.0);

                  // ignore: use_build_context_synchronously
                  Navigator.of(context).push(
                    PageRouteBuilder(
                      transitionDuration: const Duration(
                          milliseconds: 400), // Set the transition duration
                      pageBuilder: (context, animation, secondaryAnimation) {
                        return const GeometryPage();
                      },
                      transitionsBuilder:
                          (context, animation, secondaryAnimation, child) {
                        const begin = Offset(0.0, 1.0);
                        const end = Offset.zero;
                        const curve = Curves.ease;
                        var tween = Tween(begin: begin, end: end)
                            .chain(CurveTween(curve: curve));
                        var offsetAnimation = animation.drive(tween);
                        return SlideTransition(
                          position: offsetAnimation,
                          child: child,
                        );
                      },
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  foregroundColor: Colors.black,
                  backgroundColor: const Color.fromARGB(255, 244, 174, 9),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                child: Padding(
                  padding: EdgeInsets.all(0.0001 * screenHeight),
                  child: Text(
                    "Let's Start",
                    style: TextStyle(
                      color: const Color.fromARGB(255, 51, 51, 34),
                      fontFamily: 'regular',
                      fontSize: 0.06 * screenWidth, // Text size
                    ),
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
