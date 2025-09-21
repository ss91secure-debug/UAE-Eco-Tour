import 'package:flutter/foundation.dart';
import '../models/poi.dart';

class ItineraryProvider extends ChangeNotifier {
  final List<Poi> _items = [];
  List<Poi> get items => List.unmodifiable(_items);

  void add(Poi poi) {
    if (_items.any((e) => e.id == poi.id)) return;
    _items.add(poi);
    notifyListeners();
  }

  void remove(String id) {
    _items.removeWhere((e) => e.id == id);
    notifyListeners();
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }
}