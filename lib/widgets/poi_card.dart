import 'package:flutter/material.dart';
import '../models/poi.dart';

class PoiCard extends StatelessWidget {
  final Poi poi; final VoidCallback onAdd;
  const PoiCard({super.key, required this.poi, required this.onAdd});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(_iconFor(poi.type), size: 36),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(poi.name, style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 4),
                  Text('${poi.emirate} • ${poi.type.toUpperCase()}'),
                  const SizedBox(height: 4),
                  Text(poi.description, maxLines: 2, overflow: TextOverflow.ellipsis),
                ],
              ),
            ),
            const SizedBox(width: 8),
            FilledButton.icon(onPressed: onAdd, icon: const Icon(Icons.add), label: const Text('Add')),
          ],
        ),
      ),
    );
  }

  IconData _iconFor(String type) {
    switch (type) {
      case 'hotel': return Icons.hotel;
      case 'farm': return Icons.agriculture;
      case 'eco': return Icons.park;
      default: return Icons.place;
    }
  }
}