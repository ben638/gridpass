import 'package:dio/dio.dart';
import 'package:gridpass/features/pit_stop/data/pit_stop_model.dart';
import 'package:gridpass/core/api/dio_client.dart';

class PitStopRepository {

  final DioClient _client;

  PitStopRepository(this._client);

  Future<List<DriverTelemetryModel>> getTelemetry({String circuit = 'monaco'}) async {
    try {
      final response = await _client.dio.get(
        '/pit-stop/telemetry',
        //queryParameters: {'circuit': circuit},
      );
      final list = response.data as List<dynamic>;
      return list
          .map((json) => DriverTelemetryModel.fromJson(json as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      throw Exception('Erreur réseau (${e.response?.statusCode ?? 'offline'})');
    }
  }
}