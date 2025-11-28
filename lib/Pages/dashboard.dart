import 'dart:async';
import 'package:flutter/material.dart';
import 'package:sleek_circular_slider/sleek_circular_slider.dart';
import '../backend/apiservice.dart';

class DashboardPage extends StatefulWidget {
  final Apiservice apiService;

  const DashboardPage({super.key, required this.apiService});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> with SingleTickerProviderStateMixin {
  double displayedTemp = 0;
  double displayedHumidity = 0;
  Timer? timer;
  bool _snackbarShown = false;
  late AnimationController _controller;
  late Animation<double> tempAnimation;
  late Animation<double> humidityAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    tempAnimation = Tween<double>(begin: 0, end: 0).animate(_controller)
      ..addListener(() => setState(() {}));

    humidityAnimation = Tween<double>(begin: 0, end: 0).animate(_controller)
      ..addListener(() => setState(() {}));

    fetchCurrentData();
    timer = Timer.periodic(const Duration(seconds: 5), (_) => fetchCurrentData());
  }

  Future<void> fetchCurrentData() async {
    try {
      final currentData = await widget.apiService.getCurrentSensorData();
      final newTemp = (currentData['temperature'] ?? 0).toDouble();
      final newHumidity = (currentData['humidity'] ?? 0).toDouble();

      tempAnimation = Tween<double>(begin: displayedTemp, end: newTemp).animate(_controller);
      humidityAnimation = Tween<double>(begin: displayedHumidity, end: newHumidity).animate(_controller);

      _controller.forward(from: 0);

      displayedTemp = newTemp;
      displayedHumidity = newHumidity;
    } catch (e) {
      print('API fetch error: $e');
    }
  }

  @override
  void dispose() {
    timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!_snackbarShown) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text(
              'Welcome to the Dashboard!',
              style: TextStyle(color: Colors.white),
            ),
            backgroundColor: Colors.black87,
            behavior: SnackBarBehavior.floating,
            margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            duration: const Duration(seconds: 3),
          ),
        );
      });
      _snackbarShown = true;
    }

    final isWideScreen = MediaQuery.of(context).size.width > 600;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text(
          'Temperature Dashboard',
          style: TextStyle(color: Color(0xFFDADADA)),
        ),
      ),
      body: Container(
        color: const Color(0xFFF2F2F2),
        padding: const EdgeInsets.all(20),
        child: isWideScreen
            ? Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Expanded(child: dashboardBox("Temperature", displayedTemp, "°C", Colors.red[900]!)),
                  const SizedBox(width: 30),
                  Expanded(child: dashboardBox("Humidity", displayedHumidity, "%", Colors.blue[900]!)),
                ],
              )
            : Column(
                children: [
                  dashboardBox("Temperature", displayedTemp, "°C", Colors.red[900]!),
                  const SizedBox(height: 25),
                  dashboardBox("Humidity", displayedHumidity, "%", Colors.blue[900]!),
                ],
              ),
      ),
    );
  }

  Widget dashboardBox(String title, double value, String unit, Color sliderColor) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10),
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.black87, width: 2),
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Colors.grey,
            blurRadius: 8,
            spreadRadius: 2,
            offset: Offset(2, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Text(title,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),
          SleekCircularSlider(
            min: 0,
            max: unit == "%" ? 100 : 50,
            initialValue: value,
            appearance: CircularSliderAppearance(
              size: 170,
              customColors: CustomSliderColors(
                progressBarColor: sliderColor,
                trackColor: Colors.grey[300]!,
              ),
              infoProperties: InfoProperties(
                  mainLabelStyle:
                      const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  modifier: (x) => "${x.toStringAsFixed(1)} $unit"),
            ),
          ),
        ],
      ),
    );
  }
}
