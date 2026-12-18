import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../configuration/app_localization.dart';
import 'dashboard_home_screen.dart';
import '../residents/residents_directory_screen.dart';
import '../marketplace/marketplace_screen.dart';
import '../domestic_services/services_directory_screen.dart';
import '../profile/profile_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const DashboardHomeScreen(),
    const ResidentsDirectoryScreen(),
    const MarketplaceScreen(),
    const ServicesDirectoryScreen(),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final localization = Provider.of<AppLocalization>(context);

    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(
            icon: const Icon(Icons.dashboard_outlined),
            activeIcon: const Icon(Icons.dashboard),
            label: localization.getText('home'),
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.people_outline),
            activeIcon: const Icon(Icons.people),
            label: localization.getText('directory'),
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.storefront_outlined),
            activeIcon: const Icon(Icons.storefront),
            label: localization.getText('marketplace'),
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.handyman_outlined),
            activeIcon: const Icon(Icons.handyman),
            label: localization.getText('services'),
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.person_outline),
            activeIcon: const Icon(Icons.person),
            label: localization.getText('profile'),
          ),
        ],
      ),
    );
  }
}
