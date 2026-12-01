import 'package:flutter/material.dart';

class GameLauncherScreen extends StatelessWidget {
  const GameLauncherScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> games = [
      {'name': 'Mobile Legends', 'genre': 'MOBA'},
      {'name': 'PUBG Mobile', 'genre': 'Battle Royale'},
      {'name': 'Free Fire', 'genre': 'Battle Royale'},
      {'name': 'Genshin Impact', 'genre': 'RPG'},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('GAME LAUNCHER')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: games.length,
        itemBuilder: (context, index) {
          final game = games[index];
          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            decoration: BoxDecoration(
              color: const Color(0xFF141414),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey.shade900),
            ),
            child: ListTile(
              leading: const Icon(Icons.sports_esports, color: Colors.white),
              title: Text(game['name']!, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              subtitle: Text(game['genre']!, style: const TextStyle(color: Colors.grey)),
              trailing: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.black,
                ),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Membuka ${game['name']}...')),
                  );
                },
                child: const Text('Mulai'),
              ),
            ),
          );
        },
      ),
    );
  }
}
