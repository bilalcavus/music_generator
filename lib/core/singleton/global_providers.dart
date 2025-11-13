import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:music_generator/data/models/track_status_response.dart';
import 'package:music_generator/data/repositories/saved_tracks_repository.dart';
import 'package:music_generator/presentation/providers/track_controller.dart';
import 'package:music_generator/services/api_service.dart';

final savedTracksRepositoryProvider = Provider<SavedTracksRepository>((ref) {
  return SavedTracksRepository();
});

final trackControllerProvider =
    AsyncNotifierProvider<TrackController, TrackStatusResponse?>(
  TrackController.new,
);


final apiServiceProvider = Provider<ApiService>((ref) {
  return ApiService();
});


