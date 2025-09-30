import 'package:flutter/material.dart';
import '../widgets/draggable_ball.dart';
import '../widgets/target_box.dart';
import '../widgets/action_buttons.dart';

class ColorMatchingGame extends StatefulWidget {
  const ColorMatchingGame({super.key});

  @override
  State<ColorMatchingGame> createState() => _ColorMatchingGameState();
}

class _ColorMatchingGameState extends State<ColorMatchingGame> {
  // Colors for the balls
  final List<Color> ballColors = [
    Colors.red,
    Colors.blue[400]!,
    Colors.green[400]!,
  ];

  // Track which box has which color (null means empty)
  List<Color?> boxColors = [null, null, null];

  // Each box accepts only one specific color
  final List<Color> boxTargetColors = [
    Colors.red,
    Colors.blue[400]!,
    Colors.green[400]!,
  ];

  void resetGame() {
    setState(() {
      boxColors = [null, null, null];
    });
  }

  void checkAnswers() {
    bool allCorrect = true;
    for (int i = 0; i < boxColors.length; i++) {
      if (boxColors[i] != boxTargetColors[i]) {
        allCorrect = false;
        break;
      }
    }

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          allCorrect ? 'Perfect! 🎉' : 'Try Again!',
          style: const TextStyle(fontSize: 20),
        ),
        content: Text(
          allCorrect
              ? 'All colors matched correctly!'
              : 'Match each ball to its correct box!',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Physics Playground',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
        elevation: 5,
        backgroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                // Top section - Draggable colored balls
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 40),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: List.generate(
                      ballColors.length,
                          (index) => DraggableBall(color: ballColors[index]),
                    ),
                  ),
                ),

                // Bottom section - Drop target boxes
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 40),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: List.generate(3,
                          (index) => TargetBox(
                        index: index,
                        currentColor: boxColors[index],
                        targetColor: boxTargetColors[index],
                        onAccept: (color) {
                          setState(() {
                            boxColors[index] = color;
                          });
                        },
                        onRemove: () {
                          setState(() {
                            boxColors[index] = null;
                          });
                        },
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Bottom buttons
          ActionButtons(
            onReset: resetGame,
            onCheck: checkAnswers,
          ),
        ],
      ),
    );
  }
}
