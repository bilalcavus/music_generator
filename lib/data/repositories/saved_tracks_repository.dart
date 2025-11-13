import 'package:flutter/foundation.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:music_generator/data/models/saved_track.dart';
import 'package:music_generator/data/models/track_status_response.dart';

class SavedTracksRepository {
  static const String _boxName = 'saved_tracks';
  Box<SavedTrack>? _box;

  Future<void> init() async {
    try {
      await Hive.initFlutter();
      if (!Hive.isAdapterRegistered(0)) {
        Hive.registerAdapter(SavedTrackAdapter());
      }
      _box = await Hive.openBox<SavedTrack>(_boxName);
      debugPrint('Hive initialized successfully');
    } catch (e) {
      debugPrint('Error initializing Hive: $e');
    }
  }

  Future<void> saveTracks(List<AudioData> tracks, String taskId) async {
    try {
      final box = _box ?? await Hive.openBox<SavedTrack>(_boxName);
      
      for (final track in tracks) {
        final savedTrack = SavedTrack.fromAudioData(track, taskId);
        await box.put(track.id, savedTrack);
      }
      
      debugPrint('Saved ${tracks.length} tracks to local storage');
    } catch (e) {
      debugPrint('Error saving tracks: $e');
    }
  }

  Future<void> saveTrack(AudioData track, String taskId) async {
    try {
      final box = _box ?? await Hive.openBox<SavedTrack>(_boxName);
      final savedTrack = SavedTrack.fromAudioData(track, taskId);
      await box.put(track.id, savedTrack);
      debugPrint('Saved track: ${track.title}');
    } catch (e) {
      debugPrint('Error saving track: $e');
    }
  }

  List<SavedTrack> getAllTracks() {
    try {
      final box = _box ?? Hive.box<SavedTrack>(_boxName);
      final tracks = box.values.toList();
      tracks.sort((a, b) => b.savedAt.compareTo(a.savedAt));
      return tracks;
    } catch (e) {
      debugPrint('Error getting tracks: $e');
      return [];
    }
  }

  SavedTrack? getTrackById(String id) {
    try {
      final box = _box ?? Hive.box<SavedTrack>(_boxName);
      return box.get(id);
    } catch (e) {
      debugPrint('Error getting track: $e');
      return null;
    }
  }

  Future<void> deleteTrack(String id) async {
    try {
      final box = _box ?? await Hive.openBox<SavedTrack>(_boxName);
      await box.delete(id);
      debugPrint('Deleted track: $id');
    } catch (e) {
      debugPrint('Error deleting track: $e');
    }
  }

  Future<void> clearAll() async {
    try {
      final box = _box ?? await Hive.openBox<SavedTrack>(_boxName);
      await box.clear();
      debugPrint('Cleared all saved tracks');
    } catch (e) {
      debugPrint('Error clearing tracks: $e');
    }
  }

  bool isTrackSaved(String id) {
    try {
      final box = _box ?? Hive.box<SavedTrack>(_boxName);
      return box.containsKey(id);
    } catch (e) {
      debugPrint('Error checking if track is saved: $e');
      return false;
    }
  }

  int get trackCount {
    try {
      final box = _box ?? Hive.box<SavedTrack>(_boxName);
      return box.length;
    } catch (e) {
      debugPrint('Error getting track count: $e');
      return 0;
    }
  }
}

