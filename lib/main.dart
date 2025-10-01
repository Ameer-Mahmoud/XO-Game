
import 'package:flutter/material.dart';
import 'package:x_o/widgets/game_screen.dart';
import 'package:x_o/widgets/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(

      title: "x_o",
      debugShowCheckedModeBanner: false,
      routes:{
        HomeScreen.routeName:(context) => HomeScreen(),
        GameScreen.routeName:(context) => GameScreen(),
      },
      initialRoute:HomeScreen.routeName ,
    );
  }
}
