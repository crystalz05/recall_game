import 'package:flutter/material.dart';
import 'package:recall_game/features/presentation/pages/game_screen.dart';

class RecallGameApp extends StatelessWidget {
  const RecallGameApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Recall GAme",
      theme: ThemeData.light(),
      home: GameScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}