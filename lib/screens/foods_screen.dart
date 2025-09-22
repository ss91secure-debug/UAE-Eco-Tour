import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/food.dart';
import '../providers/cart_provider.dart';
import '../widgets/food_tile.dart';

class FoodsScreen extends StatelessWidget {
  const FoodsScreen({super.key});

  // map food.id -> image asset (optional)
  Map<String, String> get _images => const {
        'f1': 'assets/images/karak.jpg',
        'f2': 'assets/images/orange_juice.jpg',
        'f3': 'assets/images/machboos.jpg',
        'f4': 'assets/images/luqaimat.jpg',
      };

  // simple grouping by category
  Map<String, List<Food>> _groupByCategory(List<Food> items) {
    final map = <String, List<Food>>{};
    for (final f in items) {
      map.putIfAbsent(f.category, () => []).add(f);
    }
    return map;
  }

  @override
  Widget build(BuildContext context) {
    final grouped = _groupByCategory(mockFoods);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Foods'),
        actions: [
          Consumer<CartProvider>(
            builder: (_, cart, __) => Stack(
              alignment: Alignment.center,
              children: [
                IconButton(
                  onPressed: () => _openCart(context),
                  icon: const Icon(Icons.shopping_cart_outlined),
                  tooltip: 'View cart',
                ),
                if (cart.count > 0)
                  Positioned(
                    right: 8,
                    top: 8,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: const BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
                      child: Text(
                        '${cart.count}',
                        style: const TextStyle(color: Colors.white, fontSize: 11),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
      body: ListView(
        children: grouped.entries.map((entry) {
          final category = entry.key;
          final items = entry.value;
          return Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // section header
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 6),
                  child: Text(
                    category,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
                // items
                ...items.map((f) => FoodTile(
                      food: f,
                      imageAsset: _images[f.id],
                      onAdd: () => context.read<CartProvider>().add(f),
                    )),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  void _openCart(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => const _CartSheet(),
    );
  }
}

class _CartSheet extends StatelessWidget {
  const _CartSheet();

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 36,
            height: 4,
            margin: const EdgeInsets.only(bottom: 12),
            decoration: BoxDecoration(
              color: Colors.black26,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Your Cart', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 18)),
              if (cart.items.isNotEmpty)
                TextButton.icon(
                  onPressed: cart.clear,
                  icon: const Icon(Icons.delete_outline),
                  label: const Text('Clear'),
                ),
            ],
          ),
          const SizedBox(height: 8),
          if (cart.items.isEmpty)
            const Padding(
              padding: EdgeInsets.all(24),
              child: Text('Cart is empty.'),
            )
          else
            Flexible(
              child: ListView.builder(
                shrinkWrap: true,
                itemCount: cart.items.length,
                itemBuilder: (_, i) {
                  final item = cart.items[i];
                  return ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 8),
                    title: Text(item.food.name),
                    subtitle: Text('${item.food.price.toStringAsFixed(2)} AED'),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          onPressed: () => cart.dec(item.food.id),
                          icon: const Icon(Icons.remove_circle_outline),
                          tooltip: 'Remove one',
                        ),
                        Text('${item.qty}', style: theme.textTheme.titleMedium),
                        IconButton(
                          onPressed: () => cart.add(item.food),
                          icon: const Icon(Icons.add_circle_outline),
                          tooltip: 'Add one',
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Total', style: TextStyle(fontWeight: FontWeight.bold)),
              Text('${cart.total.toStringAsFixed(2)} AED',
                  style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
            ],
          ),
          const SizedBox(height: 12),
          FilledButton.icon(
            onPressed: () {}, // integrate checkout later
            icon: const Icon(Icons.lock),
            label: const Text('Checkout (Demo)'),
          ),
        ],
      ),
    );
  }
}