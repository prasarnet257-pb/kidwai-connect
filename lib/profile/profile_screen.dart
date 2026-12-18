import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/auth_service.dart';
import '../configuration/constants.dart';
import '../configuration/app_localization.dart';
import '../widgets/status_badge.dart';
import 'edit_profile_screen.dart';
import '../admin/admin_dashboard_screen.dart';
import '../marketplace/shopkeeper_dashboard_screen.dart';
import '../authentication/login_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authService = Provider.of<AuthService>(context);
    final localization = Provider.of<AppLocalization>(context);
    final user = authService.currentUser;

    final isGuest = user == null || user.role == AppConstants.roleGuest;

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Resident Profile'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: isGuest
            ? Column(
                children: [
                  const SizedBox(height: 30),
                  const Icon(Icons.account_circle_outlined, size: 80, color: Colors.grey),
                  const SizedBox(height: 16),
                  const Text(
                    'Guest User (Unauthenticated)',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Login with your mobile number to view resident directory, submit complaints, and place shop orders.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: AppConstants.textMuted),
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const LoginScreen()),
                      );
                    },
                    child: const Text('LOGIN / REGISTER RESIDENT'),
                  ),
                ],
              )
            : Column(
                children: [
                  Center(
                    child: CircleAvatar(
                      radius: 46,
                      backgroundColor: AppConstants.lightGreenBg,
                      backgroundImage: user.photoUrl.isNotEmpty ? NetworkImage(user.photoUrl) : null,
                      child: user.photoUrl.isEmpty
                          ? const Icon(Icons.person, size: 46, color: AppConstants.primaryGreen)
                          : null,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    user.fullName,
                    style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppConstants.textDark),
                  ),
                  const SizedBox(height: 4),
                  StatusBadge(status: user.role),
                  const SizedBox(height: 24),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppConstants.cardBorderColor),
                    ),
                    child: Column(
                      children: [
                        _buildRow(Icons.domain, 'Tower Number', user.towerNumber),
                        const Divider(),
                        _buildRow(Icons.door_front_door_outlined, 'Flat Number', user.flatNumber),
                        const Divider(),
                        _buildRow(Icons.phone_android, 'Mobile Number', user.phoneNumber),
                        const Divider(),
                        _buildRow(Icons.badge_outlined, 'Category', user.residentCategory),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  if (user.isAdmin) ...[
                    ListTile(
                      leading: const Icon(Icons.admin_panel_settings, color: AppConstants.primaryGreen),
                      title: const Text('RWA Admin Panel', style: TextStyle(fontWeight: FontWeight.bold)),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const AdminDashboardScreen()),
                        );
                      },
                    ),
                    const Divider(),
                  ],
                  if (user.isShopkeeper) ...[
                    ListTile(
                      leading: const Icon(Icons.storefront, color: AppConstants.secondaryGreen),
                      title: const Text('Shopkeeper Management Portal', style: TextStyle(fontWeight: FontWeight.bold)),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const ShopkeeperDashboardScreen()),
                        );
                      },
                    ),
                    const Divider(),
                  ],
                  ListTile(
                    leading: const Icon(Icons.edit_outlined, color: AppConstants.primaryGreen),
                    title: const Text('Edit Profile & Consent Settings'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const EditProfileScreen()),
                      );
                    },
                  ),
                  const Divider(),
                  ListTile(
                    leading: const Icon(Icons.language_outlined, color: AppConstants.primaryGreen),
                    title: Text(localization.getText('switch_language')),
                    trailing: const Icon(Icons.swap_horiz),
                    onTap: () {
                      final newLang = localization.isHindi ? 'en' : 'hi';
                      localization.setLanguage(newLang);
                    },
                  ),
                  const Divider(),
                  ListTile(
                    leading: const Icon(Icons.logout, color: AppConstants.accentRed),
                    title: const Text('Logout', style: TextStyle(color: AppConstants.accentRed, fontWeight: FontWeight.bold)),
                    onTap: () async {
                      await authService.signOut();
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Logged out successfully.')),
                      );
                    },
                  ),
                ],
              ),
      ),
    );
  }

  Widget _buildRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Icon(icon, color: AppConstants.primaryGreen, size: 20),
          const SizedBox(width: 12),
          Text(label, style: const TextStyle(color: AppConstants.textMuted)),
          const Spacer(),
          Text(value.isNotEmpty ? value : 'N/A', style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
