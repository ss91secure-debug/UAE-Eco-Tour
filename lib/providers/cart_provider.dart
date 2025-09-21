import 'package:flutter/foundation.dart';
import '../models/food.dart';

class CartProvider extends ChangeNotifier {
  final Map<String, CartItem> _map = {};
  List<CartItem> get items => _map.values.toList(growable: false);
  double get total => _map.values.fold(0.0, (sum, e) => sum + e.food.price * e.qty);
  int get count => _map.values.fold(0, (s, e) => s + e.qty);

  void add(Food food) {
    final existing = _map[food.id];
    if (existing == null) {
      _map[food.id] = CartItem(food, 1);
    } else {
      existing.qty += 1;
    }
    notifyListeners();
  }

  void dec(String id) {
    final it = _map[id];
    if (it == null) return;
    if (it.qty <= 1) { _map.remove(id); } else { it.qty -= 1; }
    notifyListeners();
  }

  void remove(String id) { _map.remove(id); notifyListeners(); }
  void clear() { _map.clear(); notifyListeners(); }
}