import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/poi.dart';
import '../providers/itinerary_provider.dart';
import '../widgets/poi_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _emirate = 'All';
  String _type = 'All';
  String _query = '';

  // map poi.id -> asset image (optional)
  final Map<String, String> images = const {
    'p1': 'assets/images/wadi_wurayah.jpg',
    'p2': 'assets/images/mangrove_park.jpg',
    'p3': 'assets/images/al_maha.jpg',
    'p4': 'assets/images/emirates_bio_farm.jpg',
  };

  @override
  Widget build(BuildContext context) {
    final filtered = mockPois.where((p) {
      final okE = _emirate == 'All' || p.emirate == _emirate;
      final okT = _type == 'All' || p.type == _type;
      final okQ = _query.isEmpty || p.name.toLowerCase().contains(_query.toLowerCase());
      return okE && okT && okQ;
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: Column(
        children: [
          const SizedBox(height: 8),
          _Filters(
            onQuery: (v) => setState(() => _query = v),
            emirate: _emirate,
            onEmirate: (v) => setState(() => _emirate = v!),
            type: _type,
            onType: (v) => setState(() => _type = v!),
          ),
          const SizedBox(height: 4),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.only(bottom: 12),
              itemCount: filtered.length,
              itemBuilder: (_, i) {
                final poi = filtered[i];
                return PoiCard(
                  poi: poi,
                  imageAsset: images[poi.id],
                  onAdd: () => context.read<ItineraryProvider>().add(poi),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _Filters extends StatelessWidget {
  final ValueChanged<String> onQuery;
  final String emirate;
  final ValueChanged<String?> onEmirate;
  final String type;
  final ValueChanged<String?> onType;

  const _Filters({
    required this.onQuery,
    required this.emirate,
    required this.onEmirate,
    required this.type,
    required this.onType,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Wrap(
        spacing: 12,
        runSpacing: 8,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 360),
            child: TextField(
              onChanged: onQuery,
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.search),
                hintText: 'Search...',
              ),
            ),
          ),
          DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: emirate,
              borderRadius: BorderRadius.circular(12),
              icon: const Icon(Icons.expand_more),
              dropdownColor: theme.colorScheme.surface,
              items: const [
                DropdownMenuItem(value: 'All', child: Text('All Emirates')),
                DropdownMenuItem(value: 'Abu Dhabi', child: Text('Abu Dhabi')),
                DropdownMenuItem(value: 'Dubai', child: Text('Dubai')),
                DropdownMenuItem(value: 'Sharjah', child: Text('Sharjah')),
                DropdownMenuItem(value: 'Fujairah', child: Text('Fujairah')),
              ],
              onChanged: onEmirate,
            ),
          ),
          DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: type,
              borderRadius: BorderRadius.circular(12),
              icon: const Icon(Icons.expand_more),
              dropdownColor: theme.colorScheme.surface,
              items: const [
                DropdownMenuItem(value: 'All', child: Text('All Types')),
                DropdownMenuItem(value: 'eco', child: Text('Eco Site')),
                DropdownMenuItem(value: 'hotel', child: Text('Hotel')),
                DropdownMenuItem(value: 'farm', child: Text('Farm')),
              ],
              onChanged: onType,
            ),
          ),
        ],
      ),
    );
  }
}