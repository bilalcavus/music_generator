import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kartal/kartal.dart';
import 'package:music_generator/core/singleton/global_providers.dart';
import 'package:music_generator/data/models/saved_track.dart';
import 'package:music_generator/data/models/track_status_response.dart';
import 'package:music_generator/presentation/providers/music_player_controller.dart';
import 'package:music_generator/presentation/screens/music_player/music_player_screen.dart';

class SavedTracksScreen extends ConsumerStatefulWidget {
  const SavedTracksScreen({super.key});

  @override
  ConsumerState<SavedTracksScreen> createState() => _SavedTracksScreenState();
}

class _SavedTracksScreenState extends ConsumerState<SavedTracksScreen> {
  List<SavedTrack> _savedTracks = [];

  @override
  void initState() {
    super.initState();
    _loadTracks();
  }

  void _loadTracks() {
    final repo = ref.read(savedTracksRepositoryProvider);
    setState(() {
      _savedTracks = repo.getAllTracks();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Saved Tracks'),
        centerTitle: true,
        actions: [
          if (_savedTracks.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.delete_sweep),
              onPressed: () => _showClearAllDialog(),
              tooltip: 'Clear All',
            ),
        ],
      ),
      body: _savedTracks.isEmpty
          ? _buildEmptyState()
          : _buildTracksList(),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.music_note_outlined,
            size: 100,
            color: Colors.grey.shade600,
          ),
          const SizedBox(height: 16),
          Text(
            'No Saved Tracks',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.grey.shade400,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Generate some music to see them here',
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey.shade600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTracksList() {
    return ListView.builder(
      padding: context.padding.low,
      itemCount: _savedTracks.length,
      itemBuilder: (context, index) {
        final track = _savedTracks[index];
        return _buildTrackCard(track);
      },
    );
  }

  Widget _buildTrackCard(SavedTrack track) {
    return Dismissible(
      key: Key(track.id),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: Colors.red,
          borderRadius: BorderRadius.circular(12),
        ),
        child: const Icon(Icons.delete, color: Colors.white),
      ),
      onDismissed: (direction) {
        _deleteTrack(track);
      },
      child: Container(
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
            if (track.imageUrl != null)
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(
                  track.imageUrl!,
                  width: 60,
                  height: 60,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => _buildDefaultArt(),
                ),
              )
            else
              _buildDefaultArt(),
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
                  const SizedBox(height: 4),
                  Text(
                    _formatDate(track.savedAt),
                    style: TextStyle(
                      color: Colors.grey.shade600,
                      fontSize: 10,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            // Play Button
            IconButton(
              onPressed: () => _playTrack(track),
              icon: const Icon(Icons.play_circle_filled),
              color: Colors.greenAccent,
              iconSize: 40,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDefaultArt() {
    return Container(
      width: 60,
      height: 60,
      decoration: BoxDecoration(
        color: Colors.grey.shade800,
        borderRadius: BorderRadius.circular(8),
      ),
      child: const Icon(Icons.music_note, color: Colors.white),
    );
  }

  void _playTrack(SavedTrack track) {
    final musicPlayerController = ref.read(musicPlayerProvider.notifier);
    
    // Convert all saved tracks to AudioData
    final audioTracks = _savedTracks.map((st) => AudioData(
      id: st.id,
      audioUrl: st.audioUrl,
      title: st.title,
      tags: st.tags,
      duration: st.duration,
      imageUrl: st.imageUrl,
      streamAudioUrl: st.streamAudioUrl,
    )).toList();
    
    final currentIndex = _savedTracks.indexWhere((t) => t.id == track.id);
    
    // Load playlist and start playing
    musicPlayerController.loadPlaylist(audioTracks, currentIndex);
    
    // Navigate to music player screen
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const MusicPlayerScreen(),
      ),
    );
  }

  void _deleteTrack(SavedTrack track) {
    final repo = ref.read(savedTracksRepositoryProvider);
    repo.deleteTrack(track.id);
    _loadTracks();
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${track.title} deleted'),
        action: SnackBarAction(
          label: 'Undo',
          onPressed: () {
            // Note: Implementing undo would require keeping track of deleted items
          },
        ),
      ),
    );
  }

  void _showClearAllDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Clear All Tracks?'),
        content: const Text('This will delete all saved tracks. This action cannot be undone.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              final repo = ref.read(savedTracksRepositoryProvider);
              repo.clearAll();
              _loadTracks();
              Navigator.pop(context);
              
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('All tracks deleted')),
              );
            },
            child: const Text('Clear All', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);
    
    if (difference.inMinutes < 1) {
      return 'Just now';
    } else if (difference.inHours < 1) {
      return '${difference.inMinutes}m ago';
    } else if (difference.inDays < 1) {
      return '${difference.inHours}h ago';
    } else if (difference.inDays < 7) {
      return '${difference.inDays}d ago';
    } else {
      return '${date.day}/${date.month}/${date.year}';
    }
  }
}

