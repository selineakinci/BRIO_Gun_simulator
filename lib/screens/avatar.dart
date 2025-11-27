import 'package:flutter/material.dart';

class AvatarScreen extends StatefulWidget {
  const AvatarScreen({super.key});

  @override
  State<AvatarScreen> createState() => _AvatarScreenState();
}

class _AvatarScreenState extends State<AvatarScreen> {
  String selectedAvatar = "";

  // liste des avatars sous forme d’emojis
  final List<String> avatars = ["😎", "👽", "🤖", "🐱", "🐺", "👾"];

  @override
  Widget build(BuildContext context) {
    final pseudo =
        ModalRoute.of(context)?.settings.arguments as String? ?? "Joueur";

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Text("Avatar de $pseudo"),
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: avatars.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: 20,
          mainAxisSpacing: 20,
        ),
        itemBuilder: (context, index) {
          String avatar = avatars[index];
          bool isSelected = selectedAvatar == avatar;

          return GestureDetector(
            onTap: () {
              setState(() {
                selectedAvatar = avatar;
              });
            },
            child: Container(
              decoration: BoxDecoration(
                color: isSelected ? Colors.purple : Colors.white12,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: isSelected ? Colors.white : Colors.white24,
                  width: 2,
                ),
              ),
              child: Center(
                child: Text(
                  avatar,
                  style: const TextStyle(fontSize: 40),
                ),
              ),
            ),
          );
        },
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(20),
        child: ElevatedButton(
          onPressed: () {
            if (selectedAvatar.isEmpty) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Choisis un avatar")),
              );
              return;
            }

            Navigator.pop(context, selectedAvatar);
          },
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.all(20),
          ),
          child: const Text("Valider"),
        ),
      ),
    );
  }
}
