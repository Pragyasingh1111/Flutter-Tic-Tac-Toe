import 'package:flutter/material.dart';

import 'dart:math';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Tic Tac Toe',
      theme: ThemeData(useMaterial3: true),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // Stores X and O positions
  List<String> board = List<String>.filled(9, '');

  // Tracks whose turn it is
  bool isPlayerTurn = true;

  String gameMessage = 'Your Turn (X)';

  bool gameOver = false;

  // Stores scores
  int playerScore = 0;
  int computerScore = 0;
  int drawScore = 0;

  void playerMove(int index) {
    if (board[index] == '' && isPlayerTurn && !gameOver) {
      setState(() {
        board[index] = 'X';
      });

      String result = checkWinner();

      if (result != '') {
        showResult(result);
      } else {
        setState(() {
          isPlayerTurn = false;
          gameMessage = 'Computer is thinking...';
        });

        computerMove();
      }
    }
  }

  void computerMove() {
    Future.delayed(const Duration(milliseconds: 700), () {
      if (!mounted || gameOver) {
        return;
      }

      List<int> emptyCells = [];

      for (int i = 0; i < 9; i++) {
        if (board[i] == '') {
          emptyCells.add(i);
        }
      }

      if (emptyCells.isNotEmpty) {
        int randomIndex = Random().nextInt(emptyCells.length);
        int selectedCell = emptyCells[randomIndex];

        setState(() {
          board[selectedCell] = 'O';
        });

        String result = checkWinner();

        if (result != '') {
          showResult(result);
        } else {
          setState(() {
            isPlayerTurn = true;
            gameMessage = 'Your Turn (X)';
          });
        }
      }
    });
  }

  String checkWinner() {
    List<List<int>> winningPositions = [
      [0, 1, 2],
      [3, 4, 5],
      [6, 7, 8],
      [0, 3, 6],
      [1, 4, 7],
      [2, 5, 8],
      [0, 4, 8],
      [2, 4, 6],
    ];

    for (var position in winningPositions) {
      String first = board[position[0]];

      if (first != '' &&
          first == board[position[1]] &&
          first == board[position[2]]) {
        return first;
      }
    }

    if (!board.contains('')) {
      return 'Draw';
    }

    return '';
  }

  void showResult(String result) {
    String title = '';
    String message = '';

    setState(() {
      gameOver = true;

      if (result == 'X') {
        gameMessage = 'You Won!';
        playerScore++;
        title = 'Congratulations! 🎉';
        message = 'You won the game!';
      } else if (result == 'O') {
        gameMessage = 'Computer Won!';
        computerScore++;
        title = 'Game Over!';
        message = 'Computer won this round!';
      } else {
        gameMessage = "It's a Draw!";
        drawScore++;
        title = 'Well Played!';
        message = "It's a draw!";
      }
    });

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: const Color(0xFF252545),
          title: Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          content: Text(
            message,
            style: const TextStyle(color: Colors.white70, fontSize: 16),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                restartGame();
              },
              child: const Text(
                'Play Again',
                style: TextStyle(
                  color: Color(0xFF42D9FF),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  void restartGame() {
    setState(() {
      board = List<String>.filled(9, '');
      isPlayerTurn = true;
      gameOver = false;
      gameMessage = 'Your Turn (X)';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF101124),

      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF101124), Color(0xFF202044), Color(0xFF17172F)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),

        child: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              children: [
                const SizedBox(height: 35),

                ShaderMask(
                  shaderCallback: (bounds) {
                    return const LinearGradient(
                      colors: [
                        Color(0xFF42D9FF),
                        Color(0xFF9B7BFF),
                        Color(0xFFFF5C9D),
                      ],
                    ).createShader(bounds);
                  },
                  child: const Text(
                    'TIC TAC TOE',
                    style: TextStyle(
                      fontSize: 36,
                      fontWeight: FontWeight.w900,
                      color: Colors.white,
                      letterSpacing: 5,
                      shadows: [
                        Shadow(color: Color(0xFF42D9FF), blurRadius: 15),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 8),

                const Text(
                  'CHALLENGE YOUR MIND',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFFFFD166),
                    letterSpacing: 4,
                    shadows: [Shadow(color: Color(0xFFFFD166), blurRadius: 12)],
                  ),
                ),

                const SizedBox(height: 35),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    children: [
                      Expanded(
                        child: buildScoreCard(
                          'YOU',
                          'X',
                          playerScore.toString(),
                          const Color(0xFF42D9FF),
                        ),
                      ),

                      const SizedBox(width: 10),

                      Expanded(
                        child: buildScoreCard(
                          'DRAWS',
                          '-',
                          drawScore.toString(),
                          Colors.white,
                        ),
                      ),

                      const SizedBox(width: 10),

                      Expanded(
                        child: buildScoreCard(
                          'CPU',
                          'O',
                          computerScore.toString(),
                          const Color(0xFFFF5C9D),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 15),

                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 22,
                    vertical: 9,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF252545),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: const Color(0xFF42D9FF),
                      width: 1.2,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF42D9FF).withValues(alpha: 0.2),
                        blurRadius: 10,
                      ),
                    ],
                  ),
                  child: Text(
                    gameMessage,
                    style: const TextStyle(
                      color: Color(0xFF42D9FF),
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1,
                    ),
                  ),
                ),
                const SizedBox(height: 10),

                Center(
                  child: SizedBox(
                    width: 355,
                    height: 355,

                    child: GridView.builder(
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: 9,

                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 3,
                            crossAxisSpacing: 12,
                            mainAxisSpacing: 12,
                            childAspectRatio: 1,
                          ),

                      itemBuilder: (context, index) {
                        return GestureDetector(
                          onTap: () {
                            playerMove(index);
                          },

                          child: Container(
                            decoration: BoxDecoration(
                              color: const Color(0xFF252545),
                              borderRadius: BorderRadius.circular(18),
                              border: Border.all(
                                color: const Color(0xFF484078),
                                width: 1.5,
                              ),
                            ),

                            child: Center(
                              child: Text(
                                board[index],
                                style: TextStyle(
                                  fontSize: 55,
                                  fontWeight: FontWeight.bold,
                                  color: board[index] == 'X'
                                      ? const Color(0xFF42D9FF)
                                      : const Color(0xFFFF5C9D),
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),

                const SizedBox(height: 12),

                ElevatedButton(
                  onPressed: restartGame,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF42D9FF),
                    foregroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 30,
                      vertical: 15,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'Restart Game',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

Widget buildScoreCard(
  String title,
  String symbol,
  String score,
  Color accentColor,
) {
  return Container(
    padding: const EdgeInsets.symmetric(vertical: 10),
    decoration: BoxDecoration(
      color: const Color(0xFF252545),
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: const Color(0xFF484078)),
    ),

    child: SingleChildScrollView(
      child: Column(
        children: [
          Text(
            title,
            style: TextStyle(
              color: accentColor,
              fontSize: 15,
              fontWeight: FontWeight.bold,
              letterSpacing: 1,
            ),
          ),

          const SizedBox(height: 8),

          Text(
            score,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),

          Text(
            symbol,
            style: TextStyle(
              color: accentColor,
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    ),
  );
}
