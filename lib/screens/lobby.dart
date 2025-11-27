import 'package:flutter/material.dart';

class LobbyScreen extends StatefulWidget {
  const LobbyScreen({super.key});

  @override
  State<LobbyScreen> createState() => _LobbyScreenState();
}

class _LobbyScreenState extends State<LobbyScreen> {
  bool isReady = false;

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)?.settings.arguments as Map?;
    final String pseudo = args?["pseudo"] ?? "Joueur";
    final String mode = args?["mode"] ?? "create";

    final bool isHost = mode == "create";

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Text(
          isHost ? "Lobby (Hôte)" : "Lobby (Rejoindre)",
          style: const TextStyle(color: Colors.white),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Text(
              "Pseudo : $pseudo",
              style: const TextStyle(color: Colors.white, fontSize: 22),
            ),
            const SizedBox(height: 20),

            Text(
              isHost
                  ? "Tu as créé une partie. Les autres joueurs peuvent te rejoindre."
                  : "Tu rejoins une partie...",
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.white70, fontSize: 18),
            ),

            const SizedBox(height: 40),

            // Bouton PRÊT
            ElevatedButton(
              onPressed: () {
                setState(() {
                  isReady = !isReady;
                });
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: isReady ? Colors.green : Colors.grey,
                minimumSize: const Size(double.infinity, 55),
              ),
              child: Text(
                isReady ? "Prêt ✔" : "Pas prêt ❌",
                style: const TextStyle(fontSize: 20),
              ),
            ),

            const SizedBox(height: 40),

            if (isHost)
              ElevatedButton(
                onPressed: () {
                  // Lancer la partie → aller à l'écran Game
                  Navigator.pushNamed(context, "/game", arguments: pseudo);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  minimumSize: const Size(double.infinity, 55),
                ),
                child: const Text("🚀 Lancer la partie"),
              ),

            if (!isHost)
              const Text(
                "En attente que l’hôte lance la partie...",
                style: TextStyle(color: Colors.white54, fontSize: 16),
              ),
          ],
        ),
      ),
    );
  }
}
