import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/firestore_service.dart';
import '../configuration/constants.dart';
import '../widgets/empty_state_widget.dart';
import 'notice_detail_screen.dart';

class NoticesScreen extends StatefulWidget {
  const NoticesScreen({super.key});

  @override
  State<NoticesScreen> createState() => _NoticesScreenState();
}

class _NoticesScreenState extends State<NoticesScreen> {
  String _selectedCategory = 'All';

  @override
  Widget build(BuildContext context) {
    final firestoreService = Provider.of<FirestoreService>(context);
    final notices = firestoreService.notices;

    final categories = ['All', 'Water Supply', 'Electricity', 'Lift Maintenance', 'Security', 'GBM', 'Cultural'];

    final filteredNotices = notices.where((n) {
      return _selectedCategory == 'All' || n.category.toLowerCase() == _selectedCategory.toLowerCase();
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Notices & Announcements'),
      ),
      body: Column(
        children: [
          const SizedBox(height: 10),
          SizedBox(
            height: 38,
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
          Expanded(
            child: filteredNotices.isEmpty
                ? const EmptyStateWidget(
                    title: 'No Notices Found',
                    message: 'No official announcements posted in this category.',
                    icon: Icons.campaign_outlined,
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: filteredNotices.length,
                    itemBuilder: (context, index) {
                      final notice = filteredNotices[index];
                      return Card(
                        margin: const EdgeInsets.only(bottom: 14),
                        child: InkWell(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => NoticeDetailScreen(notice: notice),
                              ),
                            );
                          },
                          borderRadius: BorderRadius.circular(12),
                          child: Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                      decoration: BoxDecoration(
                                        color: notice.isImportant ? const Color(0xFFFFEBEE) : AppConstants.lightGreenBg,
                                        borderRadius: BorderRadius.circular(6),
                                      ),
                                      child: Text(
                                        notice.category.toUpperCase(),
                                        style: TextStyle(
                                          fontSize: 11,
                                          fontWeight: FontWeight.bold,
                                          color: notice.isImportant ? AppConstants.accentRed : AppConstants.primaryGreen,
                                        ),
                                      ),
                                    ),
                                    const Spacer(),
                                    Text(notice.datePublished, style: const TextStyle(fontSize: 11, color: AppConstants.textMuted)),
                                  ],
                                ),
                                const SizedBox(height: 10),
                                Text(
                                  notice.title,
                                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppConstants.textDark),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  notice.description,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(fontSize: 13, color: AppConstants.textMuted, height: 1.3),
                                ),
                                const SizedBox(height: 10),
                                Row(
                                  children: [
                                    Text('Issued by: ${notice.publishedBy}', style: const TextStyle(fontSize: 11, color: AppConstants.textMuted)),
                                    const Spacer(),
                                    const Icon(Icons.arrow_forward, size: 16, color: AppConstants.primaryGreen),
                                  ],
                                ),
                              ],
                            ),
                          ),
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
