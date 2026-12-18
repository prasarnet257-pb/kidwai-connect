import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/firestore_service.dart';
import '../services/auth_service.dart';
import '../configuration/constants.dart';
import '../widgets/search_bar_widget.dart';
import '../widgets/empty_state_widget.dart';
import '../marketplace/shop_detail_screen.dart';
import '../domestic_services/service_provider_detail_screen.dart';
import '../services/location_service.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final firestoreService = Provider.of<FirestoreService>(context);
    final authService = Provider.of<AuthService>(context);

    // Filtered lists based on search query
    final matchingShops = firestoreService.shops.where((s) {
      return s.name.toLowerCase().contains(_query.toLowerCase()) ||
          s.category.toLowerCase().contains(_query.toLowerCase());
    }).toList();

    final matchingNotices = firestoreService.notices.where((n) {
      return n.title.toLowerCase().contains(_query.toLowerCase()) ||
          n.description.toLowerCase().contains(_query.toLowerCase());
    }).toList();

    final matchingServices = firestoreService.serviceProviders.where((sp) {
      return sp.name.toLowerCase().contains(_query.toLowerCase()) ||
          sp.category.toLowerCase().contains(_query.toLowerCase());
    }).toList();

    final matchingEmergency = firestoreService.emergencyContacts.where((e) {
      return e.title.toLowerCase().contains(_query.toLowerCase()) ||
          e.category.toLowerCase().contains(_query.toLowerCase());
    }).toList();

    final bool isSearchEmpty = _query.trim().isEmpty;
    final bool hasResults = matchingShops.isNotEmpty ||
        matchingNotices.isNotEmpty ||
        matchingServices.isNotEmpty ||
        matchingEmergency.isNotEmpty;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Search Society Services'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: SearchBarWidget(
              controller: _searchController,
              hintText: 'Search shops, maids, plumbers, notices...',
              onChanged: (val) {
                setState(() {
                  _query = val;
                });
              },
            ),
          ),
          Expanded(
            child: isSearchEmpty
                ? const EmptyStateWidget(
                    title: 'Search Type 5 Community',
                    message: 'Type keywords above to find shops, services, notices, or emergency helplines.',
                    icon: Icons.search,
                  )
                : !hasResults
                    ? const EmptyStateWidget(
                        title: 'No Matching Results',
                        message: 'Try checking your spelling or searching for a broader category.',
                        icon: Icons.search_off,
                      )
                    : ListView(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        children: [
                          if (matchingShops.isNotEmpty) ...[
                            _buildSectionHeader('Shops & Marketplace (${matchingShops.length})'),
                            ...matchingShops.map((shop) => ListTile(
                                  leading: const Icon(Icons.store, color: AppConstants.primaryGreen),
                                  title: Text(shop.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                                  subtitle: Text('${shop.category} • ${shop.locationOrTower}'),
                                  trailing: const Icon(Icons.chevron_right),
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => ShopDetailScreen(shop: shop),
                                      ),
                                    );
                                  },
                                )),
                          ],
                          if (matchingServices.isNotEmpty &&
                              authService.currentUser != null &&
                              authService.currentUser!.role != AppConstants.roleGuest) ...[
                            _buildSectionHeader('Domestic Help & Technicians (${matchingServices.length})'),
                            ...matchingServices.map((sp) => ListTile(
                                  leading: const Icon(Icons.handyman, color: AppConstants.secondaryGreen),
                                  title: Text(sp.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                                  subtitle: Text('${sp.category} • ${sp.experienceYears}'),
                                  trailing: const Icon(Icons.chevron_right),
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => ServiceProviderDetailScreen(provider: sp),
                                      ),
                                    );
                                  },
                                )),
                          ],
                          if (matchingNotices.isNotEmpty) ...[
                            _buildSectionHeader('Notices & Announcements (${matchingNotices.length})'),
                            ...matchingNotices.map((notice) => ListTile(
                                  leading: const Icon(Icons.campaign, color: Colors.indigo),
                                  title: Text(notice.title, style: const TextStyle(fontWeight: FontWeight.bold)),
                                  subtitle: Text('${notice.category} • ${notice.datePublished}'),
                                )),
                          ],
                          if (matchingEmergency.isNotEmpty) ...[
                            _buildSectionHeader('Emergency Helplines (${matchingEmergency.length})'),
                            ...matchingEmergency.map((em) => ListTile(
                                  leading: const Icon(Icons.phone_in_talk, color: AppConstants.accentRed),
                                  title: Text(em.title, style: const TextStyle(fontWeight: FontWeight.bold)),
                                  subtitle: Text(em.phoneNumber),
                                  trailing: IconButton(
                                    icon: const Icon(Icons.call, color: AppConstants.accentRed),
                                    onPressed: () => LocationService.makePhoneCall(em.phoneNumber),
                                  ),
                                )),
                          ],
                        ],
                      ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: AppConstants.primaryGreen,
        ),
      ),
    );
  }
}
