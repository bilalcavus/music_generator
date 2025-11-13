import 'dart:async';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:music_generator/data/models/track_status_response.dart';

class TimeoutException implements Exception {
  final String message;
  TimeoutException(this.message);
  
  @override
  String toString() => message;
}

class MusicPlayerState {
  final AudioData? currentTrack;
  final bool isPlaying;
  final Duration currentPosition;
  final Duration totalDuration;
  final List<AudioData> playlist;
  final int currentIndex;

  const MusicPlayerState({
    this.currentTrack,
    this.isPlaying = false,
    this.currentPosition = Duration.zero,
    this.totalDuration = Duration.zero,
    this.playlist = const [],
    this.currentIndex = 0,
  });

  MusicPlayerState copyWith({
    AudioData? currentTrack,
    bool? isPlaying,
    Duration? currentPosition,
    Duration? totalDuration,
    List<AudioData>? playlist,
    int? currentIndex,
  }) {
    return MusicPlayerState(
      currentTrack: currentTrack ?? this.currentTrack,
      isPlaying: isPlaying ?? this.isPlaying,
      currentPosition: currentPosition ?? this.currentPosition,
      totalDuration: totalDuration ?? this.totalDuration,
      playlist: playlist ?? this.playlist,
      currentIndex: currentIndex ?? this.currentIndex,
    );
  }
}

class MusicPlayerController extends Notifier<MusicPlayerState> {
  @override
  MusicPlayerState build() {
    _initPlayer();
    return const MusicPlayerState();
  }

  final AudioPlayer _audioPlayer = AudioPlayer();
  StreamSubscription<Duration>? _positionSubscription;
  StreamSubscription<Duration>? _durationSubscription;
  StreamSubscription<PlayerState>? _playerStateSubscription;

  void _initPlayer() {
    _positionSubscription = _audioPlayer.onPositionChanged.listen((position) {
      state = state.copyWith(currentPosition: position);
    });

    _durationSubscription = _audioPlayer.onDurationChanged.listen((duration) {
      state = state.copyWith(totalDuration: duration);
    });

    _playerStateSubscription = _audioPlayer.onPlayerStateChanged.listen((playerState) {
      state = state.copyWith(isPlaying: playerState == PlayerState.playing);
      
      if (playerState == PlayerState.completed) {
        playNext();
      }
    });
  }

  Future<void> loadPlaylist(List<AudioData> tracks, int startIndex) async {
    state = state.copyWith(
      playlist: tracks,
      currentIndex: startIndex,
      currentTrack: tracks[startIndex],
    );
    await playTrack(tracks[startIndex]);
  }

  Future<void> playTrack(AudioData track) async {
    try {
      await _audioPlayer.stop();
      final audioUrl = track.streamAudioUrl ?? track.audioUrl;
      
      if (audioUrl.isEmpty) {
        debugPrint('Audio URL is empty for track: ${track.title}');
        return;
      }

      debugPrint('Playing track: ${track.title}');
      debugPrint('Audio URL: $audioUrl');
      
      await _audioPlayer.setSourceUrl(audioUrl);
      
      await _audioPlayer.resume().timeout(
        const Duration(seconds: 10),
        onTimeout: () {
          debugPrint('Play timeout for track: ${track.title}');
          throw TimeoutException('Failed to start playback');
        },
      );
      
      state = state.copyWith(
        currentTrack: track,
        isPlaying: true,
      );
      
      debugPrint('Successfully started playing: ${track.title}');
    } on TimeoutException catch (e) {
      debugPrint('Timeout error playing track: $e');
      state = state.copyWith(isPlaying: false);
    } catch (e) {
      debugPrint('Error playing track: $e');
      state = state.copyWith(isPlaying: false);
    }
  }

  Future<void> togglePlayPause() async {
    if (state.isPlaying) {
      await _audioPlayer.pause();
    } else {
      await _audioPlayer.resume();
    }
  }

  Future<void> seek(Duration position) async {
    await _audioPlayer.seek(position);
  }

  Future<void> playNext() async {
    if (state.playlist.isEmpty) return;
    
    final nextIndex = (state.currentIndex + 1) % state.playlist.length;
    state = state.copyWith(currentIndex: nextIndex);
    await playTrack(state.playlist[nextIndex]);
  }

  Future<void> playPrevious() async {
    if (state.playlist.isEmpty) return;
    
    final prevIndex = state.currentIndex == 0 
        ? state.playlist.length - 1 
        : state.currentIndex - 1;
    state = state.copyWith(currentIndex: prevIndex);
    await playTrack(state.playlist[prevIndex]);
  }

  Future<void> stop() async {
    await _audioPlayer.stop();
    state = state.copyWith(
      isPlaying: false,
      currentPosition: Duration.zero,
    );
  }

  void dispose() {
    _positionSubscription?.cancel();
    _durationSubscription?.cancel();
    _playerStateSubscription?.cancel();
    _audioPlayer.dispose();
  }
}

final musicPlayerProvider = NotifierProvider<MusicPlayerController, MusicPlayerState>(() {
  return MusicPlayerController();
});

