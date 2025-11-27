import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Récupération du pseudo passé depuis LoginScreen
    final pseudo = ModalRoute.of(context)?.settings.arguments as String? ?? "Joueur";

    return Scaffold(
      backgroundColor: Colors.black,
      body: Padding(
        padding: const EdgeInsets.all(30),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Text(
              "Bienvenue $pseudo 👋",
              style: const TextStyle(fontSize: 28, color: Colors.white),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 40),

            // Bouton Créer une partie
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, "/lobby", arguments: {
                  "mode": "create",
                  "pseudo": pseudo,
                });
              },
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 60),
              ),
              child: const Text("Créer une partie"),
            ),

            const SizedBox(height: 20),

            // Bouton Rejoindre une partie
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, "/lobby", arguments: {
                  "mode": "join",
                  "pseudo": pseudo,
                });
              },
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 60),
              ),
              child: const Text("Rejoindre une partie"),
            ),

            const SizedBox(height: 20),

            // Bouton Avatar
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, "/avatar", arguments: pseudo);
              },
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 60),
                backgroundColor: Colors.deepPurple,
              ),
              child: const Text("Avatar"),
            ),

            const SizedBox(height: 20),

            // Bouton Armes
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, "/weapon", arguments: pseudo);
              },
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 60),
                backgroundColor: Colors.orange,
              ),
              child: const Text("Choisir une arme"),
            ),
          ],
        ),
      ),
    );
  }
}
