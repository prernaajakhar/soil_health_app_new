import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../services/firestore_service.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final userId = FirebaseAuth.instance.currentUser!.uid;

    return Scaffold(
      appBar: AppBar(title: const Text("History")),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirestoreService().getUserReadings(userId),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final docs = snapshot.data!.docs;
          if (docs.isEmpty) return const Center(child: Text("No readings yet"));

          return ListView.builder(
            itemCount: docs.length,
            itemBuilder: (context, index) {
              final data = docs[index].data() as Map<String, dynamic>;
              final moisture = data["moisture"] ?? 0;
              final temp = data["temperature"] ?? 0;
              final timestamp = (data["timestamp"] as Timestamp?)?.toDate();

              return ListTile(
                leading: const Icon(Icons.thermostat),
                title: Text("Temp: $temp°C | Moisture: $moisture%"),
                subtitle: Text(timestamp?.toString() ?? "No timestamp"),
              );
            },
          );
        },
      ),
    );
  }
}



