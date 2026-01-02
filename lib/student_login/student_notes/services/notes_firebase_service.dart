// lib/notes_firebase_service.dart

import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // 'notes' collection se data stream karne ke liye
  Stream<QuerySnapshot> getNotesStream() {
    // Yahan aap 'selectedYear' ya 'selectedBranch' ke hisaab se filter bhi kar sakte hain
    // For example:
    // return _db.collection('notes').where('branchId', isEqualTo: currentBranchId).snapshots();

    // Abhi ke liye, hum saare notes la rahe hain
    return _db.collection('notes').snapshots();
  }

  // TODO: Aap yahan Subjects aur PYQs fetch karne ke functions bhi add kar sakte hain

  /*
  Example: Subjects ke liye
  Stream<QuerySnapshot> getSubjectsStream() {
    return _db.collection('subjects').snapshots();
  }

  Example: PYQs ke liye
  Stream<QuerySnapshot> getPYQsStream() {
    return _db.collection('pyqs').snapshots();
  }
  */
}
