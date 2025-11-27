import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _pseudoController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Padding(
        padding: const EdgeInsets.all(30),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "Choisis ton pseudo",
              style: TextStyle(fontSize: 28, color: Colors.white),
            ),
            const SizedBox(height: 30),

            // Champ texte pseudo
            TextField(
              controller: _pseudoController,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.white12,
                hintText: "Ex: Seline",
                hintStyle: TextStyle(color: Colors.white54),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 30),

            // Bouton continuer
            ElevatedButton(
              onPressed: () {
                final pseudo = _pseudoController.text.trim();
                if (pseudo.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Pseudo obligatoire")),
                  );
                  return;
                }

                // Plus tard : enregistrer dans Firebase ou SharedPrefs

                Navigator.pushNamed(context, "/home", arguments: pseudo);
              },
              style: ElevatedButton.styleFrom(
                padding:
                    const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
              ),
              child: const Text("Continuer"),
            )
          ],
        ),
      ),
    );
  }
}
