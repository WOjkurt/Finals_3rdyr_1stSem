import 'dart:convert';
import 'package:http/http.dart' as http;

class Apiservice {
  final String baseUrl = 'http://192.168.142.198:5000'; // Flask API IP

  Future<Map<String, dynamic>> getCurrentSensorData() async {
    final response = await http.get(Uri.parse('$baseUrl/sensor/current'));
    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception('Failed to load sensor data');
    }
  }
}
 