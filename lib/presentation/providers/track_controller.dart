import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:music_generator/core/singleton/global_providers.dart';
import 'package:music_generator/data/models/track_status_response.dart';

class TrackController extends AsyncNotifier<TrackStatusResponse?> {
  Timer? _pollingTimer;
  
  @override
  FutureOr<TrackStatusResponse?> build() {
    return null; //baslangic icin null 
  }

  void startPolling(String taskId){
      _pollingTimer?.cancel();
      final api = ref.read(apiServiceProvider);

      _pollingTimer = Timer.periodic(const Duration(seconds: 2), (timer) async {
        try {
          final status = await api.fetchGeneratedTrackStatus(taskId);
          state = AsyncData(status);

          final statusStr = status.data.status.toUpperCase();
          if(statusStr.contains('SUCCESS') || statusStr == 'FAILED' || statusStr == 'ERROR'){
            timer.cancel();
            
            if (statusStr.contains('SUCCESS') && status.data.response != null) {
              final savedRepo = ref.read(savedTracksRepositoryProvider);
              await savedRepo.saveTracks(status.data.response!.data, taskId);
            }
          }
        } catch (_) {
          
        }
      });
    }

  Future<void> generateMusic() async {
    state = const AsyncLoading();

    try {
      final api = ref.read(apiServiceProvider);
      final result = await api.generateTrack();

      final taskId = result.data.taskId;

      startPolling(taskId);
    } catch (e, st) {
      state = AsyncError(e, st);
    }

    
  }
}
