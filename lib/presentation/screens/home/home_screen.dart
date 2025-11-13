import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kartal/kartal.dart';
import 'package:music_generator/core/extension/dynamic_size.dart';
import 'package:music_generator/core/singleton/global_providers.dart';
import 'package:music_generator/core/theme/container/app_container_style.dart';
import 'package:music_generator/presentation/providers/music_player_controller.dart';
import 'package:music_generator/presentation/screens/music_player/music_player_screen.dart';
import 'package:music_generator/presentation/screens/saved_tracks/saved_tracks_screen.dart';
import 'package:music_generator/presentation/widgets/mini_player_widget.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  final TextEditingController _textEditingController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    final trackState = ref.watch(trackControllerProvider);
    final playerState = ref.watch(musicPlayerProvider);
    
    return SafeArea(
      top: false,
      bottom: true,
      child: Scaffold(
        appBar: AppBar(
          title: Text('Create Music', style: Theme.of(context).textTheme.titleLarge?.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w800,
          )),
          centerTitle: false,
          actions: [
            IconButton(
              icon: const Icon(Icons.library_music),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const SavedTracksScreen(),
                  ),
                );
              },
              tooltip: 'Saved Tracks',
            ),
            const SizedBox(width: 8),
            Container(
              height: 40,
              decoration: AppContainerStyles.primaryContainer(context),
              child: Row(
                children: [
                  Icon(Icons.star),
                  Text('Pro'),
                ],
              ),
            )
          ],
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: context.padding.low,
            child: Column(
              children: [
                Container(
                  height: context.dynamicHeight(0.4),
                  decoration: AppContainerStyles.glassContainer(context),
                  child: TextFormField(
                    controller: _textEditingController,
                    maxLines: 15,
                    decoration: InputDecoration(
                      hintText: 'A chill pop song about the place where we used to go with my love',
                      hintStyle: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: Colors.grey.shade600,
                        fontWeight: FontWeight.bold
                      ),
                      fillColor: Colors.black,
                      contentPadding: context.padding.low,
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                    ),
                  ),
                ),
                ElevatedButton(
                onPressed: (){
                  FocusScope.of(context).unfocus();
                  ref.read(trackControllerProvider.notifier).generateMusic();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.black,
      
                ), 
                child: Row(
                  children: [
                    Icon(Icons.music_note),
                    Text('Create'),
                  ],
                )),
                const SizedBox(height: 20),
                //state kısmı
                _trackStatus(trackState),
              ],
            ),
          ),
        ),
        bottomNavigationBar: playerState.currentTrack != null 
            ? const MiniPlayerWidget()
            : null,
      ),
    );
  }
  Widget _trackStatus(AsyncValue trackState){
    return trackState.when(
      data: (result){
        if(result == null) return const SizedBox.shrink();

        final status = result.data.status.toUpperCase();
        
        // Check if still generating/pending
        if (status == 'PENDING' || status == 'GENERATING') {
          return _loadingWidget("Generating music...");
        }

        // Check if generation is complete (any SUCCESS status)
        if (status.contains('SUCCESS')) {
          if (result.data.response != null && result.data.response!.data.isNotEmpty) {
            return _trackListWidget(result.data.response!.data);
          }
          return Text('No audio data available', style: Theme.of(context).textTheme.bodyLarge?.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.bold
          ));
        }

        return Text('Status: $status', style: Theme.of(context).textTheme.bodyLarge?.copyWith(
          color: Colors.white,
          fontWeight: FontWeight.bold
        ));
    }, 
    loading: () => _loadingWidget("Processing..."),
    error: (e, st) => Text("Error: $e"),
    );
  }
  /// Loading Widget
  Widget _loadingWidget(String text) {
    return Row(
      children: [
        const CircularProgressIndicator(),
        const SizedBox(width: 10),
        Text(
          text,
          style: const TextStyle(color: Colors.white),
        ),
      ],
    );
  }

  /// Track List Widget
  Widget _trackListWidget(List tracks) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("Generation Complete!",
            style: TextStyle(
                color: Colors.greenAccent,
                fontSize: 18,
                fontWeight: FontWeight.bold)),
        const SizedBox(height: 16),
        Text("${tracks.length} Track(s) Generated",
            style: const TextStyle(color: Colors.white70, fontSize: 14)),
        const SizedBox(height: 16),
        ...tracks.map((track) => _trackCard(track)).toList(),
      ],
    );
  }

  /// Single Track Card Widget
  Widget _trackCard(dynamic track) {
    final audioUrl = track.streamAudioUrl ?? track.audioUrl;
    final imageUrl = track.imageUrl;
    
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white.withOpacity(0.1)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Album Art
          if (imageUrl != null)
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                imageUrl,
                width: 60,
                height: 60,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  width: 60,
                  height: 60,
                  color: Colors.grey.shade800,
                  child: const Icon(Icons.music_note, color: Colors.white),
                ),
              ),
            )
          else
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: Colors.grey.shade800,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(Icons.music_note, color: Colors.white),
            ),
          const SizedBox(width: 12),
          // Track Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  track.title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  track.tags,
                  style: TextStyle(
                    color: Colors.grey.shade400,
                    fontSize: 12,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          // Play Button
          IconButton(
            onPressed: audioUrl.isNotEmpty ? () async {
              final trackState = ref.read(trackControllerProvider);
              final musicPlayerController = ref.read(musicPlayerProvider.notifier);
              
              // Get all tracks from current state
              if (trackState.value?.data.response != null) {
                final tracks = trackState.value!.data.response!.data;
                final currentIndex = tracks.indexWhere((t) => t.id == track.id);
                
                // Load playlist and start playing
                await musicPlayerController.loadPlaylist(tracks, currentIndex);
                
                // Navigate to music player screen
                if (context.mounted) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const MusicPlayerScreen(),
                    ),
                  );
                }
              }
            } : null,
            icon: const Icon(Icons.play_circle_filled),
            color: Colors.greenAccent,
            iconSize: 40,
          ),
        ],
      ),
    );
  }
}