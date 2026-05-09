import 'package:flutter/material.dart';
import 'package:x_o/utils/color_assets.dart';
import 'package:x_o/utils/images_assets.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:x_o/widgets/game_args.dart';
import 'package:x_o/widgets/game_screen.dart';
import 'package:x_o/widgets/text_field.dart';

class HomeScreen extends StatefulWidget {
  static const routeName = "home";

  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController player1Controller = TextEditingController();
  final TextEditingController player2Controller = TextEditingController();

  String selectedVector = "";

  @override
  void dispose() {
    player1Controller.dispose();
    player2Controller.dispose();
    super.dispose();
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
          child: SingleChildScrollView(
            child: Column(children: [
              Stack(alignment: Alignment.topCenter, children: [
                SizedBox(
                    width: double.infinity,
                    child: Image.asset(
                      AppImages.backGround,
                      fit: BoxFit.cover,
                    )),
                const Text(
                  "Tic-Tac-Toe",
                  style: TextStyle(
                    color: AppColors.white,
                    fontSize: 40,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                Positioned(
                  bottom: 100,
                  left: 0,
                  right: 0,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      TheTextField(
                        hintText: "Player 1’s Name",
                        controller: player1Controller,
                      ),
                      const SizedBox(height: 10),
                      TheTextField(
                        hintText: "Player 2’s Name",
                        controller: player2Controller,
                      ),
                    ],
                  ),
                ),
              ]),
              Column(
                children: [
                  const Text(
                    "Pick who goes first?",
                    style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w500,
                        color: AppColors.white),
                  ),
                  const SizedBox(
                    height: 17,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        InkWell(
                          splashColor: Colors.transparent,
                          highlightColor: Colors.transparent,
                          onTap: () {
                            setState(() {
                              String player1 = player1Controller.text.trim();
                              String player2 = player2Controller.text.trim();
                              if (player1.isEmpty) player1 = "Player 1";
                              if (player2.isEmpty) player2 = "Player 2";
                              selectedVector = "x";
                              Navigator.pushNamed(context, GameScreen.routeName,
                                  arguments: GameArgs(
                                      player1: player1,
                                      player2: player2,
                                      selectedVector: selectedVector));
                            });
                          },
                          child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 39, vertical: 39),
                              decoration: BoxDecoration(
                                color: selectedVector == "x"
                                    ? AppColors.lightBlue
                                    : AppColors.white,
                                borderRadius: BorderRadius.circular(32),
                              ),
                              child: SvgPicture.asset(
                                AppImages.x,
                                height: 86,
                                width: 86,
                              )),
                        ),
                        InkWell(
                          splashColor: Colors.transparent,
                          highlightColor: Colors.transparent,
                          onTap: () {
                            setState(() {
                              String player1 = player1Controller.text.trim();
                              String player2 = player2Controller.text.trim();
                              if (player1.isEmpty) player1 = "Player 1";
                              if (player2.isEmpty) player2 = "Player 2";
                              selectedVector = "o";
                              Navigator.pushNamed(context, GameScreen.routeName,
                                  arguments: GameArgs(
                                      player1: player1,
                                      player2: player2,
                                      selectedVector: selectedVector));
                            });
                          },
                          child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 39, vertical: 39),
                              decoration: BoxDecoration(
                                color: selectedVector == "o"
                                    ? AppColors.lightBlue
                                    : AppColors.white,
                                borderRadius: BorderRadius.circular(32),
                              ),
                              child: SvgPicture.asset(
                                AppImages.o,
                                height: 86,
                                width: 86,
                              )),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ]),
          ),
        ),
      ),
    );
  }
}
