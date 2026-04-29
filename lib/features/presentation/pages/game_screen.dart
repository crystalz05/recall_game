import 'package:flutter/material.dart';

class GameScreen extends StatelessWidget {
  const GameScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Center(child: Text("Recall Game"))),
      body: Column(
        children: [
          SizedBox(height: 48),
          Text(
            "Click any Card to start ▶️ the game ",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
          ),
          SizedBox(height: 48),
          Expanded(
            child: GridView.count(
              crossAxisCount: 2,
              mainAxisSpacing: 10, // Vertical space between items
              crossAxisSpacing: 10,
              padding: EdgeInsets.all(16),
              children: [
                CardContainer(activeColor: Colors.red),
                CardContainer(activeColor: Colors.green),
                CardContainer(activeColor: Colors.blue),
                CardContainer(activeColor: Colors.yellow),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class CardContainer extends StatefulWidget {
  final Color activeColor;
  const CardContainer({super.key, required this.activeColor});

  @override
  State<StatefulWidget> createState() {
    return _CardContainerState();
  }
}

class _CardContainerState extends State<CardContainer> {
  bool _isTapped = false;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        setState(() {
          _isTapped = true;
        });
        await Future.delayed(const Duration(milliseconds: 500));
        if (mounted) {
          setState(() {
            _isTapped = false;
          });
        }
      },
      child: Container(
        color: _isTapped
            ? widget.activeColor
            : Colors.grey.withValues(alpha: 0.2),
        height: 100,
      ),
    );
  }
}
