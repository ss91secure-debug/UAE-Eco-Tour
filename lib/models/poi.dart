class Poi {
  final String id;
  final String name;
  final String emirate;
  final String type; // hotel, farm, eco, event
  final String description;

  Poi({required this.id, required this.name, required this.emirate, required this.type, required this.description});
}

final mockPois = <Poi>[
  Poi(id: 'p1', name: 'Wadi Wurayah National Park', emirate: 'Fujairah', type: 'eco', description: 'UNESCO biosphere; waterfalls and rare wildlife.'),
  Poi(id: 'p2', name: 'Mangrove National Park', emirate: 'Abu Dhabi', type: 'eco', description: 'Kayaking and rich biodiversity.'),
  Poi(id: 'p3', name: 'Al Maha Desert Resort', emirate: 'Dubai', type: 'hotel', description: 'Inside DDCR; eco-safaris and wildlife conservation.'),
  Poi(id: 'p4', name: 'Emirates Bio Farm', emirate: 'Abu Dhabi', type: 'farm', description: 'Largest organic farm; tours & produce.'),
];