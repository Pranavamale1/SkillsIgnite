// lib/video_lecture_screen.dart
import 'package:flutter/material.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class VideoLectureScreen extends StatefulWidget {
  // Humne constructor ko update kiya hai taaki ye poori list le sake
  final String playNowVideoId;
  final List<Map<String, dynamic>> allLectures;

  const VideoLectureScreen({
    Key? key,
    required this.playNowVideoId,
    required this.allLectures,
  }) : super(key: key);

  @override
  _VideoLectureScreenState createState() => _VideoLectureScreenState();
}

class _VideoLectureScreenState extends State<VideoLectureScreen> {
  late YoutubePlayerController _controller;

  @override
  void initState() {
    super.initState();
    _controller = YoutubePlayerController(
      initialVideoId: widget.playNowVideoId, // Pehla video play karein
      flags: const YoutubePlayerFlags(autoPlay: true, mute: false),
    );
  }

  @override
  void deactivate() {
    _controller.pause();
    super.deactivate();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  // Naya function: List mein se video play karne ke liye
  void _playVideo(String videoId) {
    _controller.load(videoId);
  }

  @override
  Widget build(BuildContext context) {
    return YoutubePlayerBuilder(
      player: YoutubePlayer(
        controller: _controller,
        showVideoProgressIndicator: true,
        progressIndicatorColor: Colors.blueAccent,
        topActions: [
          const SizedBox(width: 8.0),
          Expanded(
            child: Text(
              _controller.metadata.title,
              style: const TextStyle(color: Colors.white, fontSize: 18.0),
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
            ),
          ),
        ],
      ),
      builder: (context, player) {
        return Scaffold(
          appBar: AppBar(
            title: const Text("Video Lecture"),
            backgroundColor: const Color(0xFF001f3f),
            foregroundColor: Colors.white,
          ),
          body: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              player, // Ye video player hai

              const Padding(
                padding: EdgeInsets.fromLTRB(16.0, 16.0, 16.0, 8.0),
                child: Text(
                  "Topics", // Title
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),

              // Baaki lectures ki list
              Expanded(
                child: ListView.builder(
                  itemCount: widget.allLectures.length,
                  itemBuilder: (context, index) {
                    final lecture = widget.allLectures[index];
                    final videoId = lecture['id'] as String;
                    final title =
                        lecture['title'] as String? ?? 'Lecture Topic';

                    return _buildLectureListItem(
                      videoId: videoId,
                      title: title,
                      isPlaying: _controller.metadata.videoId == videoId,
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // Naya Widget: List item design karne ke liye
  Widget _buildLectureListItem({
    required String videoId,
    required String title,
    required bool isPlaying,
  }) {
    return InkWell(
      onTap: () => _playVideo(videoId),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
        color: isPlaying ? Colors.blue.withOpacity(0.1) : Colors.transparent,
        child: Row(
          children: [
            // Thumbnail
            Container(
              width: 120,
              height: 70,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                color: Colors.black,
                image: DecorationImage(
                  image: NetworkImage(
                    YoutubePlayer.getThumbnail(videoId: videoId),
                  ),
                  fit: BoxFit.cover,
                ),
              ),
              child: const Center(
                child: Icon(
                  Icons.play_circle_fill,
                  color: Colors.white70,
                  size: 30,
                ),
              ),
            ),
            const SizedBox(width: 12),
            // Title
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  if (isPlaying)
                    const Text(
                      "Now Playing...",
                      style: TextStyle(fontSize: 12, color: Colors.blueAccent),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
