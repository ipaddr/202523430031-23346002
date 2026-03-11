import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class LoginPage extends StatefulWidget {

  const LoginPage({Key? key}) : super(key: key);

  @override
  _LoginPageState createState() => _LoginPageState();

}

class _LoginPageState extends State<LoginPage> {

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  Future login() async {

    try {

      final userCredential =
          await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );

      final user = userCredential.user;

      if (user != null && user.emailVerified) {

        Navigator.pushNamed(context, "/notes");

      } else {

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Silahkan verifikasi email terlebih dahulu")),
        );

      }

    } on FirebaseAuthException catch (e) {

      if (e.code == 'user-not-found') {

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("User tidak ditemukan")),
        );

      } else if (e.code == 'wrong-password') {

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Password salah")),
        );

      } else {

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Login gagal")),
        );

      }

    } catch (e) {

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Terjadi kesalahan")),
      );

    }

  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: Text("Login"),
      ),

      body: Padding(
        padding: EdgeInsets.all(20),

        child: Column(
          children: [

            TextField(
              controller: emailController,
              decoration: InputDecoration(
                labelText: "Email",
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 15),

            TextField(
              controller: passwordController,
              obscureText: true,
              decoration: InputDecoration(
                labelText: "Password",
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 20),

            ElevatedButton(
              onPressed: login,
              child: Text("Login"),
            ),

            SizedBox(height: 10),

            TextButton(
              onPressed: () {

                Navigator.pushNamed(context, "/register");

              },
              child: Text("Belum punya akun? Register"),
            )

          ],
        ),
      ),
    );
  }
}