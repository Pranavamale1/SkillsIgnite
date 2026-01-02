// import 'package:flutter/material.dart';
// import '../models/freelance_opportunity.dart';

// class FreelancingController extends ChangeNotifier {
//   final List<FreelanceOpportunity> _opportunities = [];

//   List<FreelanceOpportunity> get opportunities => _opportunities;

//   FreelanceOpportunity? getOpportunityById(String id) {
//     try {
//       return _opportunities.firstWhere((o) => o.id == id);
//     } catch (e) {
//       return null;
//     }
//   }

//   void addOpportunity(FreelanceOpportunity opportunity) {
//     _opportunities.add(opportunity);
//     notifyListeners();
//   }

//   void updateOpportunity(FreelanceOpportunity opportunity) {
//     final index = _opportunities.indexWhere((o) => o.id == opportunity.id);
//     if (index != -1) {
//       _opportunities[index] = opportunity;
//       notifyListeners();
//     }
//   }

//   void deleteOpportunity(String id) {
//     _opportunities.removeWhere((o) => o.id == id);
//     notifyListeners();
//   }
// }

import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/freelance_opportunity.dart';

class FreelancingController extends ChangeNotifier {
  final CollectionReference _freelanceCollection =
      FirebaseFirestore.instance.collection('freelance_opportunities');

  List<FreelanceOpportunity> _opportunities = [];

  List<FreelanceOpportunity> get opportunities => _opportunities;

  FreelancingController() {
    _listenToOpportunities();
  }

  void _listenToOpportunities() {
    _freelanceCollection.snapshots().listen((snapshot) {
      _opportunities = snapshot.docs.map((doc) {
        final data = doc.data() as Map<String, dynamic>;
        return FreelanceOpportunity.fromJson(data);
      }).toList();
      notifyListeners();
    });
  }

  FreelanceOpportunity? getOpportunityById(String id) {
    try {
      return _opportunities.firstWhere((o) => o.id == id);
    } catch (e) {
      return null;
    }
  }

  Future<void> addOpportunity(FreelanceOpportunity opportunity) async {
    try {
      await _freelanceCollection.doc(opportunity.id).set(opportunity.toJson());
    } catch (e) {
      debugPrint('Failed to add opportunity: $e');
      rethrow;
    }
  }

  Future<void> updateOpportunity(FreelanceOpportunity opportunity) async {
    try {
      await _freelanceCollection.doc(opportunity.id).update(opportunity.toJson());
    } catch (e) {
      debugPrint('Failed to update opportunity: $e');
      rethrow;
    }
  }

  Future<void> deleteOpportunity(String id) async {
    try {
      await _freelanceCollection.doc(id).delete();
    } catch (e) {
      debugPrint('Failed to delete opportunity: $e');
      rethrow;
    }
  }
}
