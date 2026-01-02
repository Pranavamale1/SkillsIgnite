import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart'; // StatItem mein Color aur IconData ke liye

// Yeh helper classes aapke naye code se li gayi hain
class StatItem {
  final String label;
  final String value;
  final IconData icon;
  final Color color;
  StatItem(this.label, this.value, this.icon, this.color);
}

class Achievement {
  final String title;
  final String description;
  final String emoji;
  Achievement(this.title, this.description, this.emoji);

  // Firestore se data lene/dene ke liye
  factory Achievement.fromMap(Map<String, dynamic> map) {
    return Achievement(
      map['title'] ?? '',
      map['description'] ?? '',
      map['emoji'] ?? '❓',
    );
  }
  Map<String, dynamic> toMap() {
    return {'title': title, 'description': description, 'emoji': emoji};
  }
}

class Activity {
  final String activity;
  final Timestamp date; // String se Timestamp
  final String type;
  Activity(this.activity, this.date, this.type);

  // Firestore se data lene/dene ke liye
  factory Activity.fromMap(Map<String, dynamic> map) {
    return Activity(
      map['activity'] ?? '',
      map['date'] ?? Timestamp.now(),
      map['type'] ?? '',
    );
  }
  Map<String, dynamic> toMap() {
    return {'activity': activity, 'date': date, 'type': type};
  }
}

class Skill {
  final String name;
  final int level; // 0-100
  Skill(this.name, this.level);

  // Firestore se data lene/dene ke liye
  factory Skill.fromMap(Map<String, dynamic> map) {
    return Skill(map['name'] ?? '', map['level'] ?? 0);
  }
  Map<String, dynamic> toMap() {
    return {'name': name, 'level': level};
  }
}

// --- Main User Profile Model ---
// Yeh model 'users' collection ke har document ko represent karega
class UserProfile {
  final String uid;
  final String email;
  final String fullName;
  final String branch;
  final String year;
  final String collegeName;
  final String? profilePicUrl;

  // Naye UI ke data fields
  final Map<String, String> stats; // e.g., {'studyHours': '124', ...}
  final List<Skill> skills;
  final List<Achievement> achievements;
  final List<Activity> recentActivity;

  UserProfile({
    required this.uid,
    required this.email,
    required this.fullName,
    required this.branch,
    required this.year,
    required this.collegeName,
    this.profilePicUrl,
    required this.stats,
    required this.skills,
    required this.achievements,
    required this.recentActivity,
  });

  // Helper function profile pic ki jagah initials dikhane ke liye
  String getInitials() {
    if (fullName.isEmpty) return '??';
    List<String> names = fullName.split(' ');
    if (names.length > 1 && names[1].isNotEmpty) {
      return names[0][0].toUpperCase() + names[1][0].toUpperCase();
    } else if (names.isNotEmpty && names[0].length > 1) {
      return names[0].substring(0, 2).toUpperCase();
    } else {
      return '??';
    }
  }

  // Firestore se data read karne ke liye (Map -> Object)
  factory UserProfile.fromMap(String uid, Map<String, dynamic> map) {
    return UserProfile(
      uid: uid,
      email: map['email'] ?? '',
      fullName: map['fullName'] ?? 'No Name',
      branch: map['branch'] ?? 'No Branch',
      year: map['year'] ?? '1st Year',
      collegeName: map['collegeName'] ?? 'No College',
      profilePicUrl: map['profilePicUrl'],

      // Nested data convert karein
      stats: Map<String, String>.from(map['stats'] ?? {}),
      skills:
          (map['skills'] as List<dynamic>? ?? [])
              .map((skill) => Skill.fromMap(skill as Map<String, dynamic>))
              .toList(),
      achievements:
          (map['achievements'] as List<dynamic>? ?? [])
              .map((ach) => Achievement.fromMap(ach as Map<String, dynamic>))
              .toList(),
      recentActivity:
          (map['recentActivity'] as List<dynamic>? ?? [])
              .map((act) => Activity.fromMap(act as Map<String, dynamic>))
              .toList(),
    );
  }

  // Firestore mein data write karne ke liye (Object -> Map)
  Map<String, dynamic> toMap() {
    return {
      'email': email,
      'fullName': fullName,
      'branch': branch,
      'year': year,
      'collegeName': collegeName,
      'profilePicUrl': profilePicUrl,
      'stats': stats,
      'skills': skills.map((s) => s.toMap()).toList(),
      'achievements': achievements.map((a) => a.toMap()).toList(),
      'recentActivity': recentActivity.map((r) => r.toMap()).toList(),
    };
  }

  // Jab user ka profile exist na karta ho
  factory UserProfile.empty(String uid, {String email = ''}) {
    return UserProfile(
      uid: uid,
      email: email,
      fullName: 'New User',
      branch: 'Branch',
      year: '1st Year',
      collegeName: 'My College',
      stats: {},
      skills: [],
      achievements: [],
      recentActivity: [],
    );
  }
}
