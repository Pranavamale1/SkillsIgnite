import 'package:educourse/company/company_login/views/screens/hackathons/hackathon_applicants.dart';
import 'package:educourse/company/company_login/views/screens/hackathons/hackathons_list_screen.dart'; // ADD THIS
import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../../../controllers/hackathons_controller.dart';
import '../../../models/hackathon.dart';
import '../../../theme/app_theme.dart';
import '../../widgets/top_app_bar.dart';
import '../../widgets/status_chip.dart';
import '../../widgets/gradient_button.dart';
import 'hackathon_creation_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';

// --- ParticipantsScreen ---
class ParticipantsScreen extends StatelessWidget {
  final Hackathon hackathon;
  const ParticipantsScreen({super.key, required this.hackathon});

  @override
  Widget build(BuildContext context) {
    final participantIds = hackathon.participantIds;
    return Scaffold(
      appBar: AppBar(title: const Text('Participants')),
      body: participantIds.isEmpty
          ? const Center(child: Text('No participants enrolled yet.'))
          : ListView.builder(
              itemCount: participantIds.length,
              itemBuilder: (context, index) {
                final id = participantIds[index];
                return ListTile(
                  title: Text('Student ID: $id'),
                );
              },
            ),
    );
  }
}

// --- HackathonDetailScreen (REFACTORED) ---
class HackathonDetailScreen extends StatelessWidget {
  final String hackathonId;
  const HackathonDetailScreen({super.key, required this.hackathonId});

  Future<void> _deleteHackathon(
    BuildContext context,
    HackathonsController controller,
    String id,
  ) async {
    await controller.deleteHackathon(id);
    if (context.mounted) Navigator.pop(context);
  }

  Future<void> _enrollStudent(
    BuildContext context,
    HackathonsController controller,
    Hackathon hackathon,
  ) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Log in as a student to enroll')),
        );
      }
      return;
    }
    final studentId = user.uid;
    if (hackathon.participantIds.contains(studentId)) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('You are already enrolled.')),
        );
      }
      return;
    }
    try {
      await controller.enrollStudent(hackathon.id, studentId);
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Enrollment successful!')));
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Failed to enroll: $e')));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final hackathonsController = Provider.of<HackathonsController>(context);
    final hackathon = hackathonsController.getHackathonById(hackathonId);

    if (hackathon == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Hackathon Not Found', style: TextStyle(color: Colors.black))),
        body: const Center(child: Text('Hackathon not found')),
      );
    }
    
    final prizeString = hackathon.prizes.first.isEmpty || hackathon.prizes.first == 'N/A' 
        ? 'N/A' : hackathon.prizes.first;
    
    final difficulty = hackathon.skills.isNotEmpty ? hackathon.skills.first : 'Beginner';

    return Scaffold(
      appBar: AppBar( 
        title: const Text(
          'Hackathon Management',
          style: TextStyle(color: Color.fromARGB(255, 249, 248, 248), fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF163968),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color.fromARGB(255, 251, 250, 250)),
          onPressed: () {
            // REDIRECT TO HACKATHONS LIST SCREEN
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (_) => const HackathonsListScreen()),
              (route) => false,
            );
          },
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.more_vert, color: Color.fromARGB(255, 251, 250, 250)),
            onPressed: () { /* More options menu */ },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- HEADER SECTION (Gradient Box) ---
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
              decoration: const BoxDecoration(
                color: Color.fromARGB(157, 253, 253, 253),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Title
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: const Color.fromARGB(0, 244, 243, 243),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          hackathon.title,
                          style: TextStyle(
                            color: AppTheme.primaryColor,
                            fontSize: 24, 
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      // UPCOMING Status Chip
                      StatusChip(
                        text: hackathon.status.toString().split('.').last.toUpperCase(),
                        color: const Color.fromARGB(255, 19, 18, 18),
                        backgroundColor: Colors.transparent,
                        borderColor: const Color.fromARGB(255, 21, 21, 21),
                        fontSize: 10,
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Organized by Admin User',
                    style: TextStyle(color: const Color.fromARGB(255, 23, 22, 22).withOpacity(0.8), fontSize: 14),
                  ),
                  const SizedBox(height: 20),
                  
                  // --- STAT CARDS ROW ---
                  _StatCardsRow(
                    prizePool: prizeString,
                    estimatedRegistered: hackathon.participants.toString(),
                    teamSize: hackathon.teamSize.toString(),
                  ),
                ],
              ),
            ),
            
            // Divider after Stat Cards Row
            const Divider(height: 1, thickness: 1),

            // --- EVENT DETAILS & DESCRIPTION ---
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Event Details', style: Theme.of(context).textTheme.titleLarge),
                  const SizedBox(height: 12),
                  
                  // Key-Value Details
                  _DetailRow(label: 'Theme', value: hackathon.tagline),
                  _DetailRow(label: 'Mode', value: hackathon.mode),
                  _DetailRow(label: 'Start Date', value: DateFormat('dd/MM/yyyy').format(hackathon.timeline.regStart)),
                  _DetailRow(label: 'End Date', value: DateFormat('dd/MM/yyyy').format(hackathon.timeline.regEnd)),
                  _DetailRow(label: 'Deadline', value: DateFormat('dd/MM/yyyy').format(hackathon.timeline.subEnd)),
                  _DetailRow(label: 'Difficulty', value: difficulty),
                  
                  const SizedBox(height: 24),
                  
                  // Divider after Event Details
                  const Divider(height: 1, thickness: 1),
                  
                  const SizedBox(height: 16),
                  Text('Description', style: Theme.of(context).textTheme.titleLarge),
                  const SizedBox(height: 8),
                  Text(
                    hackathon.description,
                    style: TextStyle(fontSize: 14, color: AppTheme.mutedForeground, height: 1.5),
                  ),
                  
                  const SizedBox(height: 24),
                  
                  // Divider after Description
                  const Divider(height: 1, thickness: 1),
                  
                  const SizedBox(height: 16),
                  Text('Prizes & Awards', style: Theme.of(context).textTheme.titleLarge),
                  const SizedBox(height: 8),

                  // Displaying individual prizes
                  _PrizeItem(position: '1st Prize', amount: hackathon.prizes.first),
                  _PrizeItem(position: '2nd Prize', amount: hackathon.prizes.second),
                  _PrizeItem(position: '3rd Prize', amount: hackathon.prizes.third),
                  
                  const SizedBox(height: 8),
                  // Divider after Prizes & Awards
                  const Divider(height: 1, thickness: 1),
                ],
              ),
            ),
          ],
        ),
      ),
      // --- VIEW APPLICANTS BUTTON (Admin Action) ---
      floatingActionButton: GradientButton(
        text: 'View Applicants', 
        onPressed: () { 
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const HackathonApplicantsApp(),
            ),
          );
        },
        width: MediaQuery.of(context).size.width * 0.9,
        colors: const [Color(0xFF163968)], textStyle: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}

// --- HELPER WIDGETS FOR NEW DESIGN ---

class _StatCard extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color color;

  const _StatCard({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: AspectRatio(
        aspectRatio: 1, 
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 4),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, color: Colors.white, size: 20),
              const SizedBox(height: 8),
              FittedBox(
                child: Text(
                  value,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                label,
                style: TextStyle(
                  color: Colors.white.withOpacity(0.8),
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatCardsRow extends StatelessWidget {
  final String prizePool;
  final String estimatedRegistered;
  final String teamSize;

  const _StatCardsRow({
    required this.prizePool,
    required this.estimatedRegistered,
    required this.teamSize,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _StatCard(
          label: 'Prize Pool',
          value: 'Cash prize', 
          icon: LucideIcons.trophy,
          color: const Color(0xFFE96A19),
        ),
        _StatCard(
          label: 'Estimated Registered',
          value: estimatedRegistered,
          icon: LucideIcons.users,
          color: const Color(0xFF1E88E5),
        ),
        _StatCard(
          label: 'Team Size',
          value: teamSize,
          icon: LucideIcons.users2,
          color: const Color(0xFF388E3C),
        ),
      ],
    );
  }
}

class _DetailRow extends StatelessWidget {
  final String label;
  final String value;

  const _DetailRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              '$label:',
              style: TextStyle(fontSize: 14, color: AppTheme.mutedForeground),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
            ),
          ),
        ],
      ),
    );
  }
}

class _PrizeItem extends StatelessWidget {
  final String position;
  final String amount;

  const _PrizeItem({required this.position, required this.amount});

  @override
  Widget build(BuildContext context) {
    if (amount.isEmpty || amount == 'N/A') return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.check_circle, size: 16, color: Colors.green),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              '$position: $amount',
              style: const TextStyle(fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }
}