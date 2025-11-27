import 'package:flutter/material.dart';

class KillfeedWidget extends StatelessWidget {
  final List<String> messages;
  const KillfeedWidget({super.key, required this.messages});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: messages
          .take(4)
          .map(
            (msg) => Container(
              margin: const EdgeInsets.only(bottom: 5),
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.6),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(
                msg,
                style: const TextStyle(color: Colors.white, fontSize: 14),
              ),
            ),
          )
          .toList(),
    );
  }
}
