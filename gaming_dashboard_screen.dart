import 'package:flutter/material.dart';
import 'game_launcher_screen.dart';
import 'fps_monitor_screen.dart';
import 'device_info_screen.dart';
import 'storage_cleaner_screen.dart';
import 'game_tools_screen.dart';
import 'app_manager_screen.dart';
import 'network_monitor_screen.dart';

class GamingDashboardScreen extends StatelessWidget {
  const GamingDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('NEXORA SPACE'),
        backgroundColor: Colors.black,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF161616),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.grey.shade800),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'STATUS SISTEM',
                    style: TextStyle(color: Colors.grey, fontSize: 12, letterSpacing: 1.2),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Optimal Gaming Mode',
                    style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Perangkat siap digunakan untuk performa maksimal.',
                    style: TextStyle(color: Colors.grey, fontSize: 13),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'FITUR UTAMA',
              style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold, letterSpacing: 1.1),
            ),
            const SizedBox(height: 12),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.3,
              children: [
                _buildMenuCard(context, 'Game Launcher', Icons.sports_esports, const GameLauncherScreen()),
                _buildMenuCard(context, 'FPS Monitor', Icons.speed, const FpsMonitorScreen()),
                _buildMenuCard(context, 'Device Info', Icons.phone_android, const DeviceInfoScreen()),
                _buildMenuCard(context, 'Storage Cleaner', Icons.cleaning_services, const StorageCleanerScreen()),
                _buildMenuCard(context, 'Game Tools', Icons.build, const GameToolsScreen()),
                _buildMenuCard(context, 'App Manager', Icons.apps, const AppManagerScreen()),
                _buildMenuCard(context, 'Network Monitor', Icons.wifi, const NetworkMonitorScreen()),
                _buildMenuCard(context, 'Dashboard', Icons.home, this),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuCard(BuildContext context, String title, IconData icon, Widget targetScreen) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF121212),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade900),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => targetScreen),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: Colors.white, size: 28),
              const SizedBox(height: 12),
              Text(
                title,
                style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
