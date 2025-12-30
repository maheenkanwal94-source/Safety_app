import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AlertsScreen extends StatelessWidget {
  const AlertsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Enable offline persistence (once in main, optional here too)
    FirebaseFirestore.instance.settings = const Settings(persistenceEnabled: true);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Community Alerts"),
        backgroundColor: const Color(0xFF0D47A1),
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('incidents')
            .orderBy('timestamp', descending: true)
            .snapshots(), // real-time + offline
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(child: Text("No incidents reported yet."));
          }

          final incidents = snapshot.data!.docs;

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: incidents.length,
            itemBuilder: (context, index) {
              final doc = incidents[index];
              return AlertTile(
                title: doc['category'] ?? 'Unknown',
                description: doc['description'] ?? '',
                time: doc['time'] ?? '', // you can format timestamp
              );
            },
          );
        },
      ),
    );
  }
}

class AlertTile extends StatelessWidget {
  final String title;
  final String description;
  final String time;

  const AlertTile({
    Key? key,
    required this.title,
    required this.description,
    required this.time,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: const Icon(Icons.warning_amber, color: Colors.red),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(description),
        trailing: Text(time, style: const TextStyle(fontSize: 12)),
      ),
    );
  }
}
