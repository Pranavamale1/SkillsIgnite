import 'package:educourse/AdminLogin/model/admin/hackathon.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
// import '../models/hackathon.dart';

class AdminHackathonsController extends ChangeNotifier {
  final CollectionReference _hackathonsCollection = FirebaseFirestore.instance
      .collection('hackathons');

  List<Hackathon> _hackathons = [];

  List<Hackathon> get hackathons => _hackathons;

  AdminHackathonsController() {
    _listenToHackathons();
  }

  void _listenToHackathons() {
    _hackathonsCollection.snapshots().listen((snapshot) {
      _hackathons =
          snapshot.docs.map((doc) {
            final data = doc.data() as Map<String, dynamic>;
            return Hackathon.fromJson(data);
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
      await _hackathonsCollection.doc(hackathon.id).set(hackathon.toJson());
    } catch (e) {
      debugPrint('Failed to add hackathon: $e');
      rethrow;
    }
  }

  Future<void> updateHackathon(Hackathon hackathon) async {
    try {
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

  Future<void> enrollStudent(
    String hackathonId,
    String studentId, {
    Map<String, dynamic>? enrollmentInfo,
  }) async {
    try {
      final docRef = _hackathonsCollection.doc(hackathonId);
      await docRef.update({
        'participants': FieldValue.increment(1),
        'participantIds': FieldValue.arrayUnion([studentId]),
      });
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
