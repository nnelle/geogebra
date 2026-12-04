import 'dart:async';
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter_math_fork/flutter_math.dart';
import 'package:flutter/material.dart';
import 'package:geogebra/score/scoreboard.dart';

final AudioPlayer sfxPlayer = AudioPlayer();

class Quiz1 extends StatefulWidget {
  const Quiz1({super.key});

  @override
  State<Quiz1> createState() => _Quiz1State();
}

class _Quiz1State extends State<Quiz1> {
  int score = 0;
  int lives = 40;
  int timerCount = 10 * 60;
  String level = "";
  late Timer timer;

  List<Map<String, dynamic>> questions = [
    {
      "text": "1. What conic section is formed in FIGURE A?",
      "image": "assets/images/figure.png"
    },
    {
      "text": "2. What conic section is formed in FIGURE B?",
      "image": "assets/images/figure.png"
    },
    {
      "text":
          "3. What do you call the class of curves which oftentimes appear in nature, which have applications in other fields?"
    },
    {
      "text": "4. At what quadrant can you locate the center of the equation ",
      "equation": r"(x - 5)^2 + (y - 3)^2 = 17?"
    },
    {
      "text": "5. What is the center and radius of the circle in the equation ",
      "equation": r"x^2 + y^2 - 8x = 0?"
    },
    {
      "text":
          "6. In the illustration at the right, what is the standard equation of Circle A?",
      "image": "assets/images/figure2.jpg"
    },
    {
      "text":
          "7. In the illustration at the right, what is the standard equation of Circle B?",
      "image": "assets/images/figure3.jpg"
    },
    {
      "text": "8. Which of the following is the graph of the equation ",
      "equation": r"x^2 - 10x + y^2 = -4?"
    },
    {
      "text": "9. What is the vertex of the parabola ",
      "equation": r"(x-4)^2 = -24(y-2)?"
    },
    {
      "text": "10. What is the focal length of the parabola ",
      "equation": r"y^2 = 32(x-2)?"
    },
    {
      "text": "11. What is the standard form of a parabola with vertex at ",
      "equation": r"V (-8, 3)",
      "text2": ", and with a directrix ",
      "equation2": r"x = -10.5?"
    },
    {
      "text": "12. What is the standard form of a parabola with vertex ",
      "equation": r"V(-4, 2)",
      "text2": ", and focus ",
      "equation2": r"F(-4,-1)?"
    },
    {
      "text": "13. Given a parabola with vertex at ",
      "equation": r"(-2,3)",
      "text2": " and focus at ",
      "equation2": r"(-2,2)",
      "text3": ", what is the standard form of the parabola?"
    },
    {"text": "14. Which among the following cases shows a horizontal ellipse?"},
    {
      "text":
          "15. What is the standard equation of a vertical ellipse with center at the point ",
      "equation": r"(h, k)?"
    },
    {
      "text": "16. What is the standard equation of an ellipse with center at ",
      "equation": r"(0,0)",
      "text2": ", focus at ",
      "equation2": r"(0,3)",
      "text3": ", and vertex at ",
      "equation3": r"(0,5)?"
    },
    {
      "text": "17. What is the standard equation of an ellipse with center at ",
      "equation": r"(-2,2)",
      "text2": ", a vertex at ",
      "equation2": r"(-2,4)",
      "text3": ", and a focus at ",
      "equation3": r"(-2,3)?"
    },
    {
      "text": "18. Given the equation of an ellipse: ",
      "equation": r"x^2/169 + y^2/25 = 1",
      "text2": ", which of the following is a TRUE statement?"
    },
    {"text": "19. Which of the following is NOT a hyperbola?"},
    {
      "text":
          "20. Where must the center of a hyperbola be relative to its foci?"
    },
    {"text": "21. Which of these statements is TRUE about hyperbolas?"},
    {
      "text": "22. A hyperbola has vertices of ",
      "equation": r"(1, 9), (13, 9)",
      "text2": ", and one focus is ",
      "equation2": r"(-2, 9)",
      "text3": "what is its standard equation?"
    },
    {
      "text":
          "23. What is the center of the hyperbola that has an equation of ",
      "equation": r"(x+5)^2/16 - y^2/36 = 1?"
    },
    {
      "text":
          "24. Given its graph on the left, what is the standard equation of the hyperbola?",
      "image": "assets/images/figure4.png"
    },
    {
      "text":
          "25. Using the discriminant, what type of conic section does the equation ",
      "equation": r"12x^2 + 12y^2 + 12x + 8y + 108 = 0",
      "text2": " belong to, and what is its degenerate case?"
    },
    {
      "text": "26. Which type of conic section does the equation ",
      "equation": r"4x^2 - 9y^2 - 8x - 36y - 68 = 0",
      "text2": " belong to, and what is its degenerate case?"
    },
    {
      "text": "27. What type of conic section is the equation ",
      "equation": r"4x^2 - 4x = 32y + 159",
      "text2": " and its degenerate case?"
    },
    {
      "text":
          "28. A single-lane street 10ft wide goes through a semicircular tunnel with a radius of 9ft. What is the standard form of its equation?"
    },
    {
      "text":
          "29. A paraboloid-shaped solar cooker has a 2.4 ft diameter and 0.9 ft depth. How far is the focus from the vertex?"
    },
    {
      "text":
          "30. A radio telescope is 100 mm in diameter and 20 mm deep. Where should the receiver be placed?"
    },
    {
      "text": "31. Given the explicit formula of an arithmetic sequence ",
      "equation": r"a_n = -\frac{43}{24} + \frac{5}{3}n",
      "text2": ", what are the first five terms?"
    },
    {
      "text": "32. Given the explicit formula of a geometric sequence ",
      "equation": r"a_n = (-6)^{(n-1)}",
      "text2": ", what is the sum of the first five terms?"
    },
    {"text": "33. Which of the following given numbers is a SERIES?"},
    {"text": "34. Which of the following is NOT a geometric sequence?"},
    {
      "text": "35. In the expression ",
      "equation": r"\sum_{b=3}^{8} (2b+5)",
      "text2": ", what is the index of summation?"
    },
    {
      "text":
          "36. Using the series 4 + 5 + 6 + 7 + 8 + 9, which of the following is its sigma notation?"
    },
    {
      "text": "37. What is the correct way of expressing ",
      "equation": r"\sum_{k=1}^{6} (5k^2+4)",
      "text2": " as a sum?"
    },
    {
      "text": "38. Given the expressions ",
      "equation":
          r"\sum_{x=1}^{50} \frac{1}{x} and \sum_{x=21}^{70} \frac{1}{x-20}",
      "text2": ", are these equal? Why or why not?"
    },
    {
      "text": "39. How do you rewrite the expression ",
      "equation": r"\sum_{x=7}^{10} x(x+1)",
      "text2": " so that it starts at ",
      "equation2": r"x=0",
      "text3": "?"
    },
    {
      "text":
          "40. To access your Precalculus site, enter the code in sigma notation: 30 + 42 + 56 + 72 + 90 + 110. What is the correct sigma expression?"
    }
  ];

  List<List<Map<String, String>>> options = [
    [
      {"text": "Circle"},
      {"text": "Ellipse"},
      {"text": "Hyperbola"},
      {"text": "Parabola"},
    ],
    [
      {"text": "Circle"},
      {"text": "Ellipse"},
      {"text": "Hyperbola"},
      {"text": "Parabola"},
    ],
    [
      {"text": "Coordinate Plane"},
      {"text": "Conic Sections"},
      {"text": "Geometric Curves"},
      {"text": "Pi"},
    ],
    [
      {"text": "Q I"},
      {"text": "Q II"},
      {"text": "Q III"},
      {"text": "Q IV"},
    ],
    [
      {"text": "(0, 4) ; 4"},
      {"text": "(4, 0) ; 4"},
      {"text": "(0, 4) ; -4"},
      {"text": "(4, 0) ; -4"},
    ],
    [
      {"text": "(x + 2)² + (y + 2)² = 4"},
      {"text": "(x - 2)² + (y - 2)² = 4"},
      {"text": "(x + 2)² + (y - 2)² = 4"},
      {"text": "(x - 2)² + (y + 2)² = 4"}
    ],
    [
      {"text": "(x + 2)² + (y + 3)² = 1"},
      {"text": "(x - 2)² + (y - 3)² = 1"},
      {"text": "(x - 2)² + (y + 3)² = 1"},
      {"text": "(x + 2)² + (y - 3)² = 1"}
    ],
    [
      {"image": "assets/images/option1.png"},
      {"image": "assets/images/option2.png"},
      {"image": "assets/images/option3.png"},
      {"image": "assets/images/option4.png"},
    ],
    [
      {"text": "(4, 2)"},
      {"text": "(4, 0)"},
      {"text": "(2, 4)"},
      {"text": "(2, 0)"},
    ],
    [
      {"text": "32"},
      {"text": "16"},
      {"text": "8"},
      {"text": "4"},
    ],
    [
      {"text": "(x + 3)² = 10(y - 8)"},
      {"text": "(x + 3)² = 10(y + 8)"},
      {"text": "(y - 3)² = 10(x + 8)"},
      {"text": "(y - 3)² = 10(x - 8)"}
    ],
    [
      {"text": "(y + 4)² = -12(x + 2)"},
      {"text": "(y + 4)² = -12(x - 2)"},
      {"text": "(x + 4)² = -12(y + 2)"},
      {"text": "(x + 4)² = -12(y - 2)"}
    ],
    [
      {"text": "(y - 3)² = -4(x - 2)"},
      {"text": "(y - 3)² = -4(x + 2)"},
      {"text": "(x - 2)² = -4(y - 3)"},
      {"text": "(x + 2)² = -4(y - 3)"}
    ],
    [
      {"text": "One focus at (-1, -1) center at (-1, 1)"},
      {"text": "Vertices located at (0, ±5), foci at (0, ±3)"},
      {"text": "Vertices located at (±5, 0), foci at (±3, 0)"},
      {"text": "Covertices located at (±4, 0), foci at (0, ±3)"}
    ],
    [
      {"equation": r"\frac{(x-h)^2}{a^2} + \frac{(y-k)^2}{b^2} = 1"},
      {"equation": r"\frac{(x-h)^2}{b^2} + \frac{(y-k)^2}{a^2} = 1"},
      {"equation": r"\frac{(x-h)^2}{a^2} - \frac{(y-k)^2}{b^2} = 1"},
      {"equation": r"\frac{(x-h)^2}{b^2} - \frac{(y-k)^2}{a^2} = 1"},
    ],
    [
      {"equation": r"\frac{x^2}{25} + \frac{y^2}{9} = 1"},
      {"equation": r"\frac{x^2}{25} + \frac{y^2}{16} = 1"},
      {"equation": r"\frac{x^2}{9} + \frac{y^2}{25} = 1"},
      {"equation": r"\frac{x^2}{16} + \frac{y^2}{25} = 1"},
    ],
    [
      {"equation": r"\frac{(x+2)^2}{3} + \frac{(y-2)^2}{4} = 1"},
      {"equation": r"\frac{(x+2)^2}{4} + \frac{(y-2)^2}{3} = 1"},
      {"equation": r"\frac{(x+2)^2}{3} - \frac{(y-2)^2}{4} = 1"},
      {"equation": r"\frac{(x+2)^2}{4} - \frac{(y-2)^2}{3} = 1"},
    ],
    [
      {
        "text":
            "The center is ( 0, 0), the vertices are ( 13, 0), ( -13, 0), the covertices are ( 0, 5), (0, -5), and the foci are ( 12, 0), ( -12, 0)."
      },
      {
        "text":
            "The center is ( 0, 0), the vertices are ( 0, 13), ( 0, -13), the covertices are ( 0, 5), (0, -5), and the foci are ( 12, 0), ( -12, 0)."
      },
      {
        "text":
            "The center is ( 0, 0), the vertices are ( 13, 0), ( -13, 0), the covertices are ( 5, 0), (-5, 0), and the foci are ( 12, 0), ( -12, 0)."
      },
      {
        "text":
            "The center is ( 0, 0), the vertices are ( 13, 0), ( -13, 0), the covertices are ( 0, 5), (0, -5), and the foci are ( 0, 12) , ( 0, -12)."
      }
    ],
    [
      {"text": "lines of a basketball"},
      {"text": "binocular"},
      {"text": "projectile motion"},
      {"text": "guitar"},
    ],
    [
      {"text": "Foci is the nearest to the center."},
      {"text": "Foci and vertices have different midpoints."},
      {"text": "Center of the hyperbola is the same point of foci."},
      {
        "text":
            "The center must be the midpoint of the line segment joining the foci."
      }
    ],
    [
      {"text": "Hyperbolas consist of two similar curves."},
      {"text": "Hyperbolas cannot be graphed on a 2-dimensional grid."},
      {"text": "Hyperbolas are the only member of the conic section category."},
      {
        "text":
            "Hyperbolas are the set of all points an equal distance from the center."
      },
    ],
    [
      {"equation": r"\frac{(x+7)^2}{36} - \frac{(y-9)^2}{45} = 1"},
      {"equation": r"\frac{(x-7)^2}{45} - \frac{(y-9)^2}{36} = 1"},
      {"equation": r"\frac{(x-7)^2}{36} - \frac{(y-9)^2}{45} = 1"},
      {"equation": r"\frac{x^2}{36} - \frac{y^2}{45} = 1"}
    ],
    [
      {"text": "(-5, 0)"},
      {"text": "(0, 5)"},
      {"text": "(-4, 5)"},
      {"text": "(6, 5)"}
    ],
    [
      {"equation": r"\frac{(y+2)^2}{25} - \frac{(x-7)^2}{9} = 1"},
      {"equation": r"\frac{(y+7)^2}{25} - \frac{(x-2)^2}{9} = 1"},
      {"equation": r"\frac{(y+7)^2}{9} - \frac{(x-2)^2}{25} = 1"},
      {"equation": r"\frac{(y+2)^2}{9} - \frac{(x-7)^2}{25} = 1"}
    ],
    [
      {"text": "circle; degenerate case: point"},
      {"text": "circle; degenerate case: empty set"},
      {"text": "ellipse; degenerate case: point"},
      {"text": "parabola; degenerate case: a line"}
    ],
    [
      {"text": "ellipse; degenerate case: point"},
      {"text": "circle; degenerate case: empty set"},
      {"text": "hyperbola; degenerate case: two intersecting lines"},
      {"text": "parabola; degenerate case: a line"}
    ],
    [
      {"text": "circle; degenerate case: point"},
      {"text": "circle; degenerate case: empty set"},
      {"text": "ellipse; degenerate case: point"},
      {"text": "parabola; degenerate case: a line"}
    ],
    [
      {"equation": r"x^2-y^2=10^2"},
      {"equation": r"x^2+y^2=10^2"},
      {"equation": r"x^2-y^2=9^2"},
      {"equation": r"x^2+y^2=9^2"}
    ],
    [
      {"text": " 0.2 ft"},
      {"text": "0.4 ft"},
      {"text": "0.6 ft"},
      {"text": "0.8 ft"}
    ],
    [
      {"text": "11.25 mm"},
      {"text": "21.25mm"},
      {"text": "31.25mm"},
      {"text": "41.25mm"}
    ],
    [
      {"text": "1, 6, 36, 216, 1296"},
      {"text": "-1/8, 37/24, 77/24, 39/8, 157/24"},
      {"text": "25, 29, 33, 37, 41"},
      {"text": "1/4, 1/16, 1/64, 1/256, 1/1024"}
    ],
    [
      {"text": "165"},
      {"text": "385/24"},
      {"text": "-484"},
      {"text": "1111"}
    ],
    [
      {"text": "1, 6, 36, 216, 1296…."},
      {"text": "-1, -6, -36, -216, -1296…."},
      {"text": "-4 + -12 + -36 + -108 + -324"},
      {"text": "32, 41, 50, 59, 68…"}
    ],
    [
      {"text": "0.1, 0.01, 0.001, 0.0001…."},
      {"text": "1/4, 1/16, 1/64, 1/256, 1/1024…."},
      {"text": "3, 5, 7, 9, 11….."},
      {"text": "-1, -6, -36, -216, -1296…."}
    ],
    [
      {"text": "8"},
      {"text": "4"},
      {"text": "3"},
      {"text": "2"}
    ],
    [
      {"equation": r"\sum_{k=4}^{9} k"},
      {"equation": r"\sum_{k=1}^{6} k"},
      {"equation": r"\sum_{k=4}^{6} k^2"},
      {"equation": r"\sum_{k=1}^{9} k"}
    ],
    [
      {"text": "9 + 10 + 11 + 12 + 13 + 14 + 15"},
      {"text": "9 + 24 + 49 + 84 + 175"},
      {"text": "9 + 24 + 49 + 84 + 129 + 184"},
      {"text": "24 + 49 + 84 + 129 + 184 + 204"}
    ],
    [
      {"text": "Yes. Both are 1+1/2+  1/3+1/4+⋯ up to 70 terms."},
      {"text": "No. Both are 0+1+1/2+  1/3+1/4+⋯ up to 70 terms."},
      {"text": "Yes. Both are 1+1/2+  1/3+1/4+⋯ up to 50 terms."},
      {"text": "No. Both are 0+1+1/2+  1/3+1/4+⋯ up to 50 terms."}
    ],
    [
      {
        "text": "I will change the index of summation to 0 for me to get:",
        "equation": r"\sum_{x=0}^{10} x(x+1)"
      },
      {
        "text":
            "I will change the index of summation to 0 and the upper limit to 3 for me to get:",
        "equation": r"\sum_{x=0}^{3} x(x+1)"
      },
      {
        "text":
            "I will change the index of summation to 0, the upper limit to 3, and lastly, the 	formula to (x+7)(x+8) for me to get:",
        "equation": r"\sum_{x=0}^{3} (x+7)(x+8)"
      },
      {
        "text":
            "I will change the index of summation to 0 and the formula to (x+7)(x+8) for me to 	get:",
        "equation": r"\sum_{x=0}^{3} x(x+1)"
      }
    ],
    [
      {"equation": r"T \sum_{n=5}^{9} (30 - n)"},
      {"equation": r"\sum_{n=5}^{10} n(n+1)"},
      {"equation": r"\sum_{n=0}^{4} 3n"},
      {"equation": r"\sum_{a=1}^{4} \frac{270}{a}"}
    ]
  ];
  List<String> correctAnswers = [
    "Ellipse",
    "Circle",
    "Conic Sections",
    "Q I",
    "(0, 4) ; 4",
    "(x + 2)² + (y - 2)² = 4",
    "(x - 2)² + (y - 3)² = 1",
    "assets/images/option3.png",
    "(4, 2)",
    "8",
    "(y - 3)² = 10(x + 8)",
    "(x + 4)² = -12(y - 2)",
    "(x + 2)² = -4(y - 3)",
    "Vertices located at (±5, 0), foci at (±3, 0)",
    "\\frac{(x-h)^2}{b^2} + \\frac{(y-k)^2}{a^2} = 1",
    "\\frac{x^2}{16} + \\frac{y^2}{25} = 1",
    "\\frac{(x+2)^2}{3} + \\frac{(y-2)^2}{4} = 1",
    "The center is ( 0, 0), the vertices are ( 13, 0), ( -13, 0), the covertices are ( 0, 5), (0, -5), and the foci are ( 12, 0), ( -12, 0).",
    "projectile motion",
    "The center must be the midpoint of the line segment joining the foci.",
    "Hyperbolas consist of two similar curves.",
    "\\frac{(x+7)^2}{36} - \\frac{(y-9)^2}{45} = 1",
    "(-5, 0)",
    "\\frac{(y+2)^2}{25} - \\frac{(x-7)^2}{9} = 1",
    "circle; degenerate case: point",
    "hyperbola; degenerate case: two intersecting lines",
    "ellipse; degenerate case: point",
    "x^2+y^2=9^2",
    "0.4 ft",
    "31.25mm",
    "-1/8, 37/24, 77/24, 39/8, 157/24",
    "1111",
    "-4 + -12 + -36 + -108 + -324",
    "3, 5, 7, 9, 11…..",
    "3",
    "\\sum_{k=4}^{9} k",
    "9 + 24 + 49 + 84 + 129 + 184",
    "Yes. Both are 1+1/2+  1/3+1/4+⋯ up to 50 terms.",
    "I will change the index of summation to 0, the upper limit to 3, and lastly, the 	formula to (x+7)(x+8) for me to get: \\sum_{x=0}^{3} (x+7)(x+8)",
    "\\sum_{n=5}^{10} n(n+1)",
  ];
  String? selectedAnswer;
  List<String?> selectedAnswers = [];
  int questionIndex = 0;
  bool submitClicked = false;

  @override
  void initState() {
    super.initState();
    // Initialize selectedAnswers list with null values
    selectedAnswers = List<String?>.filled(questions.length, null);
    startGame();
  }

  void startGame() {
    questionIndex = 0; // Reset question index

    // Start the timer
    timer = Timer.periodic(const Duration(seconds: 1), (Timer t) {
      setState(() {
        if (timerCount > 0) {
          timerCount--;
        } else {
          endGame();
        }
      });
    });
  }

  Widget renderAnswer(String answer) {
    final hasMathSymbols = RegExp(r'[\\^_=\*/]').hasMatch(answer);
    return hasMathSymbols
        ? Math.tex(answer, textStyle: const TextStyle(fontSize: 16))
        : Text(answer, style: const TextStyle(fontSize: 16));
  }

  void checkAnswer() {
    if (selectedAnswer == null) {
      // Show a warning if no option is selected
      showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: const Text("Opss!"),
            content: const Text("Please choose an option before submitting."),
            actions: <Widget>[
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop(); // Close the dialog
                },
                child: const Text("OK"),
              ),
            ],
          );
        },
      );
      return; // Exit the method if no option is selected
    }
    String correctAnswer = correctAnswers[questionIndex];
    selectedAnswers[questionIndex] = selectedAnswer; // Update selected answer

    if (selectedAnswer == correctAnswer) {
      // Correct answer
      setState(() {
        score++;
      });

      sfxPlayer.play(AssetSource('sounds/correct.wav'), volume: 1.0);

      if (submitClicked) {
        showDialog(
          context: context,
          builder: (BuildContext context) {
            return AlertDialog(
              title: const Row(
                children: [
                  Icon(Icons.check,
                      color: Colors.green), // Green checkmark icon
                  Text(" Correct!"),
                ],
              ),
              content: const Text("You selected the correct answer!"),
              actions: <Widget>[
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pop(); // Close the dialog
                  },
                  child: const Text("OK"),
                ),
              ],
            );
          },
        );
      }
    } else {
      // Incorrect answer
      setState(() {
        lives--; // Decrement lives count
        if (lives <= 0) {
          // Check if lives reach zero
          endGame(); // End the game if lives reach zero
          return;
        }
      });

      sfxPlayer.play(AssetSource('sounds/wrong.wav'), volume: 1.0);

      if (submitClicked) {
        showDialog(
          context: context,
          builder: (BuildContext context) {
            return AlertDialog(
              title: const Row(
                children: [
                  Icon(Icons.clear, color: Colors.red), // Red X mark icon
                  Text(" Incorrect!"),
                ],
              ),
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text("You selected the wrong answer."),
                  const Text("The correct answer is:"),
                  renderAnswer(correctAnswer),
                ],
              ),
              actions: <Widget>[
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pop(); // Close the dialog
                  },
                  child: const Text("OK"),
                ),
              ],
            );
          },
        );
      }
    }
    selectedAnswer = null;
    // Move to the next question if available
    if (questionIndex < 39) {
      questionIndex++;
    } else {
      endGame();
    }
  }

  void endGame() {
    // Cancel the timer
    timer.cancel();

    // Populate answeredQuestions list
    List<AnsweredQuestion> answeredQuestionsList = [];
    for (int i = 0; i < questions.length; i++) {
      Map<String, dynamic> question = questions[i];
      String questionText =
          question["text"] ?? "Unknown question"; // Extract text from the map
      String correctAnswer = correctAnswers[i];
      String chosenAnswer = selectedAnswers[i] ?? "Not answered";

      answeredQuestionsList.add(AnsweredQuestion(
        question: questionText, // Pass extracted question text
        selectedAnswer: chosenAnswer,
        chosenAnswer: chosenAnswer,
        correctAnswer: correctAnswer,
        answeredQuestions: answeredQuestionsList,
      ));
    }

    // Extract only the question texts from the list of maps
    List<String> questionTexts = questions
        .map((q) => q["text"] as String? ?? "Unknown question")
        .toList();

// Navigate to the scoreboard page
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => ScoreBoar(
          score: score,
          totalQuestions: questions.length,
          livesLeft: lives,
          timeLeft: timerCount,
          level: "Geometry",
          questions: questionTexts, // Pass extracted question texts
          selectedAnswers: selectedAnswers,
          correctAnswers: correctAnswers,
          answeredQuestions: answeredQuestionsList,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    int minutes = timerCount ~/ 60; // Calculate minutes
    int seconds = timerCount % 60; // Calculate seconds

    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    // ignore: deprecated_member_use
    return WillPopScope(
      onWillPop: () async => false, // Prevent back button press
      child: Scaffold(
        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(0),
          child: AppBar(
            automaticallyImplyLeading: false,
            backgroundColor: const Color.fromARGB(255, 173, 180, 185),
            elevation: 0,
          ),
        ),
        body: Stack(
          children: [
            // Background Image
            Positioned.fill(
              child: Container(
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage('assets/images/temp.png'),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),

            // Scrollable Content
            SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 0.08 * screenWidth),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(height: 0.05 * screenHeight), // Spacing

                    // Score, Timer, Lives Row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Column(
                          children: [
                            Text(
                              'Score: $score',
                              style: TextStyle(
                                fontSize: 0.05 * screenWidth,
                                fontStyle: FontStyle.italic,
                                color: Colors.green,
                              ),
                            ),
                          ],
                        ),
                        Column(
                          children: [
                            Text(
                              '$minutes:${seconds.toString().padLeft(2, '0')}',
                              style: TextStyle(
                                fontSize: 0.08 * screenWidth,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                        // Column(
                        //   children: [
                        //     Text(
                        //       'Lives: $lives',
                        //       style: TextStyle(
                        //         fontSize: 0.05 * screenWidth,
                        //         fontStyle: FontStyle.italic,
                        //         color: Colors.red,
                        //       ),
                        //     ),
                        //   ],
                        // ),
                      ],
                    ),

                    SizedBox(height: 0.04 * screenHeight), // Spacing

                    // Question Section
                    Text(
                      questions[questionIndex]['text'] ?? 'Unknown Question',
                      style: TextStyle(
                        fontSize: 0.08 * screenWidth,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    // Display image if available
                    if (questions[questionIndex]['image'] != null)
                      Padding(
                        padding: EdgeInsets.symmetric(vertical: 8),
                        child: Image.asset(
                          questions[questionIndex]['image'],
                          width: 0.5 * screenWidth, // Adjust width dynamically
                        ),
                      ),

                    if (questions[questionIndex]['equation'] != null)
                      Math.tex(
                        questions[questionIndex]['equation'] ?? '',
                        textStyle: TextStyle(
                          fontSize: 0.05 * screenWidth,
                          color: Colors.cyanAccent,
                        ),
                      ),

                    Text(
                      questions[questionIndex]['text2'] ?? '',
                      style: TextStyle(
                        fontSize: 0.06 * screenWidth,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                      textAlign: TextAlign.center,
                    ),

                    if (questions[questionIndex]['equation2'] != null)
                      Math.tex(
                        questions[questionIndex]['equation2'] ?? '',
                        textStyle: TextStyle(
                          fontSize: 0.05 * screenWidth,
                          color: Colors.cyanAccent,
                        ),
                      ),

                    Text(
                      questions[questionIndex]['text3'] ?? '',
                      style: TextStyle(
                        fontSize: 0.06 * screenWidth,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                      textAlign: TextAlign.center,
                    ),

                    if (questions[questionIndex]['equation3'] != null)
                      Math.tex(
                        questions[questionIndex]['equation3'] ?? '',
                        textStyle: TextStyle(
                          fontSize: 0.05 * screenWidth,
                          color: Colors.cyanAccent,
                        ),
                      ),

                    SizedBox(height: 0.0001 * screenHeight), // Spacing

                    // Options Section
                    Column(
                      children:
                          List.generate(options[questionIndex].length, (index) {
                        Map<String, String> option =
                            options[questionIndex][index];
                        String optionLetter = String.fromCharCode(
                            97 + index); // 'a', 'b', 'c', 'd'
                        String optionText = option["text"] ?? "";
                        String optionEquation = option["equation"] ?? "";
                        String optionImage = option["image"] ?? "";

                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedAnswer = optionText.isNotEmpty
                                  ? optionText
                                  : optionEquation.isNotEmpty
                                      ? optionEquation
                                      : optionImage; //
                            });
                          },
                          child: Container(
                            margin: EdgeInsets.symmetric(
                                vertical: 0.015 * screenHeight),
                            padding: EdgeInsets.all(12.0),
                            decoration: BoxDecoration(
                              color: selectedAnswer == optionText ||
                                      selectedAnswer == optionEquation ||
                                      selectedAnswer == optionImage
                                  ? Colors.green.shade300
                                  : Colors.blueGrey.shade800,
                              borderRadius: BorderRadius.circular(15),
                              border: Border.all(
                                color: selectedAnswer == optionText ||
                                        selectedAnswer == optionEquation ||
                                        selectedAnswer == optionImage
                                    ? Colors.greenAccent
                                    : Colors.white,
                              ),
                            ),
                            child: Row(
                              children: [
                                // Option Letter (A, B, C, D)
                                Container(
                                  width: 0.10 * screenWidth,
                                  height: 0.10 * screenWidth,
                                  decoration: BoxDecoration(
                                    color: selectedAnswer == optionText ||
                                            selectedAnswer == optionEquation ||
                                            selectedAnswer == optionImage
                                        ? Colors.green
                                        : Colors.yellow,
                                    borderRadius: BorderRadius.circular(15),
                                  ),
                                  child: Center(
                                    child: Text(
                                      optionLetter.toUpperCase(),
                                      style: TextStyle(
                                        fontSize: 0.06 * screenWidth,
                                        fontWeight:
                                            selectedAnswer == optionText ||
                                                    selectedAnswer ==
                                                        optionEquation ||
                                                    selectedAnswer ==
                                                        optionImage
                                                ? FontWeight.bold
                                                : FontWeight.normal,
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(width: 0.05 * screenWidth),

                                // Render Text and Equations
                                Expanded(
                                  child: Wrap(
                                    children: [
                                      if (optionText.isNotEmpty)
                                        Text(
                                          optionText,
                                          style: TextStyle(
                                            fontSize: 0.05 * screenWidth,
                                            fontWeight:
                                                selectedAnswer == optionText
                                                    ? FontWeight.bold
                                                    : FontWeight.normal,
                                            color: Colors.white,
                                          ),
                                        ),
                                      if (optionEquation.isNotEmpty)
                                        Math.tex(
                                          optionEquation,
                                          textStyle: TextStyle(
                                            fontSize: 0.05 * screenWidth,
                                            color: const Color.fromARGB(
                                                255, 255, 255, 255),
                                          ),
                                        ),
                                      if (optionImage.isNotEmpty)
                                        Image.asset(
                                          optionImage,
                                          width: 0.7 * screenWidth,
                                          height: 0.4 * screenHeight,
                                          fit: BoxFit.contain,
                                        ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }),
                    ),

                    SizedBox(height: 0.15 * screenHeight), // Extra spacing
                  ],
                ),
              ),
            ),

            // Submit Button Positioned at the Bottom
            Positioned(
              bottom: 20,
              left: 0,
              right: 0,
              child: Center(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                    backgroundColor: Colors.blue,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  onPressed: () {
                    setState(() {
                      submitClicked = true;
                      checkAnswer();
                    });
                  },
                  child: Text(
                    'Submit',
                    style: TextStyle(
                      fontSize: 0.05 * screenWidth,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
