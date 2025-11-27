import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import '../widgets/killfeed_widget.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  int hp = 100;
  int ammo = 10;
  int playersLeft = 8;

  List<String> killfeed = [];
  final player = AudioPlayer(); // 🔊 ajout du lecteur audio

  void simulateFire() {
  if (ammo <= 0) return;

  // 🔊 Son
  player.play(AssetSource('sounds/piew.mp3'));

  // 🔫 Ammo
  setState(() {
    ammo--;
  });

  // 👤 Récupère le pseudo réel
  final pseudo =
      ModalRoute.of(context)?.settings.arguments as String? ?? "Joueur";

  // 🎯 Choix aléatoire d'une cible
  final List<String> randomTargets = [
    "Lucas",
    "Matteo",
    "Mathis",
    "Paul",
    "Arthur"
  ];
  randomTargets.shuffle();
  final target = randomTargets.first;

  // ☠ Killfeed dynamique
  addKillfeed("$pseudo → $target");
}



  void addKillfeed(String msg) {
    setState(() {
      killfeed.insert(0, msg);
    });

    Future.delayed(const Duration(seconds: 4), () {
      if (killfeed.contains(msg)) {
        killfeed.remove(msg);
        if (mounted) setState(() {});
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final pseudo =
        ModalRoute.of(context)?.settings.arguments as String? ?? "Joueur";

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // --- Killfeed ---
          Positioned(
            top: 20,
            left: 20,
            child: KillfeedWidget(messages: killfeed),
          ),

          // --- HUD ---
          Positioned(
            bottom: 20,
            left: 20,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("❤️ Vie : $hp",
                    style: const TextStyle(color: Colors.white, fontSize: 22)),
                Text("🔫 Munitions : $ammo",
                    style: const TextStyle(color: Colors.white, fontSize: 22)),
                Text("🧍 Joueurs restants : $playersLeft",
                    style: const TextStyle(color: Colors.white, fontSize: 22)),
              ],
            ),
          ),

          // --- FIRE ---
          Positioned(
            bottom: 30,
            right: 30,
            child: ElevatedButton(
              onPressed: simulateFire,
              child: const Text("🔥 FIRE"),
            ),
          ),
        ],
      ),
    );
  }
}
