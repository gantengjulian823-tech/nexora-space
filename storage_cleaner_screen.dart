import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';

class StorageCleanerScreen extends StatefulWidget {
  const StorageCleanerScreen({super.key});

  @override
  State<StorageCleanerScreen> createState() => _StorageCleanerScreenState();
}

class _StorageCleanerScreenState extends State<StorageCleanerScreen> {
  String _storageInfo = 'Memuat informasi penyimpanan...';

  @override
  void initState() {
    super.initState();
    _checkStorage();
  }

  Future<void> _checkStorage() async {
    try {
      final directory = await getApplicationDocumentsDirectory();
      setState(() {
        _storageInfo = 'Direktori Aplikasi:\n${directory.path}';
      });
    } catch (e) {
      setState(() {
        _storageInfo = 'Gagal memuat informasi penyimpanan.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('STORAGE CLEANER')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF141414),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade900),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('INFORMASI PENYIMPANAN AMAN', style: TextStyle(color: Colors.grey, fontSize: 12)),
                  const SizedBox(height: 10),
                  Text(_storageInfo, style: const TextStyle(color: Colors.white, fontSize: 13)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
