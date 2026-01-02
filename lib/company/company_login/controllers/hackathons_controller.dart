import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import '../models/hackathon.dart';

class HackathonsController extends ChangeNotifier {
  // Collection reference setup
  final CollectionReference _hackathonsCollection = FirebaseFirestore.instance
      .collection('hackathons');

  List<Hackathon> _hackathons = [];

  List<Hackathon> get hackathons => _hackathons;

  HackathonsController() {
    _listenToHackathons();
  }

  void _listenToHackathons() {
    _hackathonsCollection.snapshots().listen((snapshot) {
      _hackathons =
          snapshot.docs.map((doc) {
            // 💡 FIX: Use the correct factory constructor and pass the DocumentSnapshot
            return Hackathon.fromFirestore(doc);
          }).toList();
      notifyListeners();
    });
  }

  Hackathon? getHackathonById(String id) {
    try {
      return _hackathons.firstWhere((h) => h.id == id);
    } catch (e) {
      return null;
    }
  }

  Future<void> addHackathon(Hackathon hackathon) async {
    try {
      // Uses toJson() from the Hackathon model
      await _hackathonsCollection.doc(hackathon.id).set(hackathon.toJson());
    } catch (e) {
      debugPrint('Failed to add hackathon: $e');
      rethrow;
    }
  }

  Future<void> updateHackathon(Hackathon hackathon) async {
    try {
      // Uses toJson() from the Hackathon model
      await _hackathonsCollection.doc(hackathon.id).update(hackathon.toJson());
    } catch (e) {
      debugPrint('Failed to update hackathon: $e');
      rethrow;
    }
  }

  Future<void> deleteHackathon(String id) async {
    try {
      await _hackathonsCollection.doc(id).delete();
    } catch (e) {
      debugPrint('Failed to delete hackathon: $e');
      rethrow;
    }
  }

  // Enhanced enrollStudent to save enrollment details in a subcollection
  Future<void> enrollStudent(
    String hackathonId,
    String studentId, {
    Map<String, dynamic>? enrollmentInfo,
  }) async {
    try {
      final docRef = _hackathonsCollection.doc(hackathonId);
      // Increment participant count and add studentId
      await docRef.update({
        'participants': FieldValue.increment(1),
        'participantIds': FieldValue.arrayUnion([studentId]),
      });
      // Save additional student info in subcollection
      if (enrollmentInfo != null) {
        await docRef
            .collection('participants')
            .doc(studentId)
            .set(enrollmentInfo);
      }
    } catch (e) {
      debugPrint('Failed to enroll student: $e');
      rethrow;
    }
  }

  List<String> getParticipantIdsByHackathon(String hackathonId) {
    final hackathon = getHackathonById(hackathonId);
    return hackathon?.participantIds ?? [];
  }
}