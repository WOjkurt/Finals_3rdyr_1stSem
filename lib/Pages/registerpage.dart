import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../backend/apiservice.dart';
import 'dashboard.dart';
import '../components/buttons.dart';
import '../components/textfields.dart';
import '../components/squaretile.dart';
import '../services/authservice.dart';

class RegisterPage extends StatefulWidget {
  final VoidCallback onTap;
  final Apiservice apiService;

  const RegisterPage({super.key, required this.onTap, required this.apiService});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmController = TextEditingController();
  final FirebaseAuth _auth = FirebaseAuth.instance;

  void signUserUp() async {
    if (passwordController.text != confirmController.text) {
      showError("Passwords do not match!");
      return;
    }

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => const Center(child: CircularProgressIndicator()),
    );

    try {
      await _auth.createUserWithEmailAndPassword(
          email: emailController.text.trim(),
          password: passwordController.text.trim());
      Navigator.pop(context);

      // Navigate to Dashboard
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
            builder: (_) => DashboardPage(apiService: widget.apiService)),
      );
    } on FirebaseAuthException catch (e) {
      Navigator.pop(context);
      showError(e.message ?? "Registration failed");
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
        showError("Google Sign-In failed.");
      }
    } catch (e) {
      showError("Google Sign-In failed: ${e.toString()}");
    }
  }

  void showError(String message) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Registration Failed",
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
            margin: const EdgeInsets.symmetric(horizontal: 20),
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
                  "Create Account",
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
                const SizedBox(height: 15),
                MyTextfields(
                    controller: confirmController,
                    hintText: "Confirm Password",
                    obscureText: true),
                const SizedBox(height: 20),
                MyButton(onTap: signUserUp, textcontent: "Sign Up"),
                const SizedBox(height: 15),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text("Or sign up with: "),
                    Squaretile(
                        imagepath: 'assets/images/google.png',
                        onTap: signInWithGoogle),
                  ],
                ),
                const SizedBox(height: 20),
                TextButton(
                  onPressed: widget.onTap,
                  child: const Text(
                    "Already have an account? Login",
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
