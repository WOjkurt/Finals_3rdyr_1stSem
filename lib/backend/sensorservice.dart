import 'dart:async';
import 'apiservice.dart';

class SensorService {
  final Apiservice apiService;
  Timer? _timer;

  final _temperatureController = StreamController<double>.broadcast();
  final _humidityController = StreamController<double>.broadcast();

  Stream<double> get temperatureStream => _temperatureController.stream;
  Stream<double> get humidityStream => _humidityController.stream;

  SensorService({required this.apiService});

  void start({Duration interval = const Duration(seconds: 5)}) {
    fetchData();
    _timer = Timer.periodic(interval, (_) => fetchData());
  }

  void dispose() {
    _timer?.cancel();
    _temperatureController.close();
    _humidityController.close();
  }

  Future<void> fetchData() async {
    try {
      final data = await apiService.getCurrentSensorData();
      _temperatureController.add((data['temperature'] ?? 0).toDouble());
      _humidityController.add((data['humidity'] ?? 0).toDouble());
    } catch (e) {
      print('SensorService fetch error: $e');
    }
  }
}
