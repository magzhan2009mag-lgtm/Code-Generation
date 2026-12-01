import 'package:flutter/material.dart';

enum LiveState { alive, dead, unknown }

LiveState liveStateFrom(String status) => switch (status.toLowerCase()) {
      'alive' => LiveState.alive,
      'dead' => LiveState.dead,
      _ => LiveState.unknown,
    };

class CharacterStatus extends StatelessWidget {
  const CharacterStatus({super.key, required this.liveState});

  final LiveState liveState;

  @override
  Widget build(BuildContext context) {
    final (color, text) = switch (liveState) {
      LiveState.alive => (Colors.lightGreenAccent, 'Alive'),
      LiveState.dead => (Colors.redAccent, 'Dead'),
      LiveState.unknown => (Colors.white60, 'Unknown'),
    };
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.circle, size: 10, color: color),
        const SizedBox(width: 6),
        Text(text),
      ],
    );
  }
}
