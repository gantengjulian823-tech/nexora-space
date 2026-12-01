import 'package:flutter/material.dart';

class GameToolsScreen extends StatelessWidget {
  const GameToolsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('GAME TOOLS')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildToolCard('Timer Gaming', 'Pengatur waktu sesi bermain game.'),
          _buildToolCard('Catatan Konfigurasi', 'Simpan pengaturan sensitivitas dan DPI game.'),
          _buildToolCard('Pengaturan Suara', 'Akses cepat kontrol volume sistem.'),
        ],
      ),
    );
  }

  Widget _buildToolCard(String title, String subtitle) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF141414),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade900),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          Text(subtitle, style: const TextStyle(color: Colors.grey, fontSize: 13)),
        ],
      ),
    );
  }
}
