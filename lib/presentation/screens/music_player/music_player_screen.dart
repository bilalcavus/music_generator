import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:music_generator/presentation/providers/music_player_controller.dart';

class MusicPlayerScreen extends ConsumerWidget {
  const MusicPlayerScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final playerState = ref.watch(musicPlayerProvider);
    final playerController = ref.read(musicPlayerProvider.notifier);
    final currentTrack = playerState.currentTrack;

    if (currentTrack == null) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Music Player'),
        ),
        body: const Center(
          child: Text('No track selected'),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Now Playing'),
        centerTitle: true,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Theme.of(context).primaryColor.withOpacity(0.3),
              Theme.of(context).scaffoldBackgroundColor,
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              children: [
                const Spacer(),
                // Album Art
                _buildAlbumArt(currentTrack),
                const SizedBox(height: 40),
                // Track Info
                _buildTrackInfo(currentTrack),
                const SizedBox(height: 40),
                // Progress Bar
                _buildProgressBar(context, playerState, playerController),
                const SizedBox(height: 40),
                // Control Buttons
                _buildControls(context, playerState, playerController),
                const Spacer(),
                // Playlist Info
                if (playerState.playlist.length > 1)
                  _buildPlaylistInfo(playerState),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAlbumArt(dynamic track) {
    return Hero(
      tag: 'album_art_${track.id}',
      child: Container(
        width: 300,
        height: 300,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.3),
              blurRadius: 30,
              spreadRadius: 5,
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: track.imageUrl != null
              ? Image.network(
                  track.imageUrl!,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) =>
                      _buildDefaultArt(),
                )
              : _buildDefaultArt(),
        ),
      ),
    );
  }

  Widget _buildDefaultArt() {
    return Container(
      color: Colors.grey.shade800,
      child: const Center(
        child: Icon(
          Icons.music_note,
          size: 100,
          color: Colors.white,
        ),
      ),
    );
  }

  Widget _buildTrackInfo(dynamic track) {
    return Column(
      children: [
        Text(
          track.title,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
          textAlign: TextAlign.center,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 8),
        Text(
          track.tags,
          style: TextStyle(
            color: Colors.grey.shade400,
            fontSize: 16,
          ),
          textAlign: TextAlign.center,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }

  Widget _buildProgressBar(
    BuildContext context,
    MusicPlayerState playerState,
    MusicPlayerController controller,
  ) {
    final maxDuration = playerState.totalDuration.inSeconds.toDouble();
    final currentPosition = playerState.currentPosition.inSeconds.toDouble();
    
    // Ensure current position doesn't exceed max duration
    final safePosition = maxDuration > 0 
        ? currentPosition.clamp(0.0, maxDuration)
        : 0.0;
    final safeMax = maxDuration > 0 ? maxDuration : 1.0;
    
    return Column(
      children: [
        SliderTheme(
          data: SliderTheme.of(context).copyWith(
            trackHeight: 4,
            thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 6),
            overlayShape: const RoundSliderOverlayShape(overlayRadius: 14),
            activeTrackColor: Colors.greenAccent,
            inactiveTrackColor: Colors.grey.shade800,
            thumbColor: Colors.greenAccent,
            overlayColor: Colors.greenAccent.withOpacity(0.2),
          ),
          child: Slider(
            value: safePosition,
            max: safeMax,
            onChanged: (value) {
              controller.seek(Duration(seconds: value.toInt()));
            },
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                _formatDuration(playerState.currentPosition),
                style: TextStyle(color: Colors.grey.shade400, fontSize: 12),
              ),
              Text(
                _formatDuration(playerState.totalDuration),
                style: TextStyle(color: Colors.grey.shade400, fontSize: 12),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildControls(
    BuildContext context,
    MusicPlayerState playerState,
    MusicPlayerController controller,
  ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Previous Button
        if (playerState.playlist.length > 1)
          IconButton(
            onPressed: controller.playPrevious,
            icon: const Icon(Icons.skip_previous),
            iconSize: 48,
            color: Colors.white,
          ),
        const SizedBox(width: 20),
        // Play/Pause Button
        Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: const LinearGradient(
              colors: [Colors.greenAccent, Colors.green],
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.greenAccent.withOpacity(0.4),
                blurRadius: 20,
                spreadRadius: 2,
              ),
            ],
          ),
          child: IconButton(
            onPressed: controller.togglePlayPause,
            icon: Icon(
              playerState.isPlaying ? Icons.pause : Icons.play_arrow,
            ),
            iconSize: 48,
            color: Colors.black,
          ),
        ),
        const SizedBox(width: 20),
        // Next Button
        if (playerState.playlist.length > 1)
          IconButton(
            onPressed: controller.playNext,
            icon: const Icon(Icons.skip_next),
            iconSize: 48,
            color: Colors.white,
          ),
      ],
    );
  }

  Widget _buildPlaylistInfo(MusicPlayerState playerState) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        'Track ${playerState.currentIndex + 1} of ${playerState.playlist.length}',
        style: TextStyle(
          color: Colors.grey.shade400,
          fontSize: 12,
        ),
      ),
    );
  }

  String _formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final minutes = twoDigits(duration.inMinutes.remainder(60));
    final seconds = twoDigits(duration.inSeconds.remainder(60));
    return '$minutes:$seconds';
  }
}

