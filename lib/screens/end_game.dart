import 'package:flutter/material.dart';

class EndGameScreen extends StatelessWidget {
  const EndGameScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text("Fin de Partie", style: TextStyle(fontSize: 26)),
      ),
    );
  }
}
