class Food {
  final String id;
  final String name;
  final double price;
  final String category; // juice, karak, traditional

  Food({required this.id, required this.name, required this.price, required this.category});
}

class CartItem { final Food food; int qty; CartItem(this.food, this.qty); }

final mockFoods = <Food>[
  Food(id: 'f1', name: 'Karak Tea', price: 6.0, category: 'Drink'),
  Food(id: 'f2', name: 'Fresh Orange Juice', price: 12.0, category: 'Juice'),
  Food(id: 'f3', name: 'Machboos', price: 28.0, category: 'Main'),
  Food(id: 'f4', name: 'Luqaimat', price: 14.0, category: 'Dessert'),
];