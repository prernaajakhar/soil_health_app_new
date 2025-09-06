import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../services/firestore_service.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Home"),
        actions: [
          IconButton(
            onPressed: () async {
              await FirebaseAuth.instance.signOut();
              Navigator.pushReplacementNamed(context, '/login');
            },
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () async {
                await FirestoreService().addReading(
                  userId: user!.uid,
                  moisture: 40 + (10 * (DateTime.now().second % 5)).toDouble(),
                  temperature: 20 + (DateTime.now().second % 5).toDouble(),
                );
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Test Reading Added")),
                );
              },
              child: const Text("Test (Add Reading)"),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/reports'),
              child: const Text("Reports"),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/history'),
              child: const Text("History"),
            ),
          ],
        ),
      ),
    );
  }
}
