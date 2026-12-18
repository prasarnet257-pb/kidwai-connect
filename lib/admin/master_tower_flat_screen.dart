import 'package:flutter/material.dart';
import '../configuration/constants.dart';

class MasterTowerFlatScreen extends StatelessWidget {
  const MasterTowerFlatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final towers = AppConstants.towers;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Master Tower & Flat Directory'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: towers.length,
        itemBuilder: (context, index) {
          final tower = towers[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ExpansionTile(
              leading: const Icon(Icons.domain, color: AppConstants.primaryGreen),
              title: Text(tower, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: const Text('Type 5 GPRA Residential Tower (10 Floors)'),
              children: List.generate(10, (floorIdx) {
                final floorNum = floorIdx + 1;
                return ListTile(
                  contentPadding: const EdgeInsets.only(left: 32, right: 16),
                  title: Text('Floor $floorNum'),
                  subtitle: Text('Flats: $tower-${floorNum}01, $tower-${floorNum}02, $tower-${floorNum}03, $tower-${floorNum}04'),
                  trailing: const Icon(Icons.check_circle_outline, color: AppConstants.primaryGreen, size: 18),
                );
              }),
            ),
          );
        },
      ),
    );
  }
}
