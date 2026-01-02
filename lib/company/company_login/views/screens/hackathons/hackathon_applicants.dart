import 'dart:io';

import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:path_provider/path_provider.dart';
import 'package:csv/csv.dart';
import 'package:permission_handler/permission_handler.dart';

// ADD THIS: Import your screen
import 'hackathon_detail_screen.dart'; // Make sure this file exists

void main() {
  runApp(const HackathonApplicantsApp());
}

class HackathonApplicantsApp extends StatelessWidget {
  const HackathonApplicantsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Hackathon Applicants',
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        useMaterial3: true,
      ),
      home: const ApplicantsScreen(),
    );
  }
}

class ApplicantsScreen extends StatefulWidget {
  const ApplicantsScreen({super.key});

  @override
  State<ApplicantsScreen> createState() => _ApplicantsScreenState();
}

class _ApplicantsScreenState extends State<ApplicantsScreen> {
  final CollectionReference teams =
      FirebaseFirestore.instance.collection('team_registrations');
  bool _isExporting = false;

  String _safeTimestampToString(dynamic timestamp) {
    if (timestamp == null) return '';
    if (timestamp is Timestamp) {
      return timestamp.toDate().toString();
    }
    return timestamp.toString();
  }

  Future<void> _exportToCsv() async {
    if (_isExporting) return;
    setState(() => _isExporting = true);

    try {
      if (Platform.isAndroid) {
        PermissionStatus status = await Permission.storage.request();
        if (!status.isGranted) {
          if (await Permission.manageExternalStorage.request().isGranted) {
            status = PermissionStatus.granted;
          }
        }
        if (!status.isGranted) {
          _showSnack('Storage permission denied');
          return;
        }
      }

      final QuerySnapshot snapshot = await teams.get();
      final List<List<dynamic>> rows = [];

      rows.add([
        'Document ID', 'Hackathon ID', 'Hackathon Title', 'Leader ID',
        'Member Index', 'Member Email', 'Organizer ID',
        'Registration Date', 'Status', 'Team Name',
      ]);

      for (final doc in snapshot.docs) {
        final data = doc.data() as Map<String, dynamic>;
        final String docId = doc.id;
        final String hackId = data['hackathonId'] ?? '';
        final String hackTitle = data['hackathonTitle'] ?? '';
        final String leader = data['leaderId'] ?? '';
        final String organizer = data['organizerId'] ?? '';
        final String regDate = _safeTimestampToString(data['registrationDate']);
        final String status = data['status'] ?? '';
        final String teamName = data['teamName'] ?? '';
        final List<dynamic> members = data['memberEmails'] ?? [];

        bool isPrimaryRow = true;

        if (members.isEmpty) {
          rows.add([docId, hackId, hackTitle, leader, '', '', organizer, regDate, status, teamName]);
        } else {
          for (int i = 0; i < members.length; i++) {
            rows.add([
              isPrimaryRow ? docId : '',
              isPrimaryRow ? hackId : '',
              isPrimaryRow ? hackTitle : '',
              isPrimaryRow ? leader : '',
              i, members[i],
              isPrimaryRow ? organizer : '',
              isPrimaryRow ? regDate : '',
              isPrimaryRow ? status : '',
              isPrimaryRow ? teamName : '',
            ]);
            isPrimaryRow = false;
          }
        }
      }

      final String csvContent = const ListToCsvConverter().convert(rows);

      final Directory? dir = Platform.isAndroid
          ? await getExternalStorageDirectory()
          : await getApplicationDocumentsDirectory();

      if (dir == null) throw Exception('Cannot access storage');

      final String path = '${dir.path}/hackathon_applicants_${DateTime.now().millisecondsSinceEpoch}.csv';
      final File file = File(path);
      await file.writeAsString(csvContent);

      _showSnack('Saved to: $path');
    } catch (e) {
      _showSnack('Error exporting data: ${e.toString()}');
    } finally {
      if (mounted) {
        setState(() => _isExporting = false);
      }
    }
  }

  void _showSnack(String message) {
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(message)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // BACK BUTTON: Redirects to HackathonDetailScreen
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (_) => const HackathonDetailScreen(
                  hackathonId: 'f965b8a7-eaa9-47ce-be8d-b09270bfc93b', // Replace with actual ID
                ),
              ),
            );
          },
        ),
        title: const Text('Hackathon Applicants'),
        actions: [
          IconButton(
            icon: _isExporting
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      color: Colors.white,
                      strokeWidth: 2,
                    ),
                  )
                : const Icon(Icons.download),
            onPressed: _isExporting ? null : _exportToCsv,
            tooltip: 'Export to CSV',
          ),
        ],
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: teams.snapshots(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(child: Text('No registrations found.'));
          }

          return ListView.builder(
            padding: const EdgeInsets.all(8),
            itemCount: snapshot.data!.docs.length,
            itemBuilder: (context, index) {
              final doc = snapshot.data!.docs[index];
              final data = doc.data() as Map<String, dynamic>;

              final String teamName = data['teamName'] ?? 'Unnamed';
              final String leader = data['leaderId'] ?? '—';
              final List<dynamic> members = data['memberEmails'] ?? [];
              final String status = data['status'] ?? '—';
              final String reg = _safeTimestampToString(data['registrationDate']).split(' ')[0];
              final String hackTitle = data['hackathonTitle'] ?? '—';

              return Card(
                margin: const EdgeInsets.symmetric(vertical: 6),
                child: ExpansionTile(
                  leading: CircleAvatar(
                    child: Text(teamName.isNotEmpty ? teamName[0].toUpperCase() : '?'),
                  ),
                  title: Text(teamName, style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text('Hackathon: $hackTitle • $status'),
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Leader ID: $leader'),
                          Text('Registered Date: $reg'),
                          const SizedBox(height: 8),
                          const Text('Members:', style: TextStyle(fontWeight: FontWeight.w600)),
                          if (members.isEmpty)
                            const Text('  • No members')
                          else
                            ...members.map((email) => Padding(
                                  padding: const EdgeInsets.only(left: 16, top: 2),
                                  child: Text('• $email'),
                                )),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}