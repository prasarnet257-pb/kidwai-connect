import 'package:flutter/material.dart';
import '../configuration/constants.dart';
import 'manage_residents_screen.dart';
import 'manage_executive_screen.dart';
import 'manage_shops_screen.dart';
import 'manage_services_screen.dart';
import 'manage_notices_screen.dart';
import 'manage_complaints_screen.dart';
import 'manage_emergency_screen.dart';
import 'master_tower_flat_screen.dart';
import 'admin_logs_screen.dart';

class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('RWA Admin Panel'),
        backgroundColor: const Color(0xFF1B5E20),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppConstants.lightGreenBg,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppConstants.primaryGreen),
              ),
              child: Row(
                children: const [
                  Icon(Icons.admin_panel_settings, color: AppConstants.primaryGreen, size: 36),
                  SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Executive Control Center',
                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: AppConstants.primaryGreen),
                        ),
                        SizedBox(height: 2),
                        Text(
                          'Manage resident approvals, committee members, shops, notices, and complaints.',
                          style: TextStyle(fontSize: 12, color: AppConstants.textDark),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Administrative Modules',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppConstants.textDark),
            ),
            const SizedBox(height: 12),

            _buildAdminTile(
              context,
              title: 'Resident Approvals & Verification',
              subtitle: 'Review & approve new flat registration requests',
              icon: Icons.verified_user_outlined,
              color: Colors.green,
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const ManageResidentsScreen())),
            ),
            _buildAdminTile(
              context,
              title: 'RWA Executive Committee',
              subtitle: 'Update designations, office bearers, and tower coordinators',
              icon: Icons.groups_rounded,
              color: Colors.blue,
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const ManageExecutiveScreen())),
            ),
            _buildAdminTile(
              context,
              title: 'Manage Society Shops & Vendors',
              subtitle: 'Register new shops, categories & shopkeeper access',
              icon: Icons.storefront_outlined,
              color: Colors.purple,
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const ManageShopsScreen())),
            ),
            _buildAdminTile(
              context,
              title: 'Manage Service Providers',
              subtitle: 'Approve, verify, suspend or remove domestic help & technicians',
              icon: Icons.cleaning_services_outlined,
              color: Colors.orange,
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const ManageServicesScreen())),
            ),
            _buildAdminTile(
              context,
              title: 'Publish Notices & Announcements',
              subtitle: 'Broadcast water, power, lift & emergency notifications',
              icon: Icons.campaign_outlined,
              color: Colors.indigo,
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const ManageNoticesScreen())),
            ),
            _buildAdminTile(
              context,
              title: 'Complaint Resolution Desk',
              subtitle: 'Assign staff & update resolution status on complaints',
              icon: Icons.report_problem_outlined,
              color: Colors.deepOrange,
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const ManageComplaintsScreen())),
            ),
            _buildAdminTile(
              context,
              title: 'Emergency Contacts Management',
              subtitle: 'Update police, fire, hospital & security office helplines',
              icon: Icons.phone_in_talk_outlined,
              color: AppConstants.accentRed,
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const ManageEmergencyScreen())),
            ),
            _buildAdminTile(
              context,
              title: 'Master Tower & Flat Records',
              subtitle: 'View master list of all 10 Type 5 towers & flats',
              icon: Icons.domain_outlined,
              color: Colors.teal,
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const MasterTowerFlatScreen())),
            ),
            _buildAdminTile(
              context,
              title: 'Administrative Security Audit Logs',
              subtitle: 'Track system changes, updates & administrative access',
              icon: Icons.security_outlined,
              color: Colors.brown,
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const AdminLogsScreen())),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAdminTile(
    BuildContext context, {
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: color, size: 24),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
        subtitle: Text(subtitle, style: const TextStyle(fontSize: 12, color: AppConstants.textMuted)),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}
