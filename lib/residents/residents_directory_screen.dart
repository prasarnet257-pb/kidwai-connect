import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/firestore_service.dart';
import '../configuration/constants.dart';
import '../widgets/disclaimer_banner.dart';
import '../widgets/empty_state_widget.dart';
import '../widgets/search_bar_widget.dart';
import 'resident_detail_screen.dart';

class ResidentsDirectoryScreen extends StatefulWidget {
  const ResidentsDirectoryScreen({super.key});

  @override
  State<ResidentsDirectoryScreen> createState() => _ResidentsDirectoryScreenState();
}

class _ResidentsDirectoryScreenState extends State<ResidentsDirectoryScreen> {
  String _selectedTower = 'All Towers';
  String _searchQuery = '';

  @override
  Widget build(BuildContext context) {
    final firestoreService = Provider.of<FirestoreService>(context);
    final allResidents = firestoreService.residents;

    final filteredResidents = allResidents.where((r) {
      final matchesTower = _selectedTower == 'All Towers' || r.towerNumber == _selectedTower;
      final matchesSearch = r.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          r.flatNumber.toLowerCase().contains(_searchQuery.toLowerCase());
      return matchesTower && matchesSearch;
    }).toList();

    final towersList = ['All Towers', ...AppConstants.towers];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Residents Directory'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              children: [
                const DisclaimerBanner(
                  message: AppConstants.consentNotice,
                ),
                const SizedBox(height: 8),
                SearchBarWidget(
                  hintText: 'Search by resident name or flat...',
                  onChanged: (val) {
                    setState(() {
                      _searchQuery = val;
                    });
                  },
                ),
                const SizedBox(height: 8),
                SizedBox(
                  height: 40,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: towersList.length,
                    itemBuilder: (context, index) {
                      final tower = towersList[index];
                      final isSelected = tower == _selectedTower;
                      return Padding(
                        padding: const EdgeInsets.only(right: 8.0),
                        child: ChoiceChip(
                          label: Text(tower),
                          selected: isSelected,
                          selectedColor: AppConstants.primaryGreen,
                          labelStyle: TextStyle(
                            color: isSelected ? Colors.white : AppConstants.textDark,
                            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                          ),
                          onSelected: (_) {
                            setState(() {
                              _selectedTower = tower;
                            });
                          },
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: filteredResidents.isEmpty
                ? const EmptyStateWidget(
                    title: 'No Residents Found',
                    message: 'No resident profiles match the selected tower or search query.',
                    icon: Icons.person_search,
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: filteredResidents.length,
                    itemBuilder: (context, index) {
                      final resident = filteredResidents[index];
                      return Card(
                        margin: const EdgeInsets.only(bottom: 10),
                        child: ListTile(
                          leading: CircleAvatar(
                            backgroundColor: AppConstants.lightGreenBg,
                            backgroundImage: resident.photoUrl.isNotEmpty
                                ? NetworkImage(resident.photoUrl)
                                : null,
                            child: resident.photoUrl.isEmpty
                                ? const Icon(Icons.person, color: AppConstants.primaryGreen)
                                : null,
                          ),
                          title: Text(
                            resident.name,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          subtitle: Text('${resident.towerNumber} • Flat ${resident.flatNumber} • ${resident.residentCategory}'),
                          trailing: const Icon(Icons.chevron_right),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => ResidentDetailScreen(resident: resident),
                              ),
                            );
                          },
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
