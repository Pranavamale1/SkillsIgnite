// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:educourse/model/admin/admin_profile_model.dart';
// import 'package:firebase_auth/firebase_auth.dart';

// class AdminProfileController {
//   final FirebaseFirestore _firestore = FirebaseFirestore.instance;
//   final FirebaseAuth _auth = FirebaseAuth.instance;

//   // Fetch Admin profile from Firestore
//   Future<AdminProfileModel?> fetchProfile() async {
//     final uid = _auth.currentUser?.uid;
//     if (uid == null) return null;

//     final doc = await _firestore.collection('users').doc(uid).get();
//     if (!doc.exists) return null;

//     return AdminProfileModel.fromMap(doc.data()!);
//   }

//   // Save or update profile to Firestore
//   Future<void> saveProfile(AdminProfileModel profile) async {
//     final uid = _auth.currentUser?.uid;
//     if (uid == null) throw Exception('User not logged in');

//     await _firestore
//         .collection('users')
//         .doc(uid)
//         .set(profile.toMap(), SetOptions(merge: true));
//   }
// }

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:educourse/AdminLogin/model/admin/admin_profile_model.dart';

class AdminProfileController {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Fetch profile by email document ID
  Future<AdminProfileModel?> fetchProfileByEmail(String email) async {
    if (email.isEmpty) return null;
    final doc = await _firestore.collection('users').doc(email).get();
    if (!doc.exists) return null;
    return AdminProfileModel.fromMap(doc.data()!);
  }

  // Save or update profile document with email as ID
  Future<void> saveProfile(AdminProfileModel profile) async {
    final email = profile.email;
    if (email.isEmpty) throw Exception("Email is empty");

    await _firestore
        .collection('users')
        .doc(email)
        .set(profile.toMap(), SetOptions(merge: true));
  }
}
