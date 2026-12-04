import 'package:flutter/material.dart';
import 'package:flutter_math_fork/flutter_math.dart';
import 'package:geogebra/menu/menu.dart';
import 'package:geogebra/menu/types_of_conics.dart';

class AnsweredQuestion {
  final String question;
  final String selectedAnswer;
  final String chosenAnswer;
  final String correctAnswer;
  final List<AnsweredQuestion> answeredQuestions;

  AnsweredQuestion({
    required this.question,
    required this.selectedAnswer,
    required this.chosenAnswer,
    required this.correctAnswer,
    required this.answeredQuestions,
  });
}

class ScoreBoar extends StatelessWidget {
  final int score;
  final int totalQuestions;
  final int livesLeft;
  final int timeLeft;
  final String level;
  final List<String> questions;
  final List<String?> selectedAnswers;
  final List<String> correctAnswers;

  final List<AnsweredQuestion> answeredQuestions;
  // Add this

  const ScoreBoar({
    super.key,
    required this.score,
    required this.totalQuestions,
    required this.livesLeft,
    required this.timeLeft,
    required this.level,
    required this.questions,
    required this.selectedAnswers,
    required this.correctAnswers,
    required this.answeredQuestions, // Add this
  });

  bool containsMath(String text) {
    return text.contains(r'\') || // Latex escape character
        text.contains('^') ||
        text.contains('_') ||
        text.contains(r'\frac') ||
        text.contains(r'\sqrt') ||
        text.contains('{') ||
        text.contains('}');
  }

  bool isImage(String value) {
    return value.endsWith('.png') ||
        value.endsWith('.jpg') ||
        value.endsWith('.jpeg') ||
        value.endsWith('.gif');
  }

  void navigateToLevel(BuildContext context) {
    if (level == "Pre Test") {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const MenuPage()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    int minutes = timeLeft ~/ 60; // Calculate minutes
    int seconds = timeLeft % 60; // Calculate seconds

    // int displayedLives = livesLeft <= 0 ? 0 : livesLeft;

    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(0), // Adjust height here
        child: AppBar(
          automaticallyImplyLeading: false, // Removes the back button

          backgroundColor: const Color.fromARGB(
              255, 160, 191, 213), // Customize the app bar color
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
        child: const Icon(Icons.home), // Changed icon to 'home'
      ),
      body: Stack(
        children: [
          // Background image
          Positioned.fill(
            child: Image.asset(
              'assets/images/temp3.jpg', // Replace with your background image path
              fit: BoxFit.cover,
            ),
          ),

          Center(
            child: Container(
              margin: EdgeInsets.fromLTRB(
                0.07 * screenWidth, // Adjusted left margin
                0.03 * screenHeight, // Adjusted top margin
                0.07 * screenWidth, // Adjusted right margin
                0.1 * screenHeight, // Adjusted bottom margin
              ),
              padding: const EdgeInsets.all(5.0),
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    // ignore: deprecated_member_use
                    color: const Color.fromARGB(255, 7, 132, 5).withOpacity(.4),
                    spreadRadius: 5,
                    blurRadius: 5,
                    offset: const Offset(-3, 3),
                  ),
                ],
                borderRadius: BorderRadius.circular(15.0),
                gradient: LinearGradient(
                  colors: [
                    // ignore: deprecated_member_use
                    const Color.fromARGB(255, 230, 236, 238).withOpacity(0.8),
                    const Color.fromARGB(255, 116, 184, 236),
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  stops: const [0.0, 1.0],
                ),
                border: Border.all(
                  color: const Color.fromARGB(255, 249, 247, 251),
                  width: 3,
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    ' $level',
                    style: TextStyle(
                        fontSize: 0.050 * screenWidth, // Responsive font size
                        fontWeight: FontWeight.bold,
                        fontFamily: 'regular',
                        color: const Color.fromARGB(255, 73, 73, 71)),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Column(
                        children: [
                          Text(
                            'Correct Answers: $score',
                            style: TextStyle(
                              fontSize: 0.035 * screenWidth,
                              fontFamily: 'regular',
                              color: const Color.fromARGB(
                                  255, 3, 98, 71), // Responsive font size
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            'Total Questions: ${answeredQuestions.length}',
                            style: TextStyle(
                              fontSize: 0.035 * screenWidth,
                              fontFamily: 'regular',
                              color: const Color.fromARGB(
                                  255, 34, 4, 89), // Responsive font size
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                          // const SizedBox(height: 10),
                          // Text(
                          //   'Lives left: $displayedLives',
                          //   style: TextStyle(
                          //     fontSize:
                          //         0.025 * screenWidth, // Responsive font size
                          //     fontStyle: FontStyle.italic,
                          //   ),
                          // ),
                          const SizedBox(height: 10),
                          Text(
                            'Time left: $minutes:${seconds.toString().padLeft(2, '0')}',
                            style: TextStyle(
                              fontSize:
                                  0.035 * screenWidth, // Responsive font size
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Expanded(
                    child: ListView.builder(
                      itemCount: answeredQuestions.length,
                      itemBuilder: (context, index) {
                        final answeredQuestion = answeredQuestions[index];

                        return Center(
                          child: ListTile(
                            title: Column(
                              children: [
                                containsMath(answeredQuestion.question)
                                    ? Math.tex(
                                        answeredQuestion
                                            .question, // Latex equation
                                        textStyle: TextStyle(
                                          fontSize: 0.030 * screenWidth,
                                        ),
                                      )
                                    : Text(
                                        answeredQuestion
                                            .question, // Regular text
                                        style: TextStyle(
                                          fontSize: 0.030 * screenWidth,
                                        ),
                                        textAlign: TextAlign.center,
                                      ),
                                const SizedBox(height: 5),

                                containsMath(answeredQuestion.selectedAnswer)
                                    ? Math.tex(
                                        r"\begin{aligned} \text{Selected: } &" +
                                            answeredQuestion.selectedAnswer +
                                            r"\end{aligned}",
                                        textStyle: TextStyle(
                                          fontSize: 0.030 * screenWidth,
                                          fontWeight: FontWeight.bold,
                                          color: const Color.fromARGB(
                                              255, 228, 59, 59),
                                        ),
                                      )
                                    : isImage(answeredQuestion.selectedAnswer)
                                        ? Column(
                                            children: [
                                              const Text(
                                                'Selected:',
                                                style: TextStyle(
                                                    fontSize: 15,
                                                    fontWeight:
                                                        FontWeight.bold),
                                                selectionColor: Color.fromARGB(
                                                    255, 228, 59, 59),
                                              ),
                                              Image.asset(
                                                answeredQuestion.selectedAnswer,
                                                width: 100,
                                                height: 100,
                                                fit: BoxFit.cover,
                                              ),
                                            ],
                                          )
                                        : Text(
                                            'Selected: ${answeredQuestion.selectedAnswer}',
                                            style: TextStyle(
                                              fontSize: 0.030 * screenWidth,
                                              fontWeight: FontWeight.bold,
                                              color: const Color.fromARGB(
                                                  255, 228, 59, 59),
                                            ),
                                            textAlign: TextAlign.center,
                                          ),

                                const SizedBox(height: 5),

                                // Display Correct Answer (Supports Both Text & Images)
                                containsMath(answeredQuestion.correctAnswer)
                                    ? Math.tex(
                                        r"\begin{aligned} \text{Correct: } &" +
                                            answeredQuestion.correctAnswer +
                                            r"\end{aligned}",
                                        textStyle: TextStyle(
                                          fontSize: 0.030 * screenWidth,
                                          fontWeight: FontWeight.bold,
                                          color: const Color.fromARGB(
                                              255, 2, 97, 3),
                                        ),
                                      )
                                    : isImage(answeredQuestion.correctAnswer)
                                        ? Column(
                                            children: [
                                              const Text(
                                                'Correct:',
                                                style: TextStyle(
                                                    fontSize: 15,
                                                    fontWeight:
                                                        FontWeight.bold),
                                                selectionColor: Color.fromARGB(
                                                    255, 2, 97, 3),
                                              ),
                                              Image.asset(
                                                answeredQuestion.correctAnswer,
                                                width: 100,
                                                height: 100,
                                                fit: BoxFit.cover,
                                              ),
                                            ],
                                          )
                                        : Text(
                                            'Correct: ${answeredQuestion.correctAnswer}',
                                            style: TextStyle(
                                              fontSize: 0.030 * screenWidth,
                                              fontWeight: FontWeight.bold,
                                              color: const Color.fromARGB(
                                                  255, 2, 97, 3),
                                            ),
                                            textAlign: TextAlign.center,
                                          ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Buttons at the bottom
          // Positioned(
          //   left: 0,
          //   right: 0,
          //   bottom: 5,
          //   child: Padding(
          //     padding: EdgeInsets.all(0.02 * screenWidth), // Responsive padding
          //     child: Column(
          //       mainAxisSize: MainAxisSize.min,
          //       children: [
          //         SizedBox(height: 0.65 * screenHeight),
          //         ElevatedButton(
          //           onPressed: () {
          //             Navigator.of(context).push(
          //               PageRouteBuilder(
          //                 transitionDuration: const Duration(
          //                     milliseconds: 400), // Set the transition duration
          //                 pageBuilder:
          //                     (context, animation, secondaryAnimation) {
          //                   return const MenuPage();
          //                 },
          //                 transitionsBuilder:
          //                     (context, animation, secondaryAnimation, child) {
          //                   const begin = Offset(0.0, 1.0);
          //                   const end = Offset.zero;
          //                   const curve = Curves.ease;
          //                   var tween = Tween(begin: begin, end: end)
          //                       .chain(CurveTween(curve: curve));
          //                   var offsetAnimation = animation.drive(tween);
          //                   return SlideTransition(
          //                     position: offsetAnimation,
          //                     child: child,
          //                   );
          //                 },
          //               ),
          //             );
          //           },
          //           style: ElevatedButton.styleFrom(
          //             backgroundColor: const Color.fromARGB(
          //                 255, 3, 28, 155), // Set the button color here
          //             padding: EdgeInsets.all(0.0 * screenHeight),
          //           ),
          //           child: Padding(
          //             padding: EdgeInsets.all(0.01 * screenHeight),
          //             child: Text(
          //               'Back to Menu',
          //               style: TextStyle(
          //                 color: const Color.fromARGB(255, 245, 245, 244),
          //                 fontFamily: 'Regular',
          //                 fontSize: 0.027 * screenHeight, // Text size
          //               ),
          //             ),
          //           ),
          //         ),
          //       ],
          //     ),
          //   ),
          // ),
        ],
      ),
    );
  }
}
