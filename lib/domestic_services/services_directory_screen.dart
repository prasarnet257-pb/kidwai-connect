import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/firestore_service.dart';
import '../configuration/constants.dart';
import '../models/service_provider_model.dart';
import '../widgets/disclaimer_banner.dart';
import '../widgets/search_bar_widget.dart';
import '../widgets/empty_state_widget.dart';
import 'service_provider_detail_screen.dart';

class ServicesDirectoryScreen extends StatefulWidget {
  final String? initialCategory;

  const ServicesDirectoryScreen({super.key, this.initialCategory});

  @override
  State<ServicesDirectoryScreen> createState() => _ServicesDirectoryScreenState();
}

class _ServicesDirectoryScreenState extends State<ServicesDirectoryScreen> {
  late String _selectedCategory;
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _selectedCategory = widget.initialCategory ?? 'All Services';
  }

  @override
  Widget build(BuildContext context) {
    final firestoreService = Provider.of<FirestoreService>(context);
    final providers = firestoreService.serviceProviders;

    final categories = ['All Services', ...AppConstants.serviceCategories];

    final filteredProviders = providers.where((sp) {
      final matchesCategory = _selectedCategory == 'All Services' ||
          sp.category.toLowerCase().contains(_selectedCategory.toLowerCase());
      final matchesSearch = sp.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          sp.description.toLowerCase().contains(_searchQuery.toLowerCase());
      return matchesCategory && matchesSearch;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Domestic Help & Services'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
            child: Column(
              children: [
                const DisclaimerBanner(
                  message: AppConstants.serviceDisclaimer,
                ),
                const SizedBox(height: 6),
                SearchBarWidget(
                  hintText: 'Search maids, cooks, plumbers, electricians...',
                  onChanged: (val) {
                    setState(() {
                      _searchQuery = val;
                    });
                  },
                ),
              ],
            ),
          ),

          // Categories horizontal bar
          SizedBox(
            height: 40,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              itemCount: categories.length,
              itemBuilder: (context, index) {
                final cat = categories[index];
                final isSelected = cat == _selectedCategory;
                return Padding(
                  padding: const EdgeInsets.only(right: 8.0),
                  child: ChoiceChip(
                    label: Text(cat),
                    selected: isSelected,
                    selectedColor: AppConstants.primaryGreen,
                    labelStyle: TextStyle(
                      color: isSelected ? Colors.white : AppConstants.textDark,
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                      fontSize: 12,
                    ),
                    onSelected: (_) {
                      setState(() {
                        _selectedCategory = cat;
                      });
                    },
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 10),

          // Provider List
          Expanded(
            child: filteredProviders.isEmpty
                ? const EmptyStateWidget(
                    title: 'No Providers Found',
                    message: 'No service providers registered under this category yet.',
                    icon: Icons.person_off_outlined,
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    itemCount: filteredProviders.length,
                    itemBuilder: (context, index) {
                      final provider = filteredProviders[index];
                      return _buildProviderCard(provider);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildProviderCard(ServiceProviderModel provider) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        contentPadding: const EdgeInsets.all(12),
        leading: CircleAvatar(
          radius: 28,
          backgroundColor: AppConstants.lightGreenBg,
          backgroundImage: provider.photoUrl.isNotEmpty ? NetworkImage(provider.photoUrl) : null,
          child: provider.photoUrl.isEmpty
              ? const Icon(Icons.person, color: AppConstants.primaryGreen, size: 28)
              : null,
        ),
        title: Row(
          children: [
            Text(provider.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(width: 6),
            if (provider.isRwaVerified)
              const Icon(Icons.verified, color: AppConstants.primaryGreen, size: 16),
          ],
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 2),
            Text('${provider.category} • ${provider.experienceYears}', style: const TextStyle(fontWeight: FontWeight.w600, color: AppConstants.primaryGreen)),
            Text('Availability: ${provider.availability}', style: const TextStyle(fontSize: 12, color: AppConstants.textMuted)),
          ],
        ),
        trailing: const Icon(Icons.chevron_right),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ServiceProviderDetailScreen(provider: provider),
            ),
          );
        },
      ),
    );
  }
}
