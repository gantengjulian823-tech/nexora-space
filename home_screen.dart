import 'package:flutter/material.dart';
import 'gaming_dashboard_screen.dart';
import 'game_launcher_screen.dart';
import 'device_info_screen.dart';
import 'storage_cleaner_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    const GamingDashboardScreen(),
    const GameLauncherScreen(),
    const DeviceInfoScreen(),
    const StorageCleanerScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        backgroundColor: const Color(0xFF0D0D0D),
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard_rounded),
            label: 'Dashboard',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.sports_esports_rounded),
            label: 'Games',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.phone_android_rounded),
            label: 'Device',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.cleaning_services_rounded),
            label: 'Storage',
          ),
        ],
      ),
    );
  }
}
