import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

import 'screens/login.dart';
import 'screens/home.dart';
import 'screens/avatar.dart';
import 'screens/weapon.dart';
import 'screens/lobby.dart';
import 'screens/game.dart';
import 'screens/end_game.dart';

void main() {
  runApp(const BattleRoyaleApp());
}

class BattleRoyaleApp extends StatelessWidget {
  const BattleRoyaleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      // écran de démarrage
      initialRoute: "/fireTest",
      routes: {
        "/fireTest": (context) => const FireTestScreen(),
        "/login": (context) => const LoginScreen(),
        "/home": (context) => const HomeScreen(),
        "/avatar": (context) => const AvatarScreen(),
        "/weapon": (context) => const WeaponScreen(),
        "/lobby": (context) => const LobbyScreen(),
        "/game": (context) => const GameScreen(),
        "/end": (context) => const EndGameScreen(),
      },
    );
  }
}

// 🔥 écran FIRE conservé ici :
class FireTestScreen extends StatefulWidget {
  const FireTestScreen({super.key});

  @override
  State<FireTestScreen> createState() => _FireTestScreenState();
}

class _FireTestScreenState extends State<FireTestScreen> {
  final player = AudioPlayer();

  void playPiew() {
    player.play(AssetSource('sounds/piew.mp3'));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: playPiew,
              child: const Text("🔫 FIRE"),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, "/login");
              },
              child: const Text("➡️ Continuer vers le jeu"),
            ),
          ],
        ),
      ),
    );
  }
}
