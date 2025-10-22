import 'package:firebase_auth/firebase_auth.dart';

class AuthServices {
  final _auth = FirebaseAuth.instance;

  //Singup method
  Future<User?> createUserwithEmailandPass(
    String email,
    String password,
  ) async {
    try {
      final cred = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      return cred.user;
    } catch (e) {
      print("ERROR $e");
    }
  }

  //Login method
  Future<User?> LoginUserwithEmailandPass(String email, String password) async {
    try {
      final cred = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return cred.user;
    } catch (e) {
      print("ERROR $e");
    }
  }

  //Sign-out method
  Future<void> signout() async {
    try {
      await _auth.signOut();
    } catch (e) {
      print("Error $e");
    }
  }
  
}
