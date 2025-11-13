import 'package:hive/hive.dart';

part 'saved_track.g.dart';

@HiveType(typeId: 0)
class SavedTrack extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String audioUrl;

  @HiveField(2)
  final String title;

  @HiveField(3)
  final String tags;

  @HiveField(4)
  final double? duration;

  @HiveField(5)
  final String? imageUrl;

  @HiveField(6)
  final String? streamAudioUrl;

  @HiveField(7)
  final DateTime savedAt;

  @HiveField(8)
  final String taskId;

  SavedTrack({
    required this.id,
    required this.audioUrl,
    required this.title,
    required this.tags,
    this.duration,
    this.imageUrl,
    this.streamAudioUrl,
    required this.savedAt,
    required this.taskId,
  });

  factory SavedTrack.fromAudioData(dynamic audioData, String taskId) {
    return SavedTrack(
      id: audioData.id,
      audioUrl: audioData.audioUrl,
      title: audioData.title,
      tags: audioData.tags,
      duration: audioData.duration,
      imageUrl: audioData.imageUrl,
      streamAudioUrl: audioData.streamAudioUrl,
      savedAt: DateTime.now(),
      taskId: taskId,
    );
  }
}

