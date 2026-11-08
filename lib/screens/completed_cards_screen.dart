import 'package:flutter/material.dart';

class CompletedCardsScreen extends StatelessWidget {
  const CompletedCardsScreen({super.key, required this.cards});
  final List<Map<String, String>> cards;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Completed Cards')),
      body: cards.isEmpty
          ? const Center(child: Text('No completed cards'))
          : ListView.builder(
              itemCount: cards.length,
              itemBuilder: (context, i) {
                final c = cards[i];
                return ListTile(
                  title: Text(c['front'] ?? ''),
                  subtitle: Text(c['back'] ?? ''),
                  trailing: const Icon(Icons.check_circle, color: Colors.green),
                );
              },
            ),
    );
  }
}
