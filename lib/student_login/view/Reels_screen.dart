import 'dart:async';
import 'dart:convert';
import 'dart:ui'; // Used for ImageFilter
import 'package:flutter/gestures.dart'; // 🔹 FIXED: This is required for scrolling
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:shimmer/shimmer.dart';
// import 'package:share_plus/share_plus.dart'; // Not needed as share is disabled

// --- Constants (Colors & Styles) ---

// 🔹 DANGER: The key you pasted before is now public.
// Please get a NEW key from https://console.cloud.google.com/apis/dashboard
const String YOUR_YOUTUBE_API_KEY = "GEMINI_API_KEY_REDACTED";

// Pastel Color Palette
const Color kReelBgColor = Color(0xFFF8F9FB); // Light background
const Color kPastelBlue = Color(0xFFE0F7FA);
const Color kPastelLavender = Color(0xFFF3E5F5);
const Color kPastelMint = Color(0xFFE8F5E9);
const Color kPastelPeach = Color(0xFFFFF3E0);
const Color kPrimaryText = Color(0xFF263238);
const Color kSecondaryText = Color(0xFF607D8B);

// 🔹 ADDED: List of colors for comment avatars
const List<Color> kPastelColors = [
  kPastelBlue,
  kPastelLavender,
  kPastelMint,
  kPastelPeach,
];

// Gradients
const LinearGradient kBgGradient = LinearGradient(
  colors: [kPastelBlue, kPastelLavender, kPastelPeach],
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
);
const LinearGradient kOverlayGradient = LinearGradient(
  colors: [
    Colors.black54,
    Colors.transparent,
    Colors.transparent,
    Colors.black87,
  ],
  begin: Alignment.topCenter,
  end: Alignment.bottomCenter,
  stops: [0.0, 0.2, 0.8, 1.0],
);

// Text Styles
final TextStyle kHeadlineStyle = GoogleFonts.inter(
  fontSize: 28,
  fontWeight: FontWeight.w700,
  color: kPrimaryText,
);
final TextStyle kTitleStyle = GoogleFonts.inter(
  fontSize: 16,
  fontWeight: FontWeight.w600,
  color: Colors.white,
  shadows: [const Shadow(blurRadius: 2, color: Colors.black26)],
);
final TextStyle kSubtitleStyle = GoogleFonts.inter(
  fontSize: 14,
  color: Colors.white.withOpacity(0.9),
);
final TextStyle kChipStyle = GoogleFonts.inter(
  fontSize: 13,
  fontWeight: FontWeight.w600,
  color: kPrimaryText,
);

// --- Data Model ---

class TechReelVideo {
  final String videoId;
  final String title;
  final String channelTitle;
  final String thumbnailUrl;
  final String channelAvatarUrl; // We'll mock this for simplicity

  TechReelVideo({
    required this.videoId,
    required this.title,
    required this.channelTitle,
    required this.thumbnailUrl,
    required this.channelAvatarUrl,
  });

  factory TechReelVideo.fromJson(Map<String, dynamic> item) {
    final snippet = item['snippet'];
    // Handle cases where 'id' or 'videoId' might be missing or structured differently
    final videoId =
        (item['id'] is Map) ? item['id']['videoId'] : (item['id'] as String?);

    if (videoId == null) {
      // Return a default/empty video or throw an error
      // This handles cases where a search result isn't a video (e.g., channel, playlist)
      throw Exception("Invalid video item in search result.");
    }

    return TechReelVideo(
      videoId: videoId,
      title: snippet['title'] ?? 'No Title',
      channelTitle: snippet['channelTitle'] ?? 'No Channel',
      thumbnailUrl:
          snippet['thumbnails']?['high']?['url'] ??
          'https://placehold.co/600x400/E0F7FA/263238?text=No+Thumbnail',
      // We'll use a placeholder, ensuring channelTitle is not null
      channelAvatarUrl:
          'https://placehold.co/100x100/E0F7FA/263238?text=${(snippet['channelTitle'] ?? '?')[0]}',
    );
  }
}

// --- State Management (YouTube API Service) ---

class ReelsService extends ChangeNotifier {
  List<TechReelVideo> _reels = [];
  List<TechReelVideo> get reels => _reels;

  bool _isLoading = true;
  bool get isLoading => _isLoading;

  bool _isFetchingMore = false;
  bool get isFetchingMore => _isFetchingMore;

  String? _error;
  String? get error => _error;

  String? _nextPageToken;

  // ⭐ ⭐ ⭐ ⭐ ⭐
  // 🔹 FIXED: Updated the query to match your request
  final String _hardcodedSearchQuery =
      "tech jobs engineering company programming language shorts motivational";
  // 🔹 ADDED: This is the Google Category ID for "Science & Technology"
  final String _videoCategoryId = "28";
  // ⭐ ⭐ ⭐ ⭐ ⭐

  ReelsService() {
    fetchReels();
  }

  Future<void> fetchReels() async {
    if (YOUR_YOUTUBE_API_KEY == "PASTE_YOUR_NEW_API_KEY_HERE") {
      _error = "Please get a new YouTube API Key and add it to line 22.";
      _isLoading = false;
      notifyListeners();
      return;
    }

    _isLoading = true;
    _isFetchingMore = false;
    _error = null;
    _nextPageToken = null;
    _reels.clear();
    notifyListeners();

    try {
      // 🔹 MODIFIED: Using a more reliable query with a Category ID
      final encodedTopic = Uri.encodeComponent(_hardcodedSearchQuery);
      final url =
          'https://www.googleapis.com/youtube/v3/search?part=snippet&type=video&maxResults=20&q=$encodedTopic&videoDuration=short&videoCategoryId=$_videoCategoryId&key=$YOUR_YOUTUBE_API_KEY';

      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final List<dynamic> items = data['items'];

        List<TechReelVideo> validReels = [];
        for (var item in items) {
          try {
            validReels.add(TechReelVideo.fromJson(item));
          } catch (e) {
            print("Skipping invalid item: $e");
          }
        }

        validReels.shuffle();

        _reels.addAll(validReels);
        _nextPageToken = data['nextPageToken'];
      } else {
        final errorData = jsonDecode(response.body);
        throw Exception(
          "Failed to load videos: ${errorData['error']['message']}",
        );
      }
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchMoreReels() async {
    if (isLoading || _isFetchingMore || _nextPageToken == null) return;

    _isFetchingMore = true;
    notifyListeners();

    try {
      // 🔹 MODIFIED: Using a more reliable query with a Category ID
      final encodedTopic = Uri.encodeComponent(_hardcodedSearchQuery);
      final url =
          'https://www.googleapis.com/youtube/v3/search?part=snippet&type=video&maxResults=10&q=$encodedTopic&videoDuration=short&videoCategoryId=$_videoCategoryId&key=$YOUR_YOUTUBE_API_KEY&pageToken=$_nextPageToken';

      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final List<dynamic> items = data['items'];

        List<TechReelVideo> validReels = [];
        for (var item in items) {
          try {
            validReels.add(TechReelVideo.fromJson(item));
          } catch (e) {
            print("Skipping invalid item: $e");
          }
        }

        validReels.shuffle();

        _reels.addAll(validReels);
        _nextPageToken = data['nextPageToken'];
      } else {
        final errorData = jsonDecode(response.body);
        throw Exception(
          "Failed to load more videos: ${errorData['error']['message']}",
        );
      }
    } catch (e) {
      print("Failed to fetch more reels: $e");
    } finally {
      _isFetchingMore = false;
      notifyListeners();
    }
  }
}

// --- Application Entry Point ---

// void main() {
//   runApp(
//     ChangeNotifierProvider(
//       create: (_) => ReelsService(),
//       child: const TechReelsApp(),
//     ),
//   );
// }

// class TechReelsApp extends StatelessWidget {
//   const TechReelsApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       title: 'Tech Reels',
//       theme: ThemeData(
//         brightness: Brightness.light,
//         primaryColor: kPastelBlue,
//         scaffoldBackgroundColor: kReelBgColor,
//       ),
//       home: const ReelsHomePage(),
//     );
//   }
// }

// class ReelsHomePage extends StatelessWidget {
//   const ReelsHomePage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Container(
//         width: double.infinity,
//         height: double.infinity,
//         decoration: const BoxDecoration(gradient: kBgGradient),
//         child: Center(
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Text(
//                 'Tech Reels',
//                 style: kHeadlineStyle,
//               ).animate().fadeIn(delay: 300.ms).slideY(begin: 0.5),
//               Text(
//                 'Your daily feed for tech, coding, and careers.',
//                 style: kSubtitleStyle.copyWith(color: kSecondaryText),
//               ).animate().fadeIn(delay: 500.ms).slideY(begin: 0.5),
//               const SizedBox(height: 50),
//               ElevatedButton.icon(
//                 icon: const Icon(Icons.play_arrow_rounded, color: Colors.white),
//                 label: Text("Watch Tech Reels", style: kTitleStyle.copyWith(fontSize: 18)),
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: kPrimaryText,
//                   padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 20),
//                   shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
//                   elevation: 8,
//                   shadowColor: Colors.black.withOpacity(0.3),
//                 ),
//                 onPressed: () {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(builder: (context) => const TechReelsPage()),
//                   );
//                 },
//               ).animate(onPlay: (c) => c.repeat(reverse: true))
//                .scale(delay: 1.seconds, duration: 1.seconds, begin: const Offset(1,1), end: const Offset(1.05, 1.05))
//                .then(delay: 1.seconds),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// --- Main Reels Page ---

class TechReelsPage extends StatefulWidget {
  const TechReelsPage({super.key});

  @override
  State<TechReelsPage> createState() => _TechReelsPageState();
}

class _TechReelsPageState extends State<TechReelsPage> {
  int _currentPage = 0;
  final PageController _pageController = PageController(initialPage: 0);

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_new,
            color: kPrimaryText.withOpacity(0.8),
          ),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      extendBodyBehindAppBar: true,
      body: Consumer<ReelsService>(
        builder: (context, service, child) {
          return Stack(
            children: [
              // Background Gradient
              Container(decoration: const BoxDecoration(gradient: kBgGradient)),

              // PageView for Reels
              _buildReelsFeed(service),

              if (service.isFetchingMore)
                const Positioned(
                  bottom: 20,
                  left: 0,
                  right: 0,
                  child: Center(
                    child: CircularProgressIndicator(color: Colors.white),
                  ),
                ),

              // AI Suggested Badge
              Positioned(
                top: MediaQuery.of(context).padding.top + 60,
                left: 15,
                child: _AiSuggestedBadge(),
              ),
            ],
          );
        },
      ),
      // ⭐ ⭐ ⭐ ⭐ ⭐
      // 🔹 FIXED: Removed the FloatingActionButton (refresh button)
      // ⭐ ⭐ ⭐ ⭐ ⭐
    );
  }

  Widget _buildReelsFeed(ReelsService service) {
    if (service.isLoading && service.reels.isEmpty) {
      return const _LoadingReelsShimmer();
    }

    if (service.error != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(30.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.error_outline, color: Colors.red.shade300, size: 50),
              const SizedBox(height: 10),
              Text(
                "Failed to load reels",
                style: kTitleStyle.copyWith(color: kPrimaryText, fontSize: 20),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 10),
              Text(
                service.error!,
                style: kSubtitleStyle.copyWith(
                  color: kSecondaryText,
                  fontSize: 14,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      );
    }

    if (service.reels.isEmpty) {
      return Center(
        child: Text(
          "No reels found for this topic.\nTry refreshing!",
          style: kTitleStyle.copyWith(color: kPrimaryText),
          textAlign: TextAlign.center,
        ),
      );
    }

    return PageView.builder(
      controller: _pageController,
      scrollDirection: Axis.vertical,
      itemCount: service.reels.length,
      onPageChanged: (index) {
        setState(() {
          _currentPage = index;
        });
        if (index >= service.reels.length - 3 &&
            !service.isLoading &&
            !service.isFetchingMore) {
          Provider.of<ReelsService>(context, listen: false).fetchMoreReels();
        }
      },
      itemBuilder: (context, index) {
        return _ReelPlayerItem(
          // 🔹 ADDED: Pass a key to help Flutter identify widgets
          key: ValueKey(service.reels[index].videoId),
          video: service.reels[index],
          isActive: index == _currentPage,
        );
      },
    );
  }
}

class _LoadingReelsShimmer extends StatelessWidget {
  const _LoadingReelsShimmer();

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: kPastelPeach.withOpacity(0.3),
      highlightColor: kPastelBlue.withOpacity(0.5),
      child: Container(color: Colors.white),
    );
  }
}

// --- Individual Reel Player Item ---

class _ReelPlayerItem extends StatefulWidget {
  final TechReelVideo video;
  final bool isActive;

  // 🔹 MODIFIED: Added key
  const _ReelPlayerItem({
    required Key key,
    required this.video,
    required this.isActive,
  }) : super(key: key);

  @override
  State<_ReelPlayerItem> createState() => _ReelPlayerItemState();
}

class _ReelPlayerItemState extends State<_ReelPlayerItem>
    with AutomaticKeepAliveClientMixin {
  late YoutubePlayerController _controller;
  bool _isPlayerReady = false;
  bool _isLiked = false;

  // 🔹 ADDED: State for tap-to-pause icon
  bool _isPausedIconVisible = false;
  Timer? _pauseIconTimer;

  bool _showLikeAnimation = false;
  Timer? _likeTimer;

  // ⭐ ⭐ ⭐ ⭐ ⭐
  // 🔹 FIXED: Added state for real comments
  final TextEditingController _commentController = TextEditingController();
  final List<String> _comments = [
    "Great tech tip!",
    "Awesome short!",
    "Very helpful.",
  ]; // Start with some mocks
  // ⭐ ⭐ ⭐ ⭐ ⭐

  @override
  bool get wantKeepAlive => true; // Keep state in PageView

  @override
  void initState() {
    super.initState();
    _controller = YoutubePlayerController(
      initialVideoId: widget.video.videoId,
      flags: const YoutubePlayerFlags(
        autoPlay: false, // We control playback with isActive
        mute: false,
        controlsVisibleAtStart: false,
        disableDragSeek: true,
        loop: true,
        isLive: false,
        forceHD: false,
        hideControls: true,
        hideThumbnail: false,
      ),
    )..addListener(_listener);
  }

  void _listener() {
    if (_isPlayerReady && mounted && !_controller.value.isFullScreen) {
      // (Handle player state changes if needed)
    }
  }

  @override
  void didUpdateWidget(covariant _ReelPlayerItem oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isActive && !oldWidget.isActive) {
      _controller.play();
    } else if (!widget.isActive && oldWidget.isActive) {
      _controller.pause();
    }
  }

  @override
  void dispose() {
    _controller.removeListener(_listener);
    _controller.dispose();
    _likeTimer?.cancel();
    _pauseIconTimer?.cancel();
    _commentController.dispose(); // 🔹 FIXED: Dispose comment controller
    super.dispose();
  }

  void _handleLike() {
    setState(() {
      _isLiked = !_isLiked;
      if (_isLiked) {
        _triggerLikeAnimation();
      }
    });
  }

  // ⭐ ⭐ ⭐ ⭐ ⭐
  // 🔹 FIXED: Added handler for tap-to-pause
  void _handleTapToPause() {
    if (_controller.value.isPlaying) {
      _controller.pause();
    } else {
      _controller.play();
    }

    // Show play/pause icon animation
    setState(() => _isPausedIconVisible = true);
    _pauseIconTimer?.cancel();
    _pauseIconTimer = Timer(const Duration(milliseconds: 500), () {
      setState(() => _isPausedIconVisible = false);
    });
  }
  // ⭐ ⭐ ⭐ ⭐ ⭐

  void _triggerLikeAnimation() {
    setState(() => _showLikeAnimation = true);
    _likeTimer?.cancel();
    _likeTimer = Timer(const Duration(milliseconds: 800), () {
      setState(() => _showLikeAnimation = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return GestureDetector(
      // 🔹 MODIFIED: Added single tap for pause
      onTap: _handleTapToPause,
      onDoubleTap: _handleLike,
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Video Player
          Container(
            color: Colors.black,
            child: YoutubePlayer(
              controller: _controller,
              showVideoProgressIndicator: true,
              progressIndicatorColor: kPastelBlue,

              // ⭐ ⭐ ⭐ ⭐ ⭐
              // 🔹 FIXED: This is the fix for the scrolling issue.
              // // This allows the PageView to capture the vertical swipe gesture.
              // gestureRecognizers: <Factory<OneSequenceGestureRecognizer>>{
              //   Factory<VerticalDragGestureRecognizer>(
              //     () => VerticalDragGestureRecognizer(),
              //   ),
              // }, // 🔹 <--- This is the comma you needed
              // ⭐ ⭐ ⭐ ⭐ ⭐
              onReady: () {
                setState(() => _isPlayerReady = true);
                if (widget.isActive) {
                  _controller.play();
                }
              },
              onEnded: (data) {
                // (Handled by loop flag)
              },
            ),
          ),

          // Loading Thumbnail (visible until player is ready)
          if (!_isPlayerReady)
            CachedNetworkImage(
              imageUrl: widget.video.thumbnailUrl,
              fit: BoxFit.cover,
              placeholder: (context, url) => const _LoadingReelsShimmer(),
              errorWidget:
                  (context, url, error) =>
                      const Center(child: Icon(Icons.error)),
            ),

          // Gradient Overlay
          Container(
            decoration: const BoxDecoration(gradient: kOverlayGradient),
          ),

          // Overlays (Buttons, Text, etc.)
          _ReelOverlays(
            video: widget.video,
            isLiked: _isLiked,
            onLike: _handleLike,
            onComment: () => (),
            // 🔹 Share button functionality is empty, as requested.
            onShare: () {
              // Share functionality is removed.
            },
          ),

          // Center Like Animation
          _AnimatedLikeHeart(isVisible: _showLikeAnimation),

          // 🔹 ADDED: Play/Pause icon animation
          _AnimatedPauseIcon(
            isVisible: _isPausedIconVisible,
            isPlaying: _controller.value.isPlaying,
          ),
        ],
      ),
    );
  }

  // ⭐ ⭐ ⭐ ⭐ ⭐
  // 🔹 FIXED: Comments Bottom Sheet now has state and an input field
  // ⭐ ⭐ ⭐ ⭐ ⭐
  // void _showCommentsModal(BuildContext context) {
  //   showModalBottomSheet(
  //     context: context,
  //     isScrollControlled: true,
  //     backgroundColor: Colors.transparent,
  //     builder: (context) {
  //       // Use StatefulBuilder so the modal can update its own state
  //       return StatefulBuilder(
  //         builder: (BuildContext context, StateSetter modalState) {

  //           // 🔹 Function to handle posting a new comment
  //           void _postComment() {
  //             if (_commentController.text.trim().isEmpty) return;

  //             modalState(() {
  //               // Add to our main state list
  //               _comments.insert(0, _commentController.text.trim());
  //             });
  //             _commentController.clear();
  //             FocusManager.instance.primaryFocus?.unfocus();
  //           }

  //           return DraggableScrollableSheet(
  //             initialChildSize: 0.6,
  //             minChildSize: 0.2,
  //             maxChildSize: 0.9,
  //             builder: (_, controller) => Container(
  //               decoration: const BoxDecoration(
  //                 color: kReelBgColor,
  //                 borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
  //               ),
  //               child: Column(
  //                 children: [
  //                   Padding(
  //                     padding: const EdgeInsets.all(16.0),
  //                     child: Text(
  //                       "Comments (${_comments.length})", // 🔹 Dynamic count
  //                       style: kTitleStyle.copyWith(color: kPrimaryText),
  //                     ),
  //                   ),
  //                   const Divider(height: 1),
  //                   Expanded(
  //                     child: ListView.builder(
  //                       controller: controller,
  //                       itemCount: _comments.length, // 🔹 Use real comment count
  //                       itemBuilder: (context, index) => ListTile(
  //                         leading: CircleAvatar(
  //                           backgroundColor: kPastelColors[index % kPastelColors.length],
  //                           child: Text("U${index + 1}"),
  //                         ),
  //                         title: Text("User ${index + 1}", style: kTitleStyle.copyWith(color: kPrimaryText, fontSize: 14)),
  //                         subtitle: Text(_comments[index], style: kSubtitleStyle.copyWith(color: kSecondaryText)), // 🔹 Use real comment text
  //                       ),
  //                     ),
  //                   ),
  //                   const Divider(height: 1),
  //                   // 🔹 ADDED: Comment Input Field
  //                   _buildCommentInputField(_postComment),
  //                 ],
  //               ),
  //             ),
  //           );
  //         },
  //       );
  //     },
  //   );
  // }

  // 🔹 ADDED: Helper widget for the comment input
  Widget _buildCommentInputField(VoidCallback onPost) {
    return Container(
      padding: EdgeInsets.fromLTRB(
        16,
        8,
        16,
        8 + MediaQuery.of(context).viewInsets.bottom,
      ),
      color: Colors.white,
      child: Row(
        children: [
          const CircleAvatar(backgroundColor: kPastelPeach, child: Text("Me")),
          const SizedBox(width: 12),
          Expanded(
            child: TextField(
              controller: _commentController,
              textCapitalization: TextCapitalization.sentences,
              decoration: InputDecoration(
                hintText: "Add a comment...",
                border: InputBorder.none,
                filled: true,
                fillColor: kReelBgColor,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 10,
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          IconButton(
            icon: const Icon(Icons.send, color: kPrimaryText),
            onPressed: onPost,
          ),
        ],
      ),
    );
  }
}

// --- UI Components ---

class _ReelOverlays extends StatelessWidget {
  final TechReelVideo video;
  final bool isLiked;
  final VoidCallback onLike;
  final VoidCallback onComment;
  final VoidCallback onShare;

  const _ReelOverlays({
    required this.video,
    required this.isLiked,
    required this.onLike,
    required this.onComment,
    required this.onShare,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      // 🔹 MODIFIED: Added padding for the top safe area (for the back button)
      padding: EdgeInsets.fromLTRB(
        20,
        MediaQuery.of(context).padding.top + 50,
        20,
        30,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              // Bottom-Left Info (User, Caption)
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 16,
                          backgroundImage: CachedNetworkImageProvider(
                            video.channelAvatarUrl,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Text(video.channelTitle, style: kTitleStyle),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(
                      video.title,
                      style: kSubtitleStyle,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 5),
                    Text(
                      "#TechLife #Engineer #AI #Coding",
                      style: kSubtitleStyle.copyWith(
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
              // Bottom-Right Buttons (Like, Comment, Share)
              Column(
                children: [
                  _ReelActionButton(
                        icon: isLiked ? Icons.favorite : Icons.favorite_border,
                        label: "Like",
                        onTap: onLike,
                        color: isLiked ? Colors.red : Colors.white,
                      )
                      .animate(target: isLiked ? 1.0 : 0.0)
                      .scale(
                        begin: const Offset(1, 1),
                        end: const Offset(1.2, 1.2),
                        duration: 200.ms,
                        curve: Curves.easeIn,
                      )
                      .then(duration: 200.ms),
                  const SizedBox(height: 20),
                  _ReelActionButton(
                    icon: Icons.comment_rounded,
                    label: "Comment",
                    onTap: onComment,
                  ),
                  const SizedBox(height: 20),
                  _ReelActionButton(
                    icon: Icons.share_rounded,
                    label: "Share",
                    onTap: onShare, // This calls the empty function
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ReelActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final Color color;

  const _ReelActionButton({
    required this.icon,
    required this.label,
    required this.onTap,
    this.color = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Icon(icon, size: 30, color: color),
          const SizedBox(height: 5),
          Text(label, style: kSubtitleStyle.copyWith(fontSize: 12)),
        ],
      ),
    );
  }
}

class _AnimatedLikeHeart extends StatelessWidget {
  final bool isVisible;
  const _AnimatedLikeHeart({required this.isVisible});

  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
          opacity: isVisible ? 1.0 : 0.0,
          duration: const Duration(milliseconds: 200),
          child: Center(
            child: Icon(
              Icons.favorite,
              color: Colors.white.withOpacity(0.8),
              size: 100,
            ),
          ),
        )
        .animate(target: isVisible ? 1.0 : 0.0)
        .scale(
          duration: 400.ms,
          begin: const Offset(0.5, 0.5),
          end: const Offset(1.2, 1.2),
          curve: Curves.elasticOut,
        )
        .then(delay: 200.ms)
        .fadeOut(duration: 200.ms, curve: Curves.easeOut);
  }
}

// ⭐ ⭐ ⭐ ⭐ ⭐
// 🔹 ADDED: New widget for the play/pause icon animation
// ⭐ ⭐ ⭐ ⭐ ⭐
class _AnimatedPauseIcon extends StatelessWidget {
  final bool isVisible;
  final bool isPlaying;
  const _AnimatedPauseIcon({required this.isVisible, required this.isPlaying});

  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
          opacity: isVisible ? 1.0 : 0.0,
          duration: const Duration(milliseconds: 100),
          child: Center(
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.5),
                shape: BoxShape.circle,
              ),
              child: Icon(
                isPlaying ? Icons.play_arrow : Icons.pause,
                color: Colors.white.withOpacity(0.9),
                size: 40,
              ),
            ),
          ),
        )
        .animate(target: isVisible ? 1.0 : 0.0)
        .scale(
          duration: 300.ms,
          begin: const Offset(1.2, 1.2),
          end: const Offset(1.0, 1.0),
          curve: Curves.easeOut,
        )
        .then(delay: 100.ms)
        .fadeOut(duration: 100.ms, curve: Curves.easeOut);
  }
}

class _AiSuggestedBadge extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          decoration: BoxDecoration(
            color: kPastelLavender.withOpacity(0.8),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.white.withOpacity(0.5)),
          ),
          child: Row(
            children: [
              Icon(Icons.auto_awesome, color: kPrimaryText, size: 16),
              const SizedBox(width: 5),
              Text("", style: kChipStyle.copyWith(fontSize: 12)),
            ],
          ),
        )
        .animate(onPlay: (c) => c.repeat(reverse: true))
        .shimmer(delay: 2.seconds, duration: 1500.ms)
        .then(delay: 3.seconds);
  }
}
