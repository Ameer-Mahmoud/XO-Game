import 'package:flutter/material.dart';
import 'package:x_o/widgets/game_args.dart';
import 'package:x_o/widgets/game_btn.dart';

import '../utils/color_assets.dart';

class GameScreen extends StatefulWidget {
  static const routeName = "game";

  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  int player1Score = 0;
  int player2Score = 0;
  String message = "";
  bool gameEnded = false;

  List<String> board = ["", "", "", "", "", "", "", "", ""];
  late String selectedVector;
  late GameArgs args;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    args = ModalRoute.of(context)!.settings.arguments as GameArgs;
    selectedVector = args.selectedVector;
    if (message.isEmpty) {
      message = "${args.player1}'s Turn";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
        decoration: const BoxDecoration(
            gradient: LinearGradient(begin: Alignment.topCenter, colors: [
          AppColors.lightBlue,
          AppColors.darkBlue,
        ])),
        child: Scaffold(
          backgroundColor: Colors.transparent,
          body: SafeArea(
              child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(40),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Column(
                        children: [
                          Text(
                            args.player1,
                            style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w700,
                                color: AppColors.black),
                          ),
                          Text(
                            player1Score.toString(),
                            style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w700,
                                color: AppColors.darkBlue),
                          )
                        ],
                      ),
                      const Text(
                        "Score",
                        style: TextStyle(
                            color: AppColors.darkBlue,
                            fontSize: 30,
                            fontWeight: FontWeight.w700),
                      ),
                      Column(
                        children: [
                          Text(
                            args.player2,
                            style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w700,
                                color: AppColors.black),
                          ),
                          Text(
                            player2Score.toString(),
                            style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w700,
                                color: AppColors.darkBlue),
                          )
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  height: 25,
                ),
                Text(
                  message,
                  style: const TextStyle(
                    color: AppColors.white,
                    fontWeight: FontWeight.w700,
                    fontSize: 36,
                  ),
                ),
                const SizedBox(
                  height: 25,
                ),
                Expanded(
                  child: Container(
                      padding: const EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(40),
                      ),
                      child: Column(
                        children: [
                          Expanded(
                            child: Row(
                              children: [
                                GameBtn(
                                    index: 0,
                                    title: board[0],
                                    onClick: (i) => onBoardClick(i, args)),
                                const VerticalDivider(
                                    color: AppColors.black,
                                    thickness: 2,
                                    width: 0),
                                GameBtn(
                                    index: 1,
                                    title: board[1],
                                    onClick: (i) => onBoardClick(i, args)),
                                const VerticalDivider(
                                    color: AppColors.black,
                                    thickness: 2,
                                    width: 0),
                                GameBtn(
                                    index: 2,
                                    title: board[2],
                                    onClick: (i) => onBoardClick(i, args)),
                              ],
                            ),
                          ),
                          const Divider(
                              color: AppColors.black, thickness: 2, height: 0),
                          Expanded(
                            child: Row(
                              children: [
                                GameBtn(
                                    index: 3,
                                    title: board[3],
                                    onClick: (i) => onBoardClick(i, args)),
                                const VerticalDivider(
                                    color: AppColors.black,
                                    thickness: 2,
                                    width: 0),
                                GameBtn(
                                    index: 4,
                                    title: board[4],
                                    onClick: (i) => onBoardClick(i, args)),
                                const VerticalDivider(
                                    color: AppColors.black,
                                    thickness: 2,
                                    width: 0),
                                GameBtn(
                                    index: 5,
                                    title: board[5],
                                    onClick: (i) => onBoardClick(i, args)),
                              ],
                            ),
                          ),
                          const Divider(
                              color: AppColors.black, thickness: 2, height: 0),
                          Expanded(
                            child: Row(
                              children: [
                                GameBtn(
                                    index: 6,
                                    title: board[6],
                                    onClick: (i) => onBoardClick(i, args)),
                                const VerticalDivider(
                                    color: AppColors.black,
                                    thickness: 2,
                                    width: 0),
                                GameBtn(
                                    index: 7,
                                    title: board[7],
                                    onClick: (i) => onBoardClick(i, args)),
                                const VerticalDivider(
                                    color: AppColors.black,
                                    thickness: 2,
                                    width: 0),
                                GameBtn(
                                    index: 8,
                                    title: board[8],
                                    onClick: (i) => onBoardClick(i, args)),
                              ],
                            ),
                          ),
                        ],
                      )),
                )
              ],
            ),
          )),
        ));
  }

  int counter = 1;
  bool gameOver = false;

  void onBoardClick(int index, GameArgs args) {
    if (board[index].isNotEmpty || gameOver) return;

    setState(() {
      if (counter.isOdd) {
        board[index] = selectedVector;
        message = "${args.player2}'s Turn";
      } else {
        board[index] = selectedVector == "x" ? "o" : "x";
        message = "${args.player1}'s Turn";
      }
      counter++;

      String? winner = checkWinner();
      if (winner != null) {
        gameOver = true;
        if (winner == selectedVector) {
          player1Score++;
          message = "${args.player1} Wins ";
        } else {
          player2Score++;
          message = "${args.player2} Wins ";
        }

        Future.delayed(const Duration(seconds: 3), () {
          resetBoard();
        });
      } else if (counter > 9) {
        gameOver = true;
        message = "It's a Draw ";
        Future.delayed(const Duration(seconds: 3), () {
          resetBoard();
        });
      }
    });
  }

  String? checkWinner() {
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

    for (var pos in winningPositions) {
      String a = board[pos[0]];
      String b = board[pos[1]];
      String c = board[pos[2]];
      if (a.isNotEmpty && a == b && b == c) {
        return a;
      }
    }
    return null;
  }

  void resetBoard() {
    setState(() {
      board = ["", "", "", "", "", "", "", "", ""];
      counter = 1;
      gameOver = false;
      message = "${args.player1}'s Turn";
    });
  }
}
