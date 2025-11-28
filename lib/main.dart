import 'package:flutter/material.dart';
import 'Pages/dashboard.dart';
import 'backend/apiservice.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  final Apiservice apiService = Apiservice();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: DashboardPage(apiService: apiService),
    );
  }
}
