import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'login_page.dart';

class HomePage extends StatelessWidget {

  final user = FirebaseAuth.instance.currentUser;

  Future logout(BuildContext context) async {

    await FirebaseAuth.instance.signOut();

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => LoginPage()),
    );

  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(title: Text("Home")),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Text("Login berhasil"),
            Text(user?.email ?? ""),

            SizedBox(height: 20),

            ElevatedButton(
              onPressed: () => logout(context),
              child: Text("Logout"),
            )

          ],
        ),
      ),
    );
  }
}