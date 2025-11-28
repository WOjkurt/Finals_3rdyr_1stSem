import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'dashboard.dart';
import 'loginorregisterpage.dart';
import '../backend/apiservice.dart';

class AuthPage extends StatelessWidget {
  final Apiservice apiService;

  const AuthPage({super.key, required this.apiService});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: StreamBuilder<User?>(
        stream: FirebaseAuth.instance.authStateChanges(),
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            return DashboardPage(apiService: apiService);
          } else {
            return LoginOrRegisterPage(apiService: apiService);
          }
        },
      ),
    );
  }
}
