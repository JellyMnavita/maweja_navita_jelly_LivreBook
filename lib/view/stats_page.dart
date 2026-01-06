import 'package:flutter/material.dart';

class StatsPage extends StatelessWidget {
  const StatsPage({super.key});

  @override
  Widget build(BuildContext context) {
    const Map<String, int> results = {
      'L\'art subtil de s\'en foutre': 45,
      'Système 1, Système 2 - Les deux vitesses de pensée': 32,
      'Les 48 lois du pouvoir': 23,
    };
    int totalVotes = results.values.reduce((a, b) => a + b);
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Statistiques'),
        actions: [
          IconButton(
            icon: const Icon(Icons.close),
            onPressed: () {
              Navigator.pushNamed(context, '/fermeture');
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const Text(
              'Résultats du vote des livres',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1F2937),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'Total des votes: $totalVotes',
              style: const TextStyle(color: Color(0xFF1F2937)),
            ),
            const SizedBox(height: 20),
            ...results.entries.map((entry) {
              double percentage = (entry.value / totalVotes) * 100;
              return Card(
                color: const Color(0xFFFFFFFF), // Blanc pur
                child: ListTile(
                  title: Text(
                    entry.key,
                    style: const TextStyle(color: Color(0xFF1F2937)),
                  ),
                  subtitle: LinearProgressIndicator(
                    value: entry.value / totalVotes,
                    backgroundColor: const Color(0xFFE5E7EB),
                    valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFFF59E0B)),
                  ),
                  trailing: Text(
                    '${entry.value} votes (${percentage.toStringAsFixed(1)}%)',
                    style: const TextStyle(color: Color(0xFF1F2937)),
                  ),
                ),
              );
            }).toList(),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/fermeture');
              },
              child: const Text('Fin'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/vote');
              },
              child: const Text('Retour au vote'),
            ),
          ],
        ),
      ),
    );
  }
}