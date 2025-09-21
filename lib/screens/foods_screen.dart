import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/food.dart';
import '../providers/cart_provider.dart';
import '../widgets/food_tile.dart';

class FoodsScreen extends StatelessWidget {
  const FoodsScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Foods'),
        actions: [
          Consumer<CartProvider>(
            builder: (_, cart, __) => Stack(
              alignment: Alignment.center,
              children: [
                IconButton(onPressed: () => _openCart(context), icon: const Icon(Icons.shopping_cart_outlined)),
                if (cart.count > 0)
                  Positioned(
                    right: 8,
                    top: 8,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: const BoxDecoration(color: Colors.red, shape: BoxShape.circle),
                      child: Text('${cart.count}', style: const TextStyle(color: Colors.white, fontSize: 11)),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
      body: ListView.separated(
        itemCount: mockFoods.length,
        separatorBuilder: (_, __) => const Divider(height: 0),
        itemBuilder: (_, i) => FoodTile(
          food: mockFoods[i],
          onAdd: () => context.read<CartProvider>().add(mockFoods[i]),
        ),
      ),
    );
  }

  void _openCart(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (_) => const _CartSheet(),
    );
  }
}

class _CartSheet extends StatelessWidget {
  const _CartSheet();
  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(width: 36, height: 4, margin: const EdgeInsets.only(bottom: 12), decoration: BoxDecoration(color: Colors.black26, borderRadius: BorderRadius.circular(2))),
          const Text('Your Cart', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
          const SizedBox(height: 12),
          if (cart.items.isEmpty) const Padding(padding: EdgeInsets.all(24), child: Text('Cart is empty.'))
          else ...[
            Flexible(
              child: ListView.builder(
                shrinkWrap: true,
                itemCount: cart.items.length,
                itemBuilder: (_, i) {
                  final item = cart.items[i];
                  return ListTile(
                    title: Text(item.food.name),
                    subtitle: Text('${item.food.price.toStringAsFixed(2)} AED'),
                    trailing: Row(mainAxisSize: MainAxisSize.min, children: [
                      IconButton(onPressed: () => cart.dec(item.food.id), icon: const Icon(Icons.remove_circle_outline)),
                      Text('${item.qty}'),
                      IconButton(onPressed: () => cart.add(item.food), icon: const Icon(Icons.add_circle_outline)),
                    ]),
                  );
                },
              ),
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Total', style: TextStyle(fontWeight: FontWeight.bold)),
                Text('${cart.total.toStringAsFixed(2)} AED', style: const TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
            const SizedBox(height: 12),
            FilledButton.icon(onPressed: () {}, icon: const Icon(Icons.lock), label: const Text('Checkout (Demo)')),
          ]
        ],
      ),
    );
  }
}