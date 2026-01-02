import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:google_fonts/google_fonts.dart';

class ChallengesFullPage extends StatelessWidget {
  const ChallengesFullPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('All Challenges', style: GoogleFonts.poppins()),
        backgroundColor: const Color(0xFF6C5CE7),
        centerTitle: true,
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance.collection('challenges').snapshots(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(child: Text('Error loading challenges'));
          }
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          final challenges = snapshot.data?.docs ?? [];
          if (challenges.isEmpty) {
            return Center(
              child: Text(
                'No challenges available',
                style: GoogleFonts.poppins(fontSize: 16, color: Colors.grey),
              ),
            );
          }
          return ListView.builder(
            itemCount: challenges.length,
            itemBuilder: (context, index) {
              final challenge = challenges[index];
              return ListTile(
                title: Text(
                  challenge['title'] ?? 'Unknown Challenge',
                  style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
                ),
                subtitle: Text(
                  challenge['description'] ?? '',
                  style: GoogleFonts.poppins(),
                ),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder:
                          (context) => ChallengeDetailPage(
                            challengeId: challenge.id,
                            title: challenge['title'] ?? '',
                            description: challenge['description'] ?? '',
                          ),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}

class ChallengeDetailPage extends StatelessWidget {
  final String challengeId;
  final String title;
  final String description;

  const ChallengeDetailPage({
    super.key,
    required this.challengeId,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    // You can extend this to load more details from Firestore using challengeId if needed
    return Scaffold(
      appBar: AppBar(
        title: Text(title, style: GoogleFonts.poppins()),
        backgroundColor: const Color(0xFF6C5CE7),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Text(description, style: GoogleFonts.poppins(fontSize: 16)),
      ),
    );
  }
}
