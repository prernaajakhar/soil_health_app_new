import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  final CollectionReference readingsRef =
      FirebaseFirestore.instance.collection("readings");

  Future<void> addReading({
    required String userId,
    required double moisture,
    required double temperature,
  }) async {
    await readingsRef.add({
      "userId": userId,
      "moisture": moisture,
      "temperature": temperature,
      "timestamp": FieldValue.serverTimestamp(),
    });
  }

  Stream<QuerySnapshot> getUserReadings(String userId) {
    return readingsRef
        .where("userId", isEqualTo: userId)
        .orderBy("timestamp", descending: true)
        .snapshots();
  }
}
