import 'package:cloud_firestore/cloud_firestore.dart';

// Current user ke liye constants (Inhe hum baad mein Firebase Auth se replace karenge)
const String kCurrentUserName = "My Profile";
const String kCurrentUserCollege = "My College, 1st Year";
const String kCurrentUserProfilePic = "https://picsum.photos/seed/ME/100/100";

class FeedPost {
  final String id;
  final String authorId; // Naya: User ko track karne ke liye
  final String authorName;
  final String authorCollege;
  final String authorProfilePic;
  final Timestamp timestamp; // String se Timestamp
  final String title;
  final String description;
  final String? imageUrl;
  final String? linkUrl;
  final int likes;
  final int comments;

  // Local file ab model ka hissa nahi hai
  // final File? localImageFile;
  // final String? assetImagePath;

  FeedPost({
    required this.id,
    required this.authorId,
    required this.authorName,
    required this.authorCollege,
    required this.authorProfilePic,
    required this.timestamp,
    required this.title,
    required this.description,
    this.imageUrl,
    this.linkUrl,
    required this.likes,
    required this.comments,
  });

  // Firestore mein data bhejne ke liye (Dart object -> Map)
  Map<String, dynamic> toMap() {
    return {
      'authorId': authorId,
      'authorName': authorName,
      'authorCollege': authorCollege,
      'authorProfilePic': authorProfilePic,
      'timestamp': timestamp,
      'title': title,
      'description': description,
      'imageUrl': imageUrl,
      'linkUrl': linkUrl,
      'likes': likes,
      'comments': comments,
    };
  }

  // Firestore se data lene ke liye (Map -> Dart object)
  factory FeedPost.fromMap(String id, Map<String, dynamic> map) {
    return FeedPost(
      id: id, // Document ID ko yahaan save karein
      authorId: map['authorId'] ?? '',
      authorName: map['authorName'] ?? 'Unknown Author',
      authorCollege: map['authorCollege'] ?? 'Unknown College',
      authorProfilePic: map['authorProfilePic'] ?? '',
      timestamp: map['timestamp'] ?? Timestamp.now(),
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      imageUrl: map['imageUrl'],
      linkUrl: map['linkUrl'],
      likes: map['likes'] ?? 0,
      comments: map['comments'] ?? 0,
    );
  }
}

class TeamPost {
  final String id;
  final String authorId; // Naya
  final String authorName;
  final String authorCollege;
  final String authorProfilePic;
  final Timestamp timestamp; // String se Timestamp
  final String eventName;
  final String idea;
  final List<String> skills;
  final int currentMembers;
  final int totalMembers;
  final String? imageUrl;

  // localImageFile aur assetImagePath hata diye

  TeamPost({
    required this.id,
    required this.authorId,
    required this.authorName,
    required this.authorCollege,
    required this.authorProfilePic,
    required this.timestamp,
    required this.eventName,
    required this.idea,
    required this.skills,
    required this.currentMembers,
    required this.totalMembers,
    this.imageUrl,
  });

  // Firestore mein data bhejne ke liye
  Map<String, dynamic> toMap() {
    return {
      'authorId': authorId,
      'authorName': authorName,
      'authorCollege': authorCollege,
      'authorProfilePic': authorProfilePic,
      'timestamp': timestamp,
      'eventName': eventName,
      'idea': idea,
      'skills': skills,
      'currentMembers': currentMembers,
      'totalMembers': totalMembers,
      'imageUrl': imageUrl,
    };
  }

  // Firestore se data lene ke liye
  factory TeamPost.fromMap(String id, Map<String, dynamic> map) {
    return TeamPost(
      id: id,
      authorId: map['authorId'] ?? '',
      authorName: map['authorName'] ?? 'Unknown Author',
      authorCollege: map['authorCollege'] ?? 'Unknown College',
      authorProfilePic: map['authorProfilePic'] ?? '',
      timestamp: map['timestamp'] ?? Timestamp.now(),
      eventName: map['eventName'] ?? '',
      idea: map['idea'] ?? '',
      skills: List<String>.from(map['skills'] ?? []),
      currentMembers: map['currentMembers'] ?? 0,
      totalMembers: map['totalMembers'] ?? 0,
      imageUrl: map['imageUrl'],
    );
  }
}

// --- MOCK DATA GENERATOR (Isko hum delete kar denge) ---
// Ab humein MockData class ki zaroorat nahi hai.
