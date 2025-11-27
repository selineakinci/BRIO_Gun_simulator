import 'package:flutter/material.dart';

class WeaponScreen extends StatefulWidget {
  const WeaponScreen({super.key});

  @override
  State<WeaponScreen> createState() => _WeaponScreenState();
}

class _WeaponScreenState extends State<WeaponScreen> {
  String selectedWeapon = "";

  Widget weaponButton(String weaponName, String emoji) {
    final bool selected = selectedWeapon == weaponName;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedWeapon = weaponName;
        });
      },
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 10),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: selected ? Colors.orange : Colors.white12,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: selected ? Colors.orangeAccent : Colors.white30,
            width: 2,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("$emoji  ", style: const TextStyle(fontSize: 28)),
            Text(
              weaponName,
              style: TextStyle(
                fontSize: 24,
                color: selected ? Colors.black : Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pseudo =
        ModalRoute.of(context)?.settings.arguments as String? ?? "Joueur";

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text("Choisis ton arme"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            weaponButton("Pistolet", "🔫"),
            weaponButton("Fusil Laser", "🔵"),
            weaponButton("Sniper", "🎯"),

            const SizedBox(height: 40),

            ElevatedButton(
              onPressed: () {
                if (selectedWeapon.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Choisis une arme")),
                  );
                  return;
                }

                Navigator.pop(context, selectedWeapon);
              },
              child: const Text("Valider"),
            ),
          ],
        ),
      ),
    );
  }
}
