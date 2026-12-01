import 'package:flutter/material.dart';

class AppManagerScreen extends StatelessWidget {
  const AppManagerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('APP MANAGER')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xFF141414),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey.shade900),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('MANAJEMEN APLIKASI', style: TextStyle(color: Colors.grey, fontSize: 12)),
              SizedBox(height: 8),
              Text(
                'Fitur ini menampilkan informasi aplikasi terinstal yang diizinkan oleh sistem Android.',
                style: TextStyle(color: Colors.white, fontSize: 14),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
