import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/auth_service.dart';
import '../configuration/constants.dart';
import '../screens/main_screen.dart';

class VerificationPendingScreen extends StatelessWidget {
  const VerificationPendingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authService = Provider.of<AuthService>(context);

    return Scaffold(
      backgroundColor: AppConstants.backgroundLight,
      appBar: AppBar(
        title: const Text('RWA Approval Status'),
        automaticallyImplyLeading: false,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                decoration: const BoxDecoration(
                  color: Color(0xFFFFF3E0),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.hourglass_top_rounded,
                  size: 64,
                  color: Color(0xFFE65100),
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                'Registration Submitted!',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: AppConstants.textDark,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'Thank you, ${authService.currentUser?.fullName ?? 'Resident'}.\n'
                'Your flat details (${authService.currentUser?.towerNumber} - ${authService.currentUser?.flatNumber}) '
                'have been forwarded to RWA Executive Committee for verification.',
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 14, color: AppConstants.textMuted, height: 1.4),
              ),
              const SizedBox(height: 32),
              ElevatedButton.icon(
                icon: const Icon(Icons.dashboard_outlined),
                label: const Text('PROCEED TO HOME DASHBOARD'),
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => const MainScreen()),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
