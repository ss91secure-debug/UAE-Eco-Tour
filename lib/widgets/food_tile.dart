import 'package:flutter/material.dart';
import '../models/food.dart';

class FoodTile extends StatelessWidget {
  final Food food;
  final VoidCallback onAdd;
  final String? imageAsset; // e.g. assets/images/karak.jpg
  const FoodTile({
    super.key,
    required this.food,
    required this.onAdd,
    this.imageAsset,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      leading: SizedBox(
        width: 54,
        height: 54,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: imageAsset != null
              ? Image.asset(imageAsset!, fit: BoxFit.cover)
              : Container(
                  color: theme.colorScheme.surfaceVariant,
                  child: const Icon(Icons.restaurant_menu),
                ),
        ),
      ),
      title: Text(
        food.name,
        style: theme.textTheme.titleMedium,
      ),
      subtitle: Text(
        food.category.toUpperCase(),
        style: theme.textTheme.bodySmall?.copyWith(color: Colors.black54),
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('${food.price.toStringAsFixed(2)} AED',
              style: theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600)),
          const SizedBox(width: 10),
          FilledButton.tonalIcon(
            onPressed: onAdd,
            icon: const Icon(Icons.add),
            label: const Text('Add'),
          ),
        ],
      ),
    );
  }
}