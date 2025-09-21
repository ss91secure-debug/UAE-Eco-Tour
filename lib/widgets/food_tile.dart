import 'package:flutter/material.dart';
import '../models/food.dart';

class FoodTile extends StatelessWidget {
  final Food food; final VoidCallback onAdd;
  const FoodTile({super.key, required this.food, required this.onAdd});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: const CircleAvatar(child: Icon(Icons.restaurant_menu)),
      title: Text(food.name),
      subtitle: Text(food.category.toUpperCase()),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('${food.price.toStringAsFixed(2)} AED'),
          const SizedBox(width: 8),
          IconButton(onPressed: onAdd, icon: const Icon(Icons.add_circle_outline)),
        ],
      ),
    );
  }
}