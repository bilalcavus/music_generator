// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'saved_track.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class SavedTrackAdapter extends TypeAdapter<SavedTrack> {
  @override
  final int typeId = 0;

  @override
  SavedTrack read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return SavedTrack(
      id: fields[0] as String,
      audioUrl: fields[1] as String,
      title: fields[2] as String,
      tags: fields[3] as String,
      duration: fields[4] as double?,
      imageUrl: fields[5] as String?,
      streamAudioUrl: fields[6] as String?,
      savedAt: fields[7] as DateTime,
      taskId: fields[8] as String,
    );
  }

  @override
  void write(BinaryWriter writer, SavedTrack obj) {
    writer
      ..writeByte(9)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.audioUrl)
      ..writeByte(2)
      ..write(obj.title)
      ..writeByte(3)
      ..write(obj.tags)
      ..writeByte(4)
      ..write(obj.duration)
      ..writeByte(5)
      ..write(obj.imageUrl)
      ..writeByte(6)
      ..write(obj.streamAudioUrl)
      ..writeByte(7)
      ..write(obj.savedAt)
      ..writeByte(8)
      ..write(obj.taskId);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SavedTrackAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
