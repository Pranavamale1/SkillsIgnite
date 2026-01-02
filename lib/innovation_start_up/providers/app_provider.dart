import 'dart:async'; // Async ke liye import kiya
import 'package:flutter/foundation.dart';
// --- YEH LINE UPDATE HUI HAI ---
import 'package:cloud_firestore/cloud_firestore.dart'
    hide Transaction; // NAYA IMPORT
// --- END UPDATE ---
import '../models/user_model.dart';
import '../models/pitch_model.dart';
import '../models/transaction_model.dart';
import '../models/notification_model.dart';
import '../utils/helpers.dart';
// import '../data/mock_data.dart'; // MOCK DATA KO REMOVE KAR DIYA HAI

class AppProvider with ChangeNotifier {
  // --- NAYE FIREBASE VARIABLES ---
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  User? _currentUser;
  List<StreamSubscription> _subscriptions =
      []; // Live listeners ko manage karne ke liye

  // --- State Variables (Inmein koi change nahi) ---
  List<Pitch> _pitches = [];
  List<Transaction> _transactions = [];
  List<NotificationModel> _notifications = [];

  // --- Getters (Inmein koi change nahi) ---
  User? get currentUser => _currentUser;
  List<Pitch> get pitches => _pitches;
  List<Transaction> get transactions => _transactions;
  List<NotificationModel> get notifications => _notifications;

  List<Pitch> get userPitches {
    if (_currentUser == null) return [];
    if (_currentUser!.role == UserRole.student) {
      return _pitches.where((p) => p.studentId == _currentUser!.id).toList();
    }
    return _pitches; // Admin/Company ko saare pitches milenge
  }

  List<Transaction> get userTransactions {
    if (_currentUser == null) return [];
    if (_currentUser!.role == UserRole.student) {
      return _transactions
          .where((t) => t.studentId == _currentUser!.id)
          .toList();
    } else if (_currentUser!.role == UserRole.company) {
      return _transactions
          .where((t) => t.companyId == _currentUser!.id)
          .toList();
    }
    return _transactions; // Admin ko saare transactions milenge
  }

  int get unreadNotificationsCount {
    return _notifications.where((n) => !n.isRead).length;
  }

  // --- YE FUNCTION AAPKE MODULE KA ENTRY POINT HAI ---
  // Jab aap "Innovation" button pe click karenge, tab yeh call hoga
  void login(User user) {
    _currentUser = user;
    _cancelSubscriptions(); // Purane listeners (agar hain) ko band karo
    _setupFirebaseListeners(); // Naye user ke liye live data chalu karo
    notifyListeners();
  }

  // --- LOGOUT KARNE PAR SAARI STREAMS BAND KARNA ---
  void logout() {
    _currentUser = null;
    _pitches = [];
    _transactions = [];
    _notifications = [];
    _cancelSubscriptions(); // Saare listeners band karo
    notifyListeners();
  }

  void _cancelSubscriptions() {
    for (final sub in _subscriptions) {
      sub.cancel();
    }
    _subscriptions.clear();
  }

  // --- MOCK DATA KI JAGAH, REAL-TIME FIREBASE LISTENERS ---
  void _setupFirebaseListeners() {
    if (_currentUser == null) return;

    // 1. Pitches Listener (Role ke hisaab se)
    Query pitchesQuery;
    if (_currentUser!.role == UserRole.student) {
      pitchesQuery = _db
          .collection('pitches')
          .where('studentId', isEqualTo: _currentUser!.id)
          .orderBy('createdAt', descending: true);
    } else {
      // Company aur Admin ko saare pitches dikhao
      pitchesQuery = _db
          .collection('pitches')
          .orderBy('createdAt', descending: true);
    }

    final pitchesSub = pitchesQuery.snapshots().listen((snapshot) {
      _pitches =
          snapshot.docs
              .map((doc) => Pitch.fromJson(doc.data() as Map<String, dynamic>))
              .toList();
      notifyListeners();
    }, onError: (e) => debugPrint('Error fetching pitches: $e'));
    _subscriptions.add(pitchesSub);

    // 2. Transactions Listener (Role ke hisaab se)
    Query transactionsQuery;
    if (_currentUser!.role == UserRole.student) {
      transactionsQuery = _db
          .collection('transactions')
          .where('studentId', isEqualTo: _currentUser!.id)
          .orderBy('timestamp', descending: true);
    } else if (_currentUser!.role == UserRole.company) {
      transactionsQuery = _db
          .collection('transactions')
          .where('companyId', isEqualTo: _currentUser!.id)
          .orderBy('timestamp', descending: true);
    } else {
      transactionsQuery = _db
          .collection('transactions')
          .orderBy('timestamp', descending: true);
    }

    final transactionsSub = transactionsQuery.snapshots().listen((snapshot) {
      _transactions =
          snapshot.docs
              .map(
                (doc) =>
                    Transaction.fromJson(doc.data() as Map<String, dynamic>),
              )
              .toList();
      notifyListeners();
    }, onError: (e) => debugPrint('Error fetching transactions: $e'));
    _subscriptions.add(transactionsSub);

    // 3. Notifications Listener
    final notificationsSub = _db
        .collection('notifications')
        .where('userId', isEqualTo: _currentUser!.id)
        .orderBy('timestamp', descending: true)
        .snapshots()
        .listen((snapshot) {
          _notifications =
              snapshot.docs
                  .map(
                    (doc) => NotificationModel.fromJson(
                      doc.data() as Map<String, dynamic>,
                    ),
                  )
                  .toList();
          notifyListeners();
        }, onError: (e) => debugPrint('Error fetching notifications: $e'));
    _subscriptions.add(notificationsSub);
  }

  // --- PITCH OPERATIONS (Ab Firebase se connected hain) ---

  Future<void> addPitch(Pitch pitch) async {
    try {
      // Hum pitch.id ko document ki ID banayenge
      await _db.collection('pitches').doc(pitch.id).set(pitch.toJson());
    } catch (e) {
      debugPrint('Error adding pitch: $e');
      rethrow;
    }
  }

  Future<void> updatePitch(Pitch updatedPitch) async {
    try {
      await _db
          .collection('pitches')
          .doc(updatedPitch.id)
          .update(updatedPitch.toJson());
    } catch (e) {
      debugPrint('Error updating pitch: $e');
      rethrow;
    }
  }

  Future<void> deletePitch(String pitchId) async {
    try {
      await _db.collection('pitches').doc(pitchId).delete();
    } catch (e) {
      debugPrint('Error deleting pitch: $e');
      rethrow;
    }
  }

  Future<void> shortlistPitch(String pitchId, String companyId) async {
    try {
      await _db.collection('pitches').doc(pitchId).update({
        'status': PitchStatus.shortlisted.toString().split('.').last,
        'shortlistedBy': FieldValue.arrayUnion([companyId]),
      });
    } catch (e) {
      debugPrint('Error shortlisting pitch: $e');
      rethrow;
    }
  }

  // --- TYPO 'pro' KO COMMENT MEIN BADAL DIYA GAYA ---
  // --- SABSE IMPORTANT: FUNDING LOGIC (ATOMIC WRITE) ---
  Future<void> fundPitch({
    required String pitchId,
    required String companyId,
    required String companyName,
    required double amount,
    required PaymentMethod paymentMethod,
    String? notes,
  }) async {
    final pitchRef = _db.collection('pitches').doc(pitchId);

    try {
      final pitchDoc = await pitchRef.get();
      if (!pitchDoc.exists) throw Exception('Pitch not found');
      final pitch = Pitch.fromJson(pitchDoc.data() as Map<String, dynamic>);

      final transactionId = _db.collection('transactions').doc().id;
      final transaction = Transaction(
        id: transactionId,
        pitchId: pitchId,
        pitchTitle: pitch.title,
        studentId: pitch.studentId,
        studentName: pitch.studentName,
        companyId: companyId,
        companyName: companyName,
        amount: amount,
        status: TransactionStatus.completed,
        timestamp:
            DateTime.now(), // Yeh 'toJson' mein server time se replace hoga
        paymentMethod: paymentMethod,
        notes: notes,
      );

      final notificationId = _db.collection('notifications').doc().id;
      final notification = NotificationModel(
        id: notificationId,
        userId: pitch.studentId, // Student ko notification
        type: NotificationType.funding,
        title: 'Funding Received!',
        message:
            '$companyName has funded your pitch "${pitch.title}" with ${Helpers.formatCurrency(amount)}',
        timestamp:
            DateTime.now(), // Yeh 'toJson' mein server time se replace hoga
        relatedId: pitchId,
      );

      // Atomic Write: Saare operations ek saath honge
      WriteBatch batch = _db.batch();

      // 1. Pitch ko 'Funded' update karo
      batch.update(pitchRef, {
        'status': PitchStatus.funded.toString().split('.').last,
        'fundedBy': companyId,
        'fundedByCompany': companyName,
        'fundedAmount': amount,
      });

      // 2. Naya transaction record banao
      batch.set(
        _db.collection('transactions').doc(transactionId),
        transaction.toJson(),
      );

      // 3. Student ko notification bhejo
      batch.set(
        _db.collection('notifications').doc(notificationId),
        notification.toJson(),
      );

      // 4. Student ka wallet balance update karo
      final studentRef = _db.collection('users').doc(pitch.studentId);
      batch.update(studentRef, {'walletBalance': FieldValue.increment(amount)});

      // Sabhi changes ek saath commit karo
      await batch.commit();
    } catch (e) {
      debugPrint('Error funding pitch: $e');
      rethrow;
    }
  }
}
