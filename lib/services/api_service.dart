import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';
import 'package:music_generator/data/models/generate_response.dart';
import 'package:music_generator/data/models/track_status_response.dart';

class ApiService {
  ApiService([Dio? client]) : _client = client ?? Dio(_defaultOptions);

  final Dio _client;
  static final BaseOptions _defaultOptions = BaseOptions(
    baseUrl: 'https://api.sunoapi.org/api/v1',
    connectTimeout: const Duration(seconds: 10),
    receiveTimeout: const Duration(seconds: 20),
    headers: {
      'Authorization': 'Bearer df75433bdc60770eb03570555dac3443',
      'Content-Type': 'application/json'
    }
  );

  Future<GenerateResponse> generateTrack() async {
    try {
      final response = await _client.post<Map<String, dynamic>>(
        '/generate',
        data: {
          'prompt': 'A peaceful acoustic guitar melody with soft vocals, folk style',
          'customMode': false,
          'instrumental': false,
          'model': 'V3_5',
          'callBackUrl': 'https://bilalcavus.github.io/MyPortfolio'
        },
      );
      debugPrint('response data: ${response.data}');
      return GenerateResponse.fromJson(response.data!);
    } catch (e) {
      debugPrint('Generate Track Error: $e');
      rethrow;
    }
  }

  Future<TrackStatusResponse> fetchGeneratedTrackStatus(String taskId) async {
    try {
      final response = await _client.get<Map<String, dynamic>>('/generate/record-info', queryParameters: {'taskId': taskId});

      debugPrint('Track Status Response: ${response.data}');

      if (response.data == null) {
        throw Exception('Response data is null');
      }

      final result = TrackStatusResponse.fromJson(response.data!);

      final statusStr = result.data.status.toUpperCase();
      if (statusStr.contains('SUCCESS')) {
        debugPrint('Generation complete! Status: ${result.data.status}');
        if (result.data.response != null) {
          debugPrint('Number of tracks: ${result.data.response!.data.length}');
        }
      } else if (statusStr == 'PENDING' || statusStr == 'GENERATING') {
        debugPrint('Still generating... Status: ${result.data.status}');
      } else {
        debugPrint('Generation status: ${result.data.status}');
      }

      return result;
    } catch (e, stackTrace) {
      debugPrint('Track Status Error: $e');
      debugPrint('Stack trace: $stackTrace');
      rethrow;
    }
  }
}
