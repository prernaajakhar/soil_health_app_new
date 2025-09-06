import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';


class SessionProvider with ChangeNotifier {
final _auth = FirebaseAuth.instance;
User? _user;


User? get user => _user ?? _auth.currentUser;


SessionProvider() {
_auth.authStateChanges().listen((u) {
_user = u;
notifyListeners();
});
}


Future<void> signIn(String email, String password) async {
await _auth.signInWithEmailAndPassword(email: email, password: password);
}


Future<void> signUp(String email, String password) async {
await _auth.createUserWithEmailAndPassword(email: email, password: password);
}


Future<void> signOut() async {
await _auth.signOut();
}
}