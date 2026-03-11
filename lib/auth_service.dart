import 'package:firebase_auth/firebase_auth.dart';

class AuthService {

  final FirebaseAuth _auth = FirebaseAuth.instance;

  Future login(String email, String password) async {

    return await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );

  }

  Future register(String email, String password) async {

    return await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

  }

  Future logout() async {

    await _auth.signOut();

  }

}