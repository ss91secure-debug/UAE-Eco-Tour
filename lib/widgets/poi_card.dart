import 'package:flutter/material.dart';
import '../models/poi.dart';

class PoiCard extends StatelessWidget {
  final Poi poi;
  final VoidCallback onAdd;
  final String? imageAsset; // e.g. assets/images/wadi_wurayah.jpg

  const PoiCard({
    super.key,
    required this.poi,
    required this.onAdd,
    this.imageAsset,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      elevation: 1.5,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Thumbnail with rounded left corners
          if (imageAsset != null)
            ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(16),
                bottomLeft: Radius.circular(16),
              ),
              child: Image.asset(
                imageAsset!,
                width: 110,
                height: 90,
                fit: BoxFit.cover,
              ),
            )
          else
            Container(
              width: 110,
              height: 90,
              decoration: BoxDecoration(
                color: theme.colorScheme.surfaceVariant,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(16),
                  bottomLeft: Radius.circular(16),
                ),
              ),
              child: Icon(
                _iconFor(poi.type),
                size: 32,
                color: theme.colorScheme.primary,
              ),
            ),

          // Info content
          Expanded(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    poi.name,
                    style: theme.textTheme.titleMedium,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${poi.emirate} • ${poi.type.toUpperCase()}',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: Colors.black54,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    poi.description,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ),

          // Add button
          Padding(
            padding: const EdgeInsets.all(8),
            child: FilledButton.icon(
              onPressed: onAdd,
              icon: const Icon(Icons.add),
              label: const Text('Add'),
              style: FilledButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              ),
            ),
          ),
        ],
      ),
    );
  }

  IconData _iconFor(String type) {
    switch (type.toLowerCase()) {
      case 'hotel':
        return Icons.hotel;
      case 'farm':
        return Icons.agriculture;
      case 'eco':
        return Icons.park;
      default:
        return Icons.place;
    }
  }
}