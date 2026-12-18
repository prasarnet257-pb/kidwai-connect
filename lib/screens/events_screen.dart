import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/firestore_service.dart';
import '../configuration/constants.dart';
import '../widgets/empty_state_widget.dart';

class EventsScreen extends StatelessWidget {
  const EventsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final firestoreService = Provider.of<FirestoreService>(context);
    final events = firestoreService.events;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Society Events & Activities'),
      ),
      body: events.isEmpty
          ? const EmptyStateWidget(
              title: 'No Upcoming Events',
              message: 'Check back soon for cultural festivals, health camps, and sports activities.',
              icon: Icons.event,
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: events.length,
              itemBuilder: (context, index) {
                final event = events[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (event.imageUrl.isNotEmpty)
                        ClipRRect(
                          borderRadius: const BorderRadius.vertical(top: Radius.circular(14)),
                          child: Image.network(
                            event.imageUrl,
                            height: 160,
                            width: double.infinity,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => Container(
                              height: 140,
                              color: AppConstants.lightGreenBg,
                              child: const Icon(Icons.event_seat, size: 48, color: AppConstants.primaryGreen),
                            ),
                          ),
                        ),
                      Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              event.title,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: AppConstants.textDark,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                const Icon(Icons.calendar_month, size: 16, color: AppConstants.primaryGreen),
                                const SizedBox(width: 6),
                                Text(event.eventDate, style: const TextStyle(fontWeight: FontWeight.w600)),
                                const SizedBox(width: 16),
                                const Icon(Icons.access_time, size: 16, color: AppConstants.primaryGreen),
                                const SizedBox(width: 6),
                                Text(event.time),
                              ],
                            ),
                            const SizedBox(height: 6),
                            Row(
                              children: [
                                const Icon(Icons.location_on_outlined, size: 16, color: Colors.red),
                                const SizedBox(width: 6),
                                Expanded(child: Text(event.venue, style: const TextStyle(color: AppConstants.textMuted))),
                              ],
                            ),
                            const SizedBox(height: 12),
                            Text(
                              event.description,
                              style: const TextStyle(fontSize: 14, color: AppConstants.textDark, height: 1.3),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}
