import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:gridpass/core/api/dio_client.dart';
import 'package:gridpass/core/models/driver_model.dart';

class DriversRepository {
  static const _predictionKey = 'saved_prediction_driver_number';
  final DioClient _client;

  DriversRepository(this._client);

  Future<List<DriverModel>> getDrivers() async {
    try {
      final response = await _client.dio.get('/drivers');
      final list = response.data as List<dynamic>;
      return list
          .map((json) => DriverModel.fromJson(json as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      throw Exception('Erreur réseau (${e.response?.statusCode ?? 'offline'})');
    }
  }

  Future<int?> getSavedPredictionDriverNumber() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_predictionKey);
  }

  Future<void> savePredictionDriverNumber(int driverNumber) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_predictionKey, driverNumber);
  }
}