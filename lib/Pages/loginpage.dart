import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../backend/apiservice.dart';
import 'dashboard.dart';
import '../components/buttons.dart';
import '../components/textfields.dart';
import '../components/squaretile.dart';
import '../services/authservice.dart';

class LoginPage extends StatefulWidget {
  final VoidCallback onTap;
  final Apiservice apiService;

  const LoginPage({super.key, required this.onTap, required this.apiService});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final FirebaseAuth _auth = FirebaseAuth.instance;

  void signUserIn() async {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => const Center(child: CircularProgressIndicator()),
    );

    try {
      await _auth.signInWithEmailAndPassword(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );
      Navigator.pop(context);

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
            builder: (_) => DashboardPage(apiService: widget.apiService)),
      );
    } on FirebaseAuthException catch (e) {
      Navigator.pop(context);
      if (e.code == 'user-not-found') {
        showError("No account found for this email.");
      } else if (e.code == 'wrong-password') {
        showError("Incorrect password.");
      } else {
        showError("Something went wrong. (${e.code})");
      }
    }
  }

  void signInWithGoogle() async {
    try {
      final userCredential = await Authservice().signInWithGoogle();
      if (userCredential != null) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
              builder: (_) => DashboardPage(apiService: widget.apiService)),
        );
      } else {
        showError("Google Sign-In failed. Try again.");
      }
    } catch (e) {
      showError("Google Sign-In failed: ${e.toString()}");
    }
  }

  void showError(String message) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Login Failed",
            style: TextStyle(fontWeight: FontWeight.bold)),
        content: Text(message),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("OK"))
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F2F2),
      body: Center(
        child: SingleChildScrollView(
          child: Container(
            padding: const EdgeInsets.all(30),
            constraints: const BoxConstraints(
              maxWidth: 400,     // ★★★ FIXED WIDTH ★★★
            ),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: const [
                BoxShadow(
                  color: Colors.grey,
                  blurRadius: 10,
                  spreadRadius: 2,
                  offset: Offset(3, 6),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  "Welcome Back",
                  style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87),
                ),
                const SizedBox(height: 25),

                MyTextfields(
                    controller: emailController,
                    hintText: "Email",
                    obscureText: false),

                const SizedBox(height: 15),

                MyTextfields(
                    controller: passwordController,
                    hintText: "Password",
                    obscureText: true),

                const SizedBox(height: 20),

                MyButton(onTap: signUserIn, textcontent: "Sign In"),

                const SizedBox(height: 15),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text("Or sign in with: "),
                    Squaretile(
                        imagepath: 'assets/images/google.png',
                        onTap: signInWithGoogle),
                  ],
                ),

                const SizedBox(height: 20),

                TextButton(
                  onPressed: widget.onTap,
                  child: const Text(
                    "Don't have an account? Register",
                    style: TextStyle(
                        color: Colors.blue, fontWeight: FontWeight.w500),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
