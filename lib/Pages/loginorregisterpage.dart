import 'package:flutter/material.dart';
import 'loginpage.dart';
import 'registerpage.dart';
import '../backend/apiservice.dart';

class LoginOrRegisterPage extends StatefulWidget {
  final Apiservice apiService;

  const LoginOrRegisterPage({super.key, required this.apiService});

  @override
  State<LoginOrRegisterPage> createState() => _LoginOrRegisterPageState();
}

class _LoginOrRegisterPageState extends State<LoginOrRegisterPage> {
  bool showLoginPage = true;

  void togglePage() {
    setState(() {
      showLoginPage = !showLoginPage;
    });
  }

  @override
  Widget build(BuildContext context) {
    return showLoginPage
        ? LoginPage(onTap: togglePage, apiService: widget.apiService)
        : RegisterPage(onTap: togglePage, apiService: widget.apiService);
  }
}
