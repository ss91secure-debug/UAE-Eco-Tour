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
          _Filters(
            emirate: _emirate,
            onEmirate: (v) => setState(() => _emirate = v!),
            type: _type,
            onType: (v) => setState(() => _type = v!),
            onQuery: (v) => setState(() => _query = v),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: filtered.length,
              itemBuilder: (_, i) => PoiCard(
                poi: filtered[i],
                onAdd: () => context.read<ItineraryProvider>().add(filtered[i]),
              ),
            ),
          )
        ],
      ),
    );
  }
}

class _Filters extends StatelessWidget {
  final String emirate; final ValueChanged<String?> onEmirate;
  final String type; final ValueChanged<String?> onType; final ValueChanged<String> onQuery;
  const _Filters({required this.emirate, required this.onEmirate, required this.type, required this.onType, required this.onQuery});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Wrap(
        spacing: 12,
        runSpacing: 8,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          SizedBox(
            width: 220,
            child: TextField(
              onChanged: onQuery,
              decoration: const InputDecoration(prefixIcon: Icon(Icons.search), hintText: 'Search...'),
            ),
          ),
          DropdownButton<String>(
            value: emirate,
            items: const [
              DropdownMenuItem(value: 'All', child: Text('All Emirates')),
              DropdownMenuItem(value: 'Abu Dhabi', child: Text('Abu Dhabi')),
              DropdownMenuItem(value: 'Dubai', child: Text('Dubai')),
              DropdownMenuItem(value: 'Sharjah', child: Text('Sharjah')),
              DropdownMenuItem(value: 'Fujairah', child: Text('Fujairah')),
            ],
            onChanged: onEmirate,
          ),
          DropdownButton<String>(
            value: type,
            items: const [
              DropdownMenuItem(value: 'All', child: Text('All Types')),
              DropdownMenuItem(value: 'eco', child: Text('Eco Site')),
              DropdownMenuItem(value: 'hotel', child: Text('Hotel')),
              DropdownMenuItem(value: 'farm', child: Text('Farm')),
            ],
            onChanged: onType,
          ),
        ],
      ),
    );
  }
}