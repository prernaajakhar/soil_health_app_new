import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:fl_chart/fl_chart.dart';
import '../services/firestore_service.dart';

class ReportsScreen extends StatelessWidget {
  const ReportsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final userId = FirebaseAuth.instance.currentUser!.uid;

    return Scaffold(
      appBar: AppBar(title: const Text("Reports")),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirestoreService().getUserReadings(userId),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final docs = snapshot.data!.docs;
          if (docs.isEmpty) return const Center(child: Text("No readings yet"));

          final spots = docs.asMap().entries.map((entry) {
            final i = entry.key;
            final data = entry.value.data() as Map<String, dynamic>;
            final moisture = (data["moisture"] ?? 0).toDouble();
            return FlSpot(i.toDouble(), moisture);
          }).toList();

          return Padding(
            padding: const EdgeInsets.all(20),
            child: LineChart(
              LineChartData(
                titlesData: FlTitlesData(show: false),
                lineBarsData: [
                  LineChartBarData(
                    spots: spots,
                    isCurved: true,
                    barWidth: 3,
                    color: Colors.blue,
                    dotData: FlDotData(show: false),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
