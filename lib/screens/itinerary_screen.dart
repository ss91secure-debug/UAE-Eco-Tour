import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/itinerary_provider.dart';

class ItineraryScreen extends StatelessWidget {
  const ItineraryScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final it = context.watch<ItineraryProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Itinerary')),
      body: it.items.isEmpty
          ? const Center(child: Text('No items yet. Add places from Home.'))
          : ListView.builder(
              itemCount: it.items.length,
              itemBuilder: (_, i) {
                final p = it.items[i];
                return Dismissible(
                  key: ValueKey(p.id),
                  background: Container(color: Colors.redAccent),
                  onDismissed: (_) => it.remove(p.id),
                  child: ListTile(
                    leading: const Icon(Icons.place),
                    title: Text(p.name),
                    subtitle: Text('${p.emirate} • ${p.type.toUpperCase()}'),
                  ),
                );
              },
            ),
      bottomNavigationBar: it.items.isEmpty
          ? null
          : SafeArea(
              minimum: const EdgeInsets.all(12),
              child: Row(
                children: [
                  Expanded(child: OutlinedButton.icon(onPressed: it.clear, icon: const Icon(Icons.clear_all), label: const Text('Clear'))),
                  const SizedBox(width: 12),
                  Expanded(child: FilledButton.icon(onPressed: () {}, icon: const Icon(Icons.ios_share), label: const Text('Export (.ics) Demo'))),
                ],
              ),
            ),
    );
  }
}