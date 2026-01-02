import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/mock_data.dart';
import '../models/user_profile_model.dart';

// --- NAYE COMMENT/REPLY MODELS ---
// (No change in these models, only included for completeness)
class Reply {
  final String id;
  final String authorId;
  final String name;
  final String pic;
  final String text;
  final Timestamp timestamp;

  Reply({
    required this.id,
    required this.authorId,
    required this.name,
    required this.pic,
    required this.text,
    required this.timestamp,
  });

  factory Reply.fromMap(String id, Map<String, dynamic> map) {
    return Reply(
      id: id,
      authorId: map['authorId'] ?? '',
      name: map['name'] ?? 'Unknown User',
      pic: map['pic'] ?? '',
      text: map['text'] ?? '',
      timestamp: map['timestamp'] ?? Timestamp.now(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'authorId': authorId,
      'name': name,
      'pic': pic,
      'text': text,
      'timestamp': timestamp,
    };
  }
}

class Comment {
  final String id;
  final String authorId;
  final String name;
  final String pic;
  final String text;
  final Timestamp timestamp;
  final int likes;
  final bool isLiked;

  Comment({
    required this.id,
    required this.authorId,
    required this.name,
    required this.pic,
    required this.text,
    required this.timestamp,
    this.likes = 0,
    this.isLiked = false,
  });

  factory Comment.fromMap(String id, Map<String, dynamic> map) {
    return Comment(
      id: id,
      authorId: map['authorId'] ?? '',
      name: map['name'] ?? 'Unknown User',
      pic: map['pic'] ?? '',
      text: map['text'] ?? '',
      timestamp: map['timestamp'] ?? Timestamp.now(),
      likes: map['likes'] ?? 0,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'authorId': authorId,
      'name': name,
      'pic': pic,
      'text': text,
      'timestamp': timestamp,
      'likes': likes,
    };
  }
}
// --- END NAYE MODELS ---

class FirebaseService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final FirebaseStorage _storage = FirebaseStorage.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  String? get currentUserId => _auth.currentUser?.uid;

  // --- 1. Feed Posts ---
  Stream<List<FeedPost>> getFeedPostsStream() {
    return _db
        .collection('feed_posts')
        .orderBy('timestamp', descending: true)
        .snapshots()
        .map((snapshot) {
          return snapshot.docs.map((doc) {
            return FeedPost.fromMap(doc.id, doc.data());
          }).toList();
        });
  }

  Stream<List<FeedPost>> getMyPostsStream() {
    if (currentUserId == null) return Stream.value([]);

    return _db
        .collection('feed_posts')
        .where('authorId', isEqualTo: currentUserId)
        .orderBy('timestamp', descending: true)
        .snapshots()
        .map((snapshot) {
          return snapshot.docs.map((doc) {
            return FeedPost.fromMap(doc.id, doc.data());
          }).toList();
        });
  }

  Future<void> createPost(FeedPost post, File? imageFile) async {
    String? imageUrl;
    if (imageFile != null) {
      imageUrl = await uploadImage('post_images', imageFile);
    }
    Map<String, dynamic> postData = post.toMap();
    postData['imageUrl'] = imageUrl;
    await _db.collection('feed_posts').add(postData);
  }

  Future<void> updatePost(FeedPost post, File? newImageFile) async {
    String? imageUrl = post.imageUrl;
    if (newImageFile != null) {
      imageUrl = await uploadImage('post_images', newImageFile);
    }
    Map<String, dynamic> postData = post.toMap();
    postData['imageUrl'] = imageUrl;
    await _db.collection('feed_posts').doc(post.id).update(postData);
  }

  Future<void> deletePost(String postId) async {
    await _db.collection('feed_posts').doc(postId).delete();
  }

  // --- 2. Team Posts ---
  Stream<List<TeamPost>> getTeamPostsStream() {
    return _db
        .collection('team_posts')
        .orderBy('timestamp', descending: true)
        .snapshots()
        .map((snapshot) {
          return snapshot.docs.map((doc) {
            return TeamPost.fromMap(doc.id, doc.data());
          }).toList();
        });
  }

  Future<void> createTeam(TeamPost team, File? imageFile) async {
    String? imageUrl;
    if (imageFile != null) {
      imageUrl = await uploadImage('team_images', imageFile);
    }
    Map<String, dynamic> teamData = team.toMap();
    teamData['imageUrl'] = imageUrl;
    await _db.collection('team_posts').add(teamData);
  }

  Future<void> deleteTeam(String teamId) async {
    await _db.collection('team_posts').doc(teamId).delete();
  }

  // --- 3. Storage (Image Upload) ---
  Future<String> uploadImage(String path, File imageFile) async {
    String fileName = DateTime.now().millisecondsSinceEpoch.toString();
    Reference ref = _storage.ref().child(path).child(fileName);
    UploadTask uploadTask = ref.putFile(imageFile);
    TaskSnapshot snapshot = await uploadTask;
    String downloadUrl = await snapshot.ref.getDownloadURL();
    return downloadUrl;
  }

  // --- 4. User Profile ---
  Future<UserProfile> getUserProfile(String userId) async {
    try {
      final doc = await _db.collection('users').doc(userId).get();
      if (doc.exists) {
        return UserProfile.fromMap(doc.id, doc.data() as Map<String, dynamic>);
      } else {
        String email = _auth.currentUser?.email ?? '';
        return UserProfile.empty(userId, email: email);
      }
    } catch (e) {
      print('Error fetching user profile: $e');
      return UserProfile.empty(userId, email: _auth.currentUser?.email ?? '');
    }
  }

  Future<void> updateUserProfile(UserProfile profile) async {
    await _db.collection('users').doc(profile.uid).set(profile.toMap());
  }

  Future<void> updateUserPostsInFeed(UserProfile updatedProfile) async {
    final String userId = updatedProfile.uid;
    WriteBatch batch = _db.batch();

    final updateData = {
      'authorName': updatedProfile.fullName,
      'authorCollege': '${updatedProfile.collegeName}, ${updatedProfile.year}',
      'authorProfilePic': updatedProfile.profilePicUrl ?? '',
    };

    // Update Feed Posts
    final feedSnapshot =
        await _db
            .collection('feed_posts')
            .where('authorId', isEqualTo: userId)
            .get();
    for (var doc in feedSnapshot.docs) {
      batch.update(doc.reference, updateData);
    }

    // Update Team Posts
    final teamSnapshot =
        await _db
            .collection('team_posts')
            .where('authorId', isEqualTo: userId)
            .get();
    for (var doc in teamSnapshot.docs) {
      batch.update(doc.reference, updateData);
    }

    await batch.commit();
  }

  // --- 5. Comments & Likes (DYNAMIC LOGIC) ---

  // A. Get Comments Stream
  Stream<List<Comment>> getCommentsStream(String postId) {
    return _db
        .collection('feed_posts')
        .doc(postId)
        .collection('comments')
        .orderBy('timestamp', descending: false)
        .snapshots()
        .map((snapshot) {
          return snapshot.docs.map((doc) {
            return Comment.fromMap(doc.id, doc.data());
          }).toList();
        });
  }

  // B. Add Comment
  Future<void> addComment(String postId, Comment comment) async {
    final commentRef =
        _db.collection('feed_posts').doc(postId).collection('comments').doc();

    await commentRef.set(comment.toMap());

    // Post's main document par comment count update karein
    await _db.collection('feed_posts').doc(postId).update({
      'comments': FieldValue.increment(1),
    });
  }

  // --- NAYA FUNCTION: Edit Comment ---
  Future<void> updateComment(String postId, Comment comment) async {
    await _db
        .collection('feed_posts')
        .doc(postId)
        .collection('comments')
        .doc(comment.id)
        .update({'text': comment.text});
  }

  // --- NAYA FUNCTION: Delete Comment ---
  Future<void> deleteComment(String postId, String commentId) async {
    // Comment ko delete karein
    await _db
        .collection('feed_posts')
        .doc(postId)
        .collection('comments')
        .doc(commentId)
        .delete();

    // Post's main document par comment count update karein
    await _db.collection('feed_posts').doc(postId).update({
      'comments': FieldValue.increment(-1),
    });

    // Note: Ismein replies delete karne ka logic bhi jodna padega
  }

  // C. Add Reply
  Future<void> addReply(String postId, String commentId, Reply reply) async {
    final replyRef =
        _db
            .collection('feed_posts')
            .doc(postId)
            .collection('comments')
            .doc(commentId)
            .collection('replies')
            .doc();

    await replyRef.set(reply.toMap());
  }

  // D. Get Replies Stream
  Stream<List<Reply>> getRepliesStream(String postId, String commentId) {
    return _db
        .collection('feed_posts')
        .doc(postId)
        .collection('comments')
        .doc(commentId)
        .collection('replies')
        .orderBy('timestamp', descending: false)
        .snapshots()
        .map((snapshot) {
          return snapshot.docs.map((doc) {
            return Reply.fromMap(doc.id, doc.data());
          }).toList();
        });
  }

  // E. Toggle Post Like
  Future<void> togglePostLike(String postId, bool currentlyLiked) async {
    if (currentUserId == null) return;

    final likeRef = _db
        .collection('feed_posts')
        .doc(postId)
        .collection('likes')
        .doc(currentUserId);

    final postRef = _db.collection('feed_posts').doc(postId);

    if (currentlyLiked) {
      await likeRef.delete();
      await postRef.update({'likes': FieldValue.increment(-1)});
    } else {
      await likeRef.set({'timestamp': FieldValue.serverTimestamp()});
      await postRef.update({'likes': FieldValue.increment(1)});
    }
  }

  // F. Check if Post is Liked by Current User (Used by PostCard)
  Stream<bool> isPostLiked(String postId) {
    if (currentUserId == null) return Stream.value(false);

    return _db
        .collection('feed_posts')
        .doc(postId)
        .collection('likes')
        .doc(currentUserId)
        .snapshots()
        .map((snapshot) => snapshot.exists);
  }

  // --- 6. Alerts/Notifications (DYNAMIC STRUCTURE) ---

  Future<void> sendPostAlert(FeedPost post) async {
    final alertData = {
      'type': 'New Post',
      'postId': post.id,
      'message': '${post.authorName} posted a new opportunity: ${post.title}',
      'timestamp': FieldValue.serverTimestamp(),
      'isRead': false,
    };

    if (currentUserId != null) {
      await _db
          .collection('users')
          .doc(currentUserId)
          .collection('alerts')
          .add(alertData);
    }
  }

  Stream<List<Map<String, dynamic>>> getAlertsStream(String userId) {
    return _db
        .collection('users')
        .doc(userId)
        .collection('alerts')
        .orderBy('timestamp', descending: true)
        .snapshots()
        .map((snapshot) {
          return snapshot.docs.map((doc) {
            final data = doc.data();
            data['id'] = doc.id;
            return data;
          }).toList();
        });
  }
}
