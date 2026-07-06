import 'package:flutter/material.dart';

void main() {
  runApp(const BonkBoardApp());
}

class BonkBoardApp extends StatelessWidget {
  const BonkBoardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bonk Board',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.red),
      ),
      home: const BonkBoardHomePage(),
    );
  }
}

class BonkBoardHomePage extends StatelessWidget {
  const BonkBoardHomePage({super.key});

  static const List<Npc> npcs = [
    Npc(name: 'Mira the Guard', currentHp: 18, maxHp: 18, status: 'Alive'),
    Npc(name: 'Old Bram', currentHp: 4, maxHp: 12, status: 'Unconscious'),
    Npc(name: 'Ashfang', currentHp: 0, maxHp: 22, status: 'Dead'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bonk Board'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: npcs.length,
        separatorBuilder: (context, index) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          return NpcCard(npc: npcs[index]);
        },
      ),
    );
  }
}

class Npc {
  const Npc({
    required this.name,
    required this.currentHp,
    required this.maxHp,
    required this.status,
  });

  final String name;
  final int currentHp;
  final int maxHp;
  final String status;
}

class NpcCard extends StatelessWidget {
  const NpcCard({super.key, required this.npc});

  final Npc npc;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(npc.name, style: textTheme.titleLarge),
            const SizedBox(height: 12),
            Text('HP: ${npc.currentHp} / ${npc.maxHp}'),
            const SizedBox(height: 8),
            Text('Status: ${npc.status}'),
          ],
        ),
      ),
    );
  }
}
