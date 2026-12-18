import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../configuration/constants.dart';
import '../configuration/app_localization.dart';
import '../services/auth_service.dart';
import '../services/firestore_service.dart';
import '../widgets/custom_card.dart';
import '../widgets/search_bar_widget.dart';
import '../widgets/responsive_builder.dart';
import 'search_screen.dart';
import '../rwa_executive/rwa_executive_screen.dart';
import '../residents/residents_directory_screen.dart';
import '../domestic_services/services_directory_screen.dart';
import '../marketplace/marketplace_screen.dart';
import '../marketplace/vendor_price_list_screen.dart';
import '../notices/notices_screen.dart';
import '../complaints/complaints_screen.dart';
import 'emergency_screen.dart';
import 'events_screen.dart';
import 'documents_screen.dart';
import 'rwa_info_screen.dart';
import '../admin/admin_dashboard_screen.dart';
import '../authentication/login_screen.dart';

class DashboardHomeScreen extends StatelessWidget {
  const DashboardHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final localization = Provider.of<AppLocalization>(context);
    final authService = Provider.of<AuthService>(context);
    final firestoreService = Provider.of<FirestoreService>(context);

    final recentNotice = firestoreService.notices.isNotEmpty
        ? firestoreService.notices.first
        : null;

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              localization.getText('society_name'),
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
            ),
            Text(
              localization.getText('society_subtitle'),
              style: const TextStyle(fontSize: 11, color: Colors.white70),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.language),
            tooltip: localization.getText('switch_language'),
            onPressed: () {
              final newLang = localization.isHindi ? 'en' : 'hi';
              localization.setLanguage(newLang);
            },
          ),
          if (authService.currentUser != null && authService.currentUser!.isAdmin)
            IconButton(
              icon: const Icon(Icons.admin_panel_settings),
              tooltip: 'Admin Panel',
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const AdminDashboardScreen()),
                );
              },
            ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Search Bar
              SearchBarWidget(
                readOnly: true,
                onChanged: (_) {},
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const SearchScreen()),
                  );
                },
                hintText: localization.getText('search_placeholder'),
              ),
              const SizedBox(height: 16),

              // Quick Notice Banner
              if (recentNotice != null)
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const NoticesScreen()),
                    );
                  },
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppConstants.lightGreenBg,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppConstants.primaryGreen, width: 1),
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: const BoxDecoration(
                            color: AppConstants.primaryGreen,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.campaign, color: Colors.white, size: 20),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  const Text(
                                    'LATEST NOTICE',
                                    style: TextStyle(
                                      fontSize: 10,
                                      fontWeight: FontWeight.bold,
                                      color: AppConstants.primaryGreen,
                                    ),
                                  ),
                                  const Spacer(),
                                  Text(
                                    recentNotice.datePublished,
                                    style: const TextStyle(fontSize: 10, color: AppConstants.textMuted),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 2),
                              Text(
                                recentNotice.title,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                  color: AppConstants.textDark,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Icon(Icons.chevron_right, color: AppConstants.primaryGreen),
                      ],
                    ),
                  ),
                ),
              const SizedBox(height: 20),

              const Text(
                'Society Services & Directory',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppConstants.textDark,
                ),
              ),
              const SizedBox(height: 12),

              // 14 Dashboard Grid Cards
              ResponsiveBuilder(
                mobile: _buildGrid(context, crossAxisCount: 3, localization: localization, authService: authService),
                tablet: _buildGrid(context, crossAxisCount: 4, localization: localization, authService: authService),
              ),
              const SizedBox(height: 20),

              // RWA Banner & Contact
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [AppConstants.primaryGreen, AppConstants.secondaryGreen],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.verified_user, color: Colors.white, size: 36),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text(
                            'RWA Official Support Desk',
                            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15),
                          ),
                          SizedBox(height: 2),
                          Text(
                            'Connected digital community for all Type 5 residents.',
                            style: TextStyle(color: Colors.white70, fontSize: 12),
                          ),
                        ],
                      ),
                    ),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: AppConstants.primaryGreen,
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      ),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const RwaInfoScreen()),
                        );
                      },
                      child: const Text('INFO', style: TextStyle(fontSize: 12)),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildGrid(
    BuildContext context, {
    required int crossAxisCount,
    required AppLocalization localization,
    required AuthService authService,
  }) {
    final items = [
      // 1. RWA Executive Committee (Public)
      _DashboardItem(
        title: localization.getText('executive_committee'),
        icon: Icons.groups_rounded,
        iconColor: const Color(0xFF1E88E5),
        bgColor: const Color(0xFFE3F2FD),
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const RwaExecutiveScreen()),
        ),
      ),
      // 2. Residents Directory (Verified Resident Restricted)
      _DashboardItem(
        title: localization.getText('residents_directory'),
        icon: Icons.badge_outlined,
        iconColor: const Color(0xFF43A047),
        bgColor: const Color(0xFFE8F5E9),
        onTap: () => _checkAuthAndNavigate(
          context,
          authService,
          const ResidentsDirectoryScreen(),
          'Residents Directory is restricted to verified Type 5 residents.',
        ),
      ),
      // 3. Domestic Help Services (Verified Resident Restricted)
      _DashboardItem(
        title: localization.getText('domestic_help'),
        icon: Icons.cleaning_services_rounded,
        iconColor: const Color(0xFFFB8C00),
        bgColor: const Color(0xFFFFF3E0),
        onTap: () => _checkAuthAndNavigate(
          context,
          authService,
          const ServicesDirectoryScreen(),
          'Domestic Help directory is accessible to verified residents only.',
        ),
      ),
      // 4. Plumbers & Electricians (Verified Resident Restricted)
      _DashboardItem(
        title: localization.getText('plumbers_electricians'),
        icon: Icons.plumbing_rounded,
        iconColor: const Color(0xFFD81B60),
        bgColor: const Color(0xFFFCE4EC),
        onTap: () => _checkAuthAndNavigate(
          context,
          authService,
          const ServicesDirectoryScreen(initialCategory: 'Plumbers'),
          'Maintenance directory is accessible to verified residents only.',
        ),
      ),
      // 5. Society Shops & Marketplace (Public)
      _DashboardItem(
        title: localization.getText('marketplace_shops'),
        icon: Icons.storefront_rounded,
        iconColor: const Color(0xFF8E24AA),
        bgColor: const Color(0xFFF3E5F5),
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const MarketplaceScreen()),
        ),
      ),
      // 6. Fruits & Vegetables (Public)
      _DashboardItem(
        title: localization.getText('fruits_vegetables'),
        icon: Icons.eco_rounded,
        iconColor: const Color(0xFF2E7D32),
        bgColor: const Color(0xFFE8F5E9),
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const VendorPriceListScreen()),
        ),
      ),
      // 7. Grocery & Daily Needs (Public)
      _DashboardItem(
        title: localization.getText('grocery_daily'),
        icon: Icons.local_grocery_store_rounded,
        iconColor: const Color(0xFF00897B),
        bgColor: const Color(0xFFE0F2F1),
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const MarketplaceScreen(initialCategory: 'Grocery Stores')),
        ),
      ),
      // 8. Medical Stores (Public)
      _DashboardItem(
        title: localization.getText('medical_stores'),
        icon: Icons.local_pharmacy_rounded,
        iconColor: const Color(0xFFE53935),
        bgColor: const Color(0xFFFFEBEE),
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const MarketplaceScreen(initialCategory: 'Medical Stores')),
        ),
      ),
      // 9. Society Notices & Announcements (Public)
      _DashboardItem(
        title: localization.getText('notices'),
        icon: Icons.campaign_rounded,
        iconColor: const Color(0xFF3949AB),
        bgColor: const Color(0xFFE8EAF6),
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const NoticesScreen()),
        ),
      ),
      // 10. Complaints & Suggestions (Resident Restricted)
      _DashboardItem(
        title: localization.getText('complaints'),
        icon: Icons.report_problem_rounded,
        iconColor: const Color(0xFFF57C00),
        bgColor: const Color(0xFFFFF3E0),
        onTap: () => _checkAuthAndNavigate(
          context,
          authService,
          const ComplaintsScreen(),
          'Submitting complaints requires resident login.',
        ),
      ),
      // 11. Emergency Contacts (Public - Critical)
      _DashboardItem(
        title: localization.getText('emergency_contacts'),
        icon: Icons.emergency_rounded,
        iconColor: AppConstants.accentRed,
        bgColor: const Color(0xFFFFEBEE),
        badgeText: '24x7',
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const EmergencyScreen()),
        ),
      ),
      // 12. Society Events & Activities (Public)
      _DashboardItem(
        title: localization.getText('events'),
        icon: Icons.event_available_rounded,
        iconColor: const Color(0xFF00ACC1),
        bgColor: const Color(0xFFE0F7FA),
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const EventsScreen()),
        ),
      ),
      // 13. Important Documents (Public)
      _DashboardItem(
        title: localization.getText('documents'),
        icon: Icons.folder_shared_rounded,
        iconColor: const Color(0xFF5D4037),
        bgColor: const Color(0xFFEFEBE9),
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const DocumentsScreen()),
        ),
      ),
      // 14. Contact RWA (Public)
      _DashboardItem(
        title: localization.getText('contact_rwa'),
        icon: Icons.support_agent_rounded,
        iconColor: AppConstants.primaryGreen,
        bgColor: AppConstants.lightGreenBg,
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const RwaInfoScreen()),
        ),
      ),
    ];

    return GridView.builder(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: 0.92,
      ),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        return ServiceGridCard(
          title: item.title,
          icon: item.icon,
          iconColor: item.iconColor,
          backgroundColor: item.bgColor,
          badgeText: item.badgeText,
          onTap: item.onTap,
        );
      },
    );
  }

  void _checkAuthAndNavigate(
    BuildContext context,
    AuthService authService,
    Widget targetScreen,
    String rationale,
  ) {
    if (authService.currentUser != null &&
        authService.currentUser!.role != AppConstants.roleGuest) {
      Navigator.push(context, MaterialPageRoute(builder: (context) => targetScreen));
    } else {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Resident Registration Required'),
          content: Text('$rationale\n\nPlease register or login with your mobile number to access.'),
          actions: [
            TextButton(
              child: const Text('CANCEL'),
              onPressed: () => Navigator.pop(context),
            ),
            ElevatedButton(
              child: const Text('LOGIN / REGISTER'),
              onPressed: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const LoginScreen()),
                );
              },
            ),
          ],
        ),
      );
    }
  }
}

class _DashboardItem {
  final String title;
  final IconData icon;
  final Color iconColor;
  final Color bgColor;
  final VoidCallback onTap;
  final String? badgeText;

  _DashboardItem({
    required this.title,
    required this.icon,
    required this.iconColor,
    required this.bgColor,
    required this.onTap,
    this.badgeText,
  });
}
