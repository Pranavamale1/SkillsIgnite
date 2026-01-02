import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'dart:developer' as developer;
import 'package:flutter/foundation.dart';

// =========================================================================
// GLOBAL HELPER FUNCTIONS
// =========================================================================

// Safety check for common null/type issues from Firestore
DateTime parseDate(dynamic data) {
  if (data is Timestamp) return data.toDate();
  if (data is String) return DateTime.tryParse(data) ?? DateTime(1970);
  return DateTime(1970);
}

// Helper function to safely cast any dynamic data to String.
String? _safeStringCast(dynamic data, {String? defaultValue}) {
  if (data == null) return defaultValue;
  if (data is List && data.isNotEmpty) {
    return data.map((e) => e.toString()).join(', ');
  }
  return data.toString();
}

// Helper function to safely cast various Firestore inputs (string, list<dynamic>) to List<String>
List<String> parseStringList(dynamic data) {
  if (data == null) return [];
  if (data is List) {
    return data.map((e) => e.toString()).toList();
  }
  return [data.toString()];
}

// Global variable to simulate registered status for the 'Enrolled' tab logic
// This set stores the hackathon IDs that the MOCK leader has registered for.
final Set<String> _mockRegisteredHackathons = {};

// =========================================================================
// 2. DATA MODELS (UPDATED to include full student details)
// =========================================================================

class Prize {
  final String position;
  final double amount;
  final String description;
  final String? additional;

  Prize({
    required this.position,
    required this.amount,
    required this.description,
    this.additional,
  });

  factory Prize.fromJson(Map<String, dynamic> json) {
    return Prize(
      position: json['position'] as String,
      amount: (json['amount'] as num).toDouble(),
      description: json['description'] as String,
      additional: json['additional'] as String?,
    );
  }
}

// Model for individual team members
class TeamMember {
  final String name;
  final String email;
  final String? branch;
  final String? year;
  final bool isLeader;

  TeamMember({
    required this.name,
    required this.email,
    this.branch,
    this.year,
    this.isLeader = false,
  });

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'email': email.toLowerCase(),
      'branch': branch,
      'year': year,
      'isLeader': isLeader,
    };
  }
}

class TeamRegistration {
  final String hackathonId;
  final String hackathonTitle;
  final String leaderId;
  final String teamName;
  final List<TeamMember> members;
  final DateTime registrationDate;

  TeamRegistration({
    required this.hackathonId,
    required this.hackathonTitle,
    required this.leaderId,
    required this.teamName,
    required this.members,
    required this.registrationDate,
  });

  // Method to convert the object to a Firestore document Map (for organizer access)
  Map<String, dynamic> toFirestoreMap() {
    return {
      'hackathonId': hackathonId,
      'hackathonTitle': hackathonTitle,
      'leaderId': leaderId,
      'teamName': teamName,
      'members': members.map((m) => m.toMap()).toList(),
      'registrationDate': Timestamp.fromDate(registrationDate),
      'status': 'registered',
      'organizerId': 'UNKNOWN',
    };
  }
}

class Hackathon {
  final String id;
  final String title;
  final String organizer;
  final String organizerId;
  final String description;
  final String theme;
  final String branch;
  final String judgingCriteria;
  final List<String> categories;
  final DateTime startDate;
  final DateTime endDate;
  final DateTime registrationDeadline;
  final String mode;
  final String? location;
  final String? venue;
  final double? prizeMoney;
  final String prizeText;
  final int maxTeamSize;
  final int minTeamSize;
  final List<String> rules;
  final String status;
  final int registrationsCount;
  final String difficulty;
  final bool isFeatured;
  final bool isRegistered;
  final DateTime postedDate;
  final String tagline;
  final String year;
  final Map<String, dynamic> timeline;

  Hackathon({
    required this.id,
    required this.title,
    required this.organizer,
    required this.organizerId,
    required this.description,
    required this.theme,
    required this.branch,
    required this.judgingCriteria,
    required this.categories,
    required this.startDate,
    required this.endDate,
    required this.registrationDeadline,
    required this.mode,
    this.location,
    this.venue,
    this.prizeMoney,
    required this.prizeText,
    this.maxTeamSize = 4,
    this.minTeamSize = 1,
    required this.rules,
    required this.status,
    this.registrationsCount = 0,
    this.difficulty = 'intermediate',
    this.isFeatured = false,
    required this.isRegistered,
    required this.postedDate,
    required this.tagline,
    required this.year,
    required this.timeline,
  });

  // Factory to map Firestore DocumentSnapshot data
  factory Hackathon.fromFirestore(DocumentSnapshot doc) {
    final json = doc.data() as Map<String, dynamic>;

    // Attempt to parse prizes for display
    String parsePrizeText(Map<String, dynamic> data) {
      if (data.containsKey('prizeMoney') && data['prizeMoney'] is num) {
        return '\$${(data['prizeMoney'] as num).toInt()}';
      }
      final prizes = data['prizes'];
      if (prizes != null && prizes is Map && prizes.isNotEmpty) {
        if (prizes.containsKey('first') && prizes['first'] != null) {
          return 'Prizes: ${_safeStringCast(prizes['first'], defaultValue: 'TBD')!}';
        }
      }
      return 'Prizes Available';
    }

    const bool isCurrentlyRegistered = false;

    // Mapped fields
    final String modeValue =
        _safeStringCast(json['mode'], defaultValue: 'online')!.toLowerCase();
    final int participantsCount = (json['participants'] as int?) ?? 0;
    final String branchValue =
        _safeStringCast(json['branch'], defaultValue: 'N/A')!;
    final String judgingCriteriaValue =
        _safeStringCast(json['judgingCriteria'], defaultValue: 'N/A')!;
    final String taglineValue =
        _safeStringCast(json['tagline'], defaultValue: 'No tagline.')!;
    final String yearValue =
        _safeStringCast(json['year'], defaultValue: 'N/A')!;

    final List<String> rulesList = parseStringList(json['rules']);
    final List<String> categoriesList = parseStringList(json['skills']);

    // Date mapping
    final Map<String, dynamic> timelineMap =
        (json['timeline'] as Map<String, dynamic>?) ?? {};
    final DateTime postedDateValue = parseDate(json['postedDate']);
    final DateTime startDateValue = parseDate(
      timelineMap['regStart'] ?? json['startDate'] ?? postedDateValue,
    );
    final DateTime endDateValue = parseDate(
      timelineMap['subEnd'] ??
          json['endDate'] ??
          startDateValue.add(const Duration(days: 2)),
    );
    final DateTime registrationDeadlineValue = parseDate(
      timelineMap['regEnd'] ?? json['registrationDeadline'] ?? postedDateValue,
    );

    return Hackathon(
      id: doc.id,
      title:
          _safeStringCast(json['title'], defaultValue: 'Untitled Hackathon')!,
      organizer: _safeStringCast(json['organizer'], defaultValue: 'N/A')!,
      organizerId: _safeStringCast(json['organizerId'], defaultValue: 'N/A')!,
      description:
          _safeStringCast(
            json['description'],
            defaultValue: 'No description provided.',
          )!,
      theme: _safeStringCast(json['theme'], defaultValue: 'General')!,
      branch: branchValue,
      judgingCriteria: judgingCriteriaValue,
      categories: categoriesList,
      startDate: startDateValue,
      endDate: endDateValue,
      registrationDeadline: registrationDeadlineValue,
      mode: modeValue,
      location: _safeStringCast(json['location']),
      venue: _safeStringCast(json['venue']),
      prizeMoney: (json['prizeMoney'] as num?)?.toDouble(),
      prizeText: parsePrizeText(json),
      maxTeamSize: json['teamSize'] as int? ?? 4,
      minTeamSize: json['minTeamSize'] as int? ?? 1,
      rules: rulesList,
      status: _safeStringCast(json['status'], defaultValue: 'upcoming')!,
      registrationsCount: participantsCount,
      difficulty:
          _safeStringCast(json['difficulty'], defaultValue: 'intermediate')!,
      isFeatured: json['isFeatured'] as bool? ?? false,
      isRegistered: isCurrentlyRegistered,
      postedDate: postedDateValue,
      tagline: taglineValue,
      year: yearValue,
      timeline: timelineMap,
    );
  }
}

// =========================================================================
// 3. FIREBASE SERVICE IMPLEMENTATION
// =========================================================================

final FirebaseFirestore _firestore = FirebaseFirestore.instance;

// --- Function to handle the final team registration submission ---
Future<void> submitTeamRegistration(TeamRegistration registration) async {
  // Use leaderId + hackathonId as a unique identifier for safety (optional)
  final String docId = '${registration.leaderId}_${registration.hackathonId}';
  final docRef = _firestore.collection('team_registrations').doc(docId);

  await docRef.set(registration.toFirestoreMap());

  // Increment the participant count on the hackathon document
  await _firestore
      .collection('hackathons')
      .doc(registration.hackathonId)
      .update({'participants': FieldValue.increment(1)});
}

// Fetches data directly from Firebase
Future<List<Hackathon>> fetchHackathons(
  String status, {
  Source source = Source.serverAndCache,
}) async {
  try {
    if (Firebase.apps.isEmpty) {
      throw Exception('Firebase not initialized—restart app.');
    }

    Query query = _firestore.collection('hackathons');
    query = query.orderBy('postedDate', descending: true);
    query = query.limit(100);

    final snapshot = await query.get(GetOptions(source: source));

    developer.log(
      'Fetched ${snapshot.docs.length} hackathons from Firestore (Source: $source)',
      name: 'Firestore',
    );

    final List<Hackathon> allHackathons =
        snapshot.docs.map((doc) => Hackathon.fromFirestore(doc)).toList();

    // === Client-Side Filtering for 'Enrolled' Tab and Registration Status Update ===
    final List<Hackathon> processedList =
        allHackathons.map((h) {
          final isRegistered = _mockRegisteredHackathons.contains(h.id);

          return Hackathon(
            id: h.id,
            title: h.title,
            organizer: h.organizer,
            organizerId: h.organizerId,
            description: h.description,
            theme: h.theme,
            branch: h.branch,
            judgingCriteria: h.judgingCriteria,
            categories: h.categories,
            startDate: h.startDate,
            endDate: h.endDate,
            registrationDeadline: h.registrationDeadline,
            mode: h.mode,
            location: h.location,
            venue: h.venue,
            prizeMoney: h.prizeMoney,
            prizeText: h.prizeText,
            maxTeamSize: h.maxTeamSize,
            minTeamSize: h.minTeamSize,
            rules: h.rules,
            status: h.status,
            registrationsCount: h.registrationsCount,
            difficulty: h.difficulty,
            isFeatured: h.isFeatured,
            postedDate: h.postedDate,
            tagline: h.tagline,
            year: h.year,
            timeline: h.timeline,
            isRegistered: isRegistered, // Set dynamically
          );
        }).toList();

    if (status == 'Enrolled') {
      return processedList.where((h) => h.isRegistered).toList();
    }

    return processedList;
  } on FirebaseException catch (e) {
    developer.log(
      'Firebase-specific error: ${e.code} - ${e.message}',
      name: 'Firestore',
      error: e,
    );
    rethrow;
  } catch (e, stackTrace) {
    developer.log(
      'General Firestore error: ${e.runtimeType} - $e',
      name: 'Firestore',
      stackTrace: stackTrace,
      error: e,
    );
    rethrow;
  }
}

// =========================================================================
// 4. TEAM REGISTRATION FORM WIDGET (With detailed member data and confirmation)
// =========================================================================

class TeamRegistrationForm extends StatefulWidget {
  final Hackathon hackathon;
  final Function(TeamRegistration) onSubmit;

  const TeamRegistrationForm({
    super.key,
    required this.hackathon,
    required this.onSubmit,
  });

  @override
  State<TeamRegistrationForm> createState() => _TeamRegistrationFormState();
}

class _TeamRegistrationFormState extends State<TeamRegistrationForm> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _teamNameController = TextEditingController();

  // MOCK Controllers for the Leader (Pre-filled/assumed from Auth)
  final TextEditingController _leaderNameController = TextEditingController(
    text: 'Kuldeep Sharma',
  );
  final TextEditingController _leaderBranchController = TextEditingController(
    text: 'Computer Engineering',
  );
  final TextEditingController _leaderYearController = TextEditingController(
    text: '3rd Year',
  );
  final String _leaderEmail = "current_student@example.com";
  final String _leaderUid = "current_student_uid_12345";

  // List of lists of controllers for team members (MaxTeamSize - 1)
  final List<List<TextEditingController>> _memberControllerGroups = [];

  @override
  void initState() {
    super.initState();
    _teamNameController.text =
        'Team ${widget.hackathon.title.split(' ').first}';

    // Initialize controller groups for additional members
    for (int i = 0; i < widget.hackathon.maxTeamSize - 1; i++) {
      _memberControllerGroups.add([
        TextEditingController(), // 0: Name
        TextEditingController(), // 1: Branch
        TextEditingController(), // 2: Year
        TextEditingController(), // 3: Email
      ]);
    }
  }

  @override
  void dispose() {
    _teamNameController.dispose();
    _leaderNameController.dispose();
    _leaderBranchController.dispose();
    _leaderYearController.dispose();

    for (var group in _memberControllerGroups) {
      for (var controller in group) {
        controller.dispose();
      }
    }
    super.dispose();
  }

  String? _emailValidator(String? value, bool isRequired) {
    if (value == null || value.isEmpty) {
      return isRequired ? 'Email is required to add this member.' : null;
    }
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(value)) {
      return 'Please enter a valid email address.';
    }
    return null;
  }

  String? _requiredValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'This field is required.';
    }
    return null;
  }

  // Logic to confirm and then submit (Handles the confirmation pop-up)
  void _confirmAndSubmit() {
    if (!_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please correct the errors in the required fields.'),
        ),
      );
      return;
    }

    // --- Data Collection Logic ---
    final List<TeamMember> membersList = [];
    final Set<String> collectedEmails = {_leaderEmail.toLowerCase()};

    // 1. Add Leader
    membersList.add(
      TeamMember(
        name: _leaderNameController.text.trim(),
        email: _leaderEmail,
        branch: _leaderBranchController.text.trim(),
        year: _leaderYearController.text.trim(),
        isLeader: true,
      ),
    );

    // 2. Add Team Members
    for (var group in _memberControllerGroups) {
      final String memberEmail = group[3].text.trim().toLowerCase();

      if (memberEmail.isNotEmpty) {
        if (collectedEmails.contains(memberEmail)) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Error: Duplicate email addresses found.'),
            ),
          );
          return;
        }
        collectedEmails.add(memberEmail);

        membersList.add(
          TeamMember(
            name:
                group[0].text.trim().isNotEmpty ? group[0].text.trim() : 'N/A',
            branch: group[1].text.trim(),
            year: group[2].text.trim(),
            email: memberEmail,
            isLeader: false,
          ),
        );
      }
    }

    if (membersList.length < widget.hackathon.minTeamSize) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Minimum team size is ${widget.hackathon.minTeamSize}. Please add ${widget.hackathon.minTeamSize - membersList.length} more member(s).',
          ),
        ),
      );
      return;
    }

    final teamRegistration = TeamRegistration(
      hackathonId: widget.hackathon.id,
      hackathonTitle: widget.hackathon.title,
      leaderId: _leaderUid,
      teamName: _teamNameController.text.trim(),
      members: membersList,
      registrationDate: DateTime.now(),
    );

    // --- Confirmation Dialog Pop-up ---
    showDialog(
      context: context,
      barrierDismissible: false,
      builder:
          (context) => AlertDialog(
            title: const Text('Confirm Team Registration'),
            content: Text(
              'Are you sure you want to register "${teamRegistration.teamName}" with ${teamRegistration.members.length} members for ${widget.hackathon.title}?',
            ),
            actions: [
              TextButton(
                onPressed:
                    () =>
                        Navigator.of(
                          context,
                        ).pop(), // Close confirmation, return to form
                child: const Text(
                  'Review Data',
                  style: TextStyle(color: Colors.grey),
                ),
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.of(context).pop(); // Close confirmation
                  widget.onSubmit(
                    teamRegistration,
                  ); // Submit the data to the parent function
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green.shade700,
                  foregroundColor: Colors.white,
                ),
                child: const Text('Confirm Submit'),
              ),
            ],
          ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: const EdgeInsets.all(16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      backgroundColor: Colors.grey[50],
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        'Team Enrollment: ${widget.hackathon.title}',
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close, color: Colors.black),
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  'Team Size: ${widget.hackathon.minTeamSize}-${widget.hackathon.maxTeamSize} members. Minimum ${widget.hackathon.minTeamSize} required.',
                  style: const TextStyle(fontSize: 14, color: Colors.black87),
                ),
                const Divider(height: 30),

                // === Team Name Field ===
                TextFormField(
                  controller: _teamNameController,
                  decoration: _inputDecoration(
                    label: 'Team Name',
                    icon: Icons.badge,
                  ),
                  validator: _requiredValidator,
                ),
                const SizedBox(height: 20),

                // === Leader Details (Required) ===
                Text(
                  'Team Leader Details (You)',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.indigo.shade800,
                  ),
                ),
                const SizedBox(height: 10),

                // Leader's Email (Display only - Mock)
                _buildDisabledField(
                  'Email (Leader)',
                  _leaderEmail,
                  Icons.mail_lock,
                  // style: const TextStyle(color: Colors.black87),
                ),

                TextFormField(
                  controller: _leaderNameController,
                  decoration: _inputDecoration(
                    label: 'Full Name',
                    icon: Icons.person,
                  ),
                  validator: _requiredValidator,
                ),
                const SizedBox(height: 10),

                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: _leaderBranchController,
                        decoration: _inputDecoration(
                          label: 'Branch/Course',
                          icon: Icons.account_tree,
                        ),
                        validator: _requiredValidator,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: TextFormField(
                        controller: _leaderYearController,
                        decoration: _inputDecoration(
                          label: 'Year',
                          icon: Icons.calendar_today,
                        ),
                        validator: _requiredValidator,
                      ),
                    ),
                  ],
                ),
                const Divider(height: 30),

                // === Team Member Fields (Optional) ===
                Text(
                  'Team Members (Up to ${widget.hackathon.maxTeamSize - 1})',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.green.shade800,
                  ),
                ),
                const SizedBox(height: 10),

                ..._memberControllerGroups.asMap().entries.map((entry) {
                  int index = entry.key;
                  List<TextEditingController> group = entry.value;

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 10.0, bottom: 5.0),
                        child: Text(
                          'Member ${index + 1}',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                      ),

                      // Email is mandatory if the member slot is used
                      TextFormField(
                        controller: group[3], // Email is at index 3
                        keyboardType: TextInputType.emailAddress,
                        decoration: _inputDecoration(
                          label: 'Email (Required to add member)',
                          icon: Icons.mail_outline,
                        ),
                        validator:
                            (value) => _emailValidator(
                              value,
                              group[3].text.isNotEmpty,
                            ),
                      ),
                      const SizedBox(height: 10),
                      // Other fields are optional
                      TextFormField(
                        controller: group[0], // Name is at index 0
                        decoration: _inputDecoration(
                          label: 'Full Name (Optional)',
                          icon: Icons.person_outline,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          Expanded(
                            child: TextFormField(
                              controller: group[1], // Branch is at index 1
                              decoration: _inputDecoration(
                                label: 'Branch/Course (Optional)',
                                icon: Icons.account_tree,
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: TextFormField(
                              controller: group[2], // Year is at index 2
                              decoration: _inputDecoration(
                                label: 'Year (Optional)',
                                icon: Icons.calendar_today,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const Divider(height: 30),
                    ],
                  );
                }).toList(),

                // Action Buttons
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      onPressed: () => Navigator.of(context).pop(),
                      child: const Text(
                        'Cancel',
                        // style: TextStyle(color: Colors.grey),
                        style: TextStyle(
                          color: Color.fromARGB(255, 66, 66, 66),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    ElevatedButton.icon(
                      onPressed: _confirmAndSubmit,
                      icon: const Icon(Icons.send),
                      label: const Text('Submit Registration'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green.shade700,
                        foregroundColor: Colors.white,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  InputDecoration _inputDecoration({
    required String label,
    required IconData icon,
  }) {
    return InputDecoration(
      labelText: label,
      border: const OutlineInputBorder(),
      prefixIcon: Icon(icon),
    );
  }

  Widget _buildDisabledField(String label, String value, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15.0),
      child: TextFormField(
        initialValue: value,
        readOnly: true,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
          prefixIcon: Icon(icon),
          fillColor: Colors.grey.shade100,
          filled: true,
        ),
        style: const TextStyle(
          color: Colors.black87,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}

// =========================================================================
// 5. STUDENT HACKATHON LIST SCREEN (Main Widget)
// =========================================================================

class StudentHackathonListScreen extends StatefulWidget {
  const StudentHackathonListScreen({super.key});

  @override
  State<StudentHackathonListScreen> createState() =>
      _StudentHackathonListScreenState();
}

class _StudentHackathonListScreenState extends State<StudentHackathonListScreen>
    with TickerProviderStateMixin {
  final List<String> _tabs = ['All Events', 'Enrolled'];
  final List<String> _chips = [
    'All',
    'online',
    'offline',
    'hybrid',
    'beginner',
    'intermediate',
    'advanced',
  ];

  late TabController _tabController;
  AnimationController? _listAnimationController;

  final TextEditingController _searchController = TextEditingController();
  String _currentFilter = 'All Events';
  String _currentChipFilter = 'All';
  Key _futureBuilderKey = UniqueKey();

  bool _forceServerFetch = true;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: _tabs.length, vsync: this);
    _tabController.addListener(_handleTabSelection);
  }

  void _handleTabSelection() {
    if (!_tabController.indexIsChanging) {
      setState(() {
        _currentFilter = _tabs[_tabController.index];
        _futureBuilderKey = UniqueKey();
        _forceServerFetch = false;
      });
      _listAnimationController?.reset();
      _listAnimationController?.forward();
    }
  }

  void _handleChipFilter(String chip) {
    setState(() {
      _currentChipFilter = chip;
    });
  }

  // Navigation to Hackathon Details Page (Retained)
  void _navigateToHackathonDetails(Hackathon hackathon) {
    // --- Detail Card Theming Logic ---
    final statusColorMap = {
      'upcoming': Colors.blue.shade700,
      'ongoing': Colors.deepOrange.shade700,
      'completed': Colors.green.shade700,
      'cancelled': Colors.red.shade700,
    };
    final statusBgColorMap = {
      'upcoming': Colors.blue.shade50,
      'ongoing': Colors.deepOrange.shade50,
      'completed': Colors.green.shade50,
      'cancelled': Colors.red.shade50,
    };
    final statusIconMap = {
      'upcoming': Icons.schedule,
      'ongoing': Icons.play_arrow,
      'completed': Icons.done_all,
      'cancelled': Icons.cancel,
    };

    final statusKey = hackathon.status.toLowerCase();
    final primaryColor = statusColorMap[statusKey] ?? Colors.indigo.shade700;
    final backgroundColor =
        statusBgColorMap[statusKey] ?? Colors.indigo.shade50;
    final statusIcon = statusIconMap[statusKey] ?? Icons.info;

    // --- Helper Widgets (simplified for inclusion) ---
    Widget _buildDetailRow(String label, String value, IconData icon) {
      return Padding(
        padding: const EdgeInsets.only(bottom: 12.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 20, color: primaryColor),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label.toUpperCase(),
                    style: TextStyle(
                      fontSize: 10,
                      color: Colors.grey.shade600,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    value,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    }

    Widget _buildSectionTitle(String title) {
      return Padding(
        padding: const EdgeInsets.only(top: 16.0, bottom: 8.0),
        child: Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
      );
    }

    String _formatDate(DateTime date) {
      return '${date.day}/${date.month}/${date.year}';
    }

    Widget _buildMetricCard(
      IconData icon,
      String label,
      String value,
      Color color,
      Color bgColor,
    ) {
      return Card(
        color: bgColor,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, size: 24, color: color),
              const SizedBox(height: 5),
              Text(
                value,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w900,
                  color: color,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                label,
                style: TextStyle(
                  fontSize: 11,
                  color: color,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      );
    }

    showDialog(
      context: context,
      builder:
          (context) => Dialog(
            insetPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 40,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(25),
            ),
            child: Container(
              height: MediaQuery.of(context).size.height * 0.85,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(25),
                color: Colors.white,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // 1. HEADER
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.fromLTRB(20, 25, 20, 25),
                    decoration: BoxDecoration(
                      color: primaryColor,
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(25),
                        topRight: Radius.circular(25),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          hackathon.title,
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'by ${hackathon.organizer}',
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.white.withOpacity(0.8),
                          ),
                        ),
                        const SizedBox(height: 10),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: backgroundColor,
                            borderRadius: BorderRadius.circular(5),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(statusIcon, size: 16, color: primaryColor),
                              const SizedBox(width: 5),
                              Text(
                                hackathon.status.toUpperCase(),
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  color: primaryColor,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  // 2. KEY METRICS
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Row(
                      children: [
                        Expanded(
                          child: _buildMetricCard(
                            Icons.group,
                            'Team Size',
                            '${hackathon.minTeamSize}-${hackathon.maxTeamSize}',
                            Colors.orange.shade700,
                            Colors.orange.shade50,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _buildMetricCard(
                            Icons.people_alt,
                            'Participants',
                            hackathon.registrationsCount.toString(),
                            Colors.purple.shade700,
                            Colors.purple.shade50,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _buildMetricCard(
                            Icons.money,
                            'Prize Pool',
                            hackathon.prizeText,
                            Colors.green.shade700,
                            Colors.green.shade50,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // 3. SCROLLABLE OVERVIEW
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.fromLTRB(20, 0, 20, 10),
                      child: ListBody(
                        children: <Widget>[
                          // General Info
                          _buildSectionTitle('Hackathon Overview'),
                          _buildDetailRow(
                            'Tagline',
                            hackathon.tagline,
                            Icons.tag,
                          ),
                          _buildDetailRow(
                            'Description',
                            hackathon.description,
                            Icons.article_outlined,
                          ),

                          const Divider(),

                          // Logistics
                          _buildSectionTitle('Logistics & Requirements'),
                          _buildDetailRow(
                            'Mode',
                            hackathon.mode.toUpperCase(),
                            Icons.location_on,
                          ),
                          _buildDetailRow(
                            'Branch/Area',
                            hackathon.branch,
                            Icons.account_tree,
                          ),
                          _buildDetailRow(
                            'Difficulty',
                            hackathon.difficulty.toUpperCase(),
                            Icons.star,
                          ),

                          const Divider(),

                          // Timeline Section
                          _buildSectionTitle('Key Dates'),
                          _buildDetailRow(
                            'Registration Deadline',
                            _formatDate(hackathon.registrationDeadline),
                            Icons.date_range,
                          ),
                          _buildDetailRow(
                            'Event Date',
                            '${_formatDate(hackathon.startDate)} - ${_formatDate(hackathon.endDate)}',
                            Icons.calendar_month,
                          ),
                          _buildDetailRow(
                            'Submission Starts',
                            _formatDate(
                              parseDate(hackathon.timeline['subStart']),
                            ),
                            Icons.upload,
                          ),

                          const Divider(),

                          // Rules & Judging Criteria
                          _buildSectionTitle('Rules & Judging Criteria'),
                          _buildDetailRow(
                            'Judging Criteria',
                            hackathon.judgingCriteria,
                            Icons.gavel,
                          ),
                          if (hackathon.rules.isNotEmpty)
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const SizedBox(height: 8),
                                Text(
                                  'Detailed Rules:',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.grey.shade700,
                                  ),
                                ),
                                const SizedBox(height: 5),
                                ...hackathon.rules
                                    .map(
                                      (rule) => Padding(
                                        padding: const EdgeInsets.only(
                                          left: 8.0,
                                          bottom: 4.0,
                                        ),
                                        child: Text(
                                          '• $rule',
                                          style: TextStyle(
                                            color: Colors.grey.shade700,
                                            fontSize: 14,
                                          ),
                                        ),
                                      ),
                                    )
                                    .toList(),
                                const SizedBox(height: 10),
                              ],
                            ),

                          // Skills/Categories
                          _buildSectionTitle('Skills/Categories'),
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children:
                                hackathon.categories
                                    .map(
                                      (c) => Chip(
                                        label: Text(
                                          c,
                                          style: const TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                        backgroundColor: Colors.grey.shade200,
                                      ),
                                    )
                                    .toList(),
                          ),

                          const SizedBox(height: 30),
                        ],
                      ),
                    ),
                  ),

                  // 4. FOOTER Action Button
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 10, 20, 20),
                    child: ElevatedButton(
                      onPressed: () => Navigator.of(context).pop(),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blueGrey.shade800,
                        foregroundColor: Colors.white,
                        minimumSize: const Size(double.infinity, 50),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        elevation: 3,
                      ),
                      child: const Text(
                        'Close Details',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
    );
  }

  // Helper function for the Metric Cards (retained)
  Widget _buildMetricCard(
    IconData icon,
    String label,
    String value,
    Color color,
    Color bgColor,
  ) {
    return Card(
      color: bgColor,
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 24, color: color),
            const SizedBox(height: 5),
            Text(
              value,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w900,
                color: color,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                color: color,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // 1. Shows initial enrollment confirmation dialog
  void _handleEnroll(Hackathon hackathon) {
    if (hackathon.status.toLowerCase() == 'completed' ||
        hackathon.status.toLowerCase() == 'cancelled') {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Registration is closed for this hackathon.'),
        ),
      );
      return;
    }

    if (hackathon.isRegistered) {
      _navigateToHackathonDetails(hackathon);
      return;
    }

    // Check for duplicate before opening the form (Quick check based on mock)
    if (_mockRegisteredHackathons.contains(hackathon.id)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('You are already registered for this hackathon.'),
        ),
      );
      return;
    }

    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            backgroundColor: Colors.white,
            title: const Text(
              'Confirm Enrollment',
              style: TextStyle(color: Colors.black),
            ),
            content: Text(
              'You are about to start the team registration for "${hackathon.title}". You must provide the required leader details.',
              style: const TextStyle(fontSize: 16, color: Colors.black),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text(
                  'Cancel',
                  style: TextStyle(color: Color.fromARGB(255, 158, 158, 158)),
                ),
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.of(context).pop();
                  _startTeamRegistration(
                    hackathon,
                  ); // Call the function to open the form
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.indigo.shade600,
                  foregroundColor: Colors.white,
                ),
                child: const Text('Start Registration'),
              ),
            ],
          ),
    );
  }

  // 2. Opens the Team Registration Form
  void _startTeamRegistration(Hackathon hackathon) {
    showDialog(
      context: context,
      barrierDismissible: false, // Prevents closing by tapping outside
      builder:
          (context) => TeamRegistrationForm(
            hackathon: hackathon,
            onSubmit: (teamRegistration) async {
              // The form confirmation pop-up is handled inside the form widget.
              // This call handles the submission and closing of the main form dialog.
              await _finalizeRegistration(teamRegistration);
            },
          ),
    );
  }

  // 3. Final submission to Firestore and UI update (Handles the final pop-up/snackbar)
  Future<void> _finalizeRegistration(TeamRegistration registration) async {
    // Enforcement of single registration (Redundant check but crucial for UX)
    if (_mockRegisteredHackathons.contains(registration.hackathonId)) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Error: You are already registered for ${registration.hackathonTitle}.',
          ),
          backgroundColor: Colors.red.shade700,
          duration: const Duration(seconds: 4),
        ),
      );
      // Close the registration form dialog (which is currently open)
      Navigator.of(context).pop();
      return;
    }

    try {
      // Perform the Firestore Write
      await submitTeamRegistration(registration);

      // MOCK: Add to local set to simulate enrollment status
      _mockRegisteredHackathons.add(registration.hackathonId);

      developer.log(
        'Team Registration complete for ${registration.hackathonTitle}',
        name: 'Registration',
      );

      // 1) The registration card should pop up (This is the success message/snackbar)
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Team "${registration.teamName}" successfully registered for ${registration.hackathonTitle}! Check the "Enrolled" tab.',
          ),
          backgroundColor: Colors.green.shade700,
          duration: const Duration(seconds: 4),
        ),
      );
    } on FirebaseException catch (e) {
      developer.log(
        'Registration failed: ${e.code}',
        name: 'Registration Error',
        error: e,
      );
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Team enrollment failed: ${e.message}'),
          backgroundColor: Colors.red.shade700,
        ),
      );
    } catch (e) {
      developer.log(
        'Registration failed: $e',
        name: 'Registration Error',
        error: e,
      );
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('An unexpected error occurred during enrollment.'),
          backgroundColor: Colors.red,
        ),
      );
    }

    // Refresh the list to update both tabs and enrollment status
    setState(() {
      _forceServerFetch = true;
      _futureBuilderKey = UniqueKey();
    });

    // 2) The registration card should pop and the hackathon should be displayed
    // This is handled here by closing the main form dialog after submission.
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final source = _forceServerFetch ? Source.server : Source.serverAndCache;

    return Scaffold(
      backgroundColor: Color(0xFFF9FAFB),
      appBar: AppBar(
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              setState(() {
                _forceServerFetch = true;
                _futureBuilderKey = UniqueKey();
              });
            },
            tooltip: 'Force Refresh (Bypass Cache)',
          ),
        ],
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text(
          'Hackathons',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        //backgroundColor: Colors.white,
        // backgroundColor: Color(0xFFF9FAFB),
        backgroundColor: Color(0xFF163968),
        foregroundColor: Colors.white,
        elevation: 1,

        // bottom: TabBar(
        //   controller: _tabController,
        //   isScrollable: false,
        //   // labelColor: Colors.indigo.shade700,
        //   // unselectedLabelColor: Colors.grey.shade600,
        //   // indicatorColor: Colors.indigo.shade700,
        //   labelColor: Colors.white, // Tab text is white
        //   unselectedLabelColor: Colors.white70, // Unselected tab softly white
        //   indicatorColor: Colors.white,
        //   tabs: _tabs.map((name) => Tab(text: name)).toList(),
        // ),
        bottom: TabBar(
          controller: _tabController,
          isScrollable: false,
          labelColor: Colors.white, // Selected tab text is bold white
          unselectedLabelColor: Colors.white70, // Unselected tab is soft white
          indicatorColor: Colors.white, // Tab indicator/underline is white
          labelStyle: TextStyle(
            fontWeight: FontWeight.bold, // Selected tab is bold
            fontSize: 16, // Good size for clarity
          ),
          unselectedLabelStyle: TextStyle(
            fontWeight: FontWeight.w500, // Unselected tab is semi-bold
            fontSize: 15,
          ),
          overlayColor: MaterialStateProperty.resolveWith((states) {
            if (states.contains(MaterialState.pressed)) {
              return Colors.white24; // Soft white ripple animation
            }
            return null;
          }),
          tabs: _tabs.map((name) => Tab(text: name)).toList(),
        ),
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search title, theme, or organizer...',
                prefixIcon: const Icon(Icons.search, color: Colors.grey),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: Colors.grey.shade100,
                contentPadding: const EdgeInsets.symmetric(
                  vertical: 10,
                  horizontal: 16,
                ),
              ),
              onChanged: (value) {
                setState(() {});
              },
            ),
          ),

          // Filter Chips
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              children:
                  _chips
                      .map(
                        (chip) => Padding(
                          padding: const EdgeInsets.only(right: 8.0),
                          child: ChoiceChip(
                            label: Text(chip),
                            selected: _currentChipFilter == chip,
                            onSelected: (selected) {
                              if (selected) _handleChipFilter(chip);
                            },
                            selectedColor: Colors.indigo.shade50,
                            backgroundColor: Colors.grey.shade100,
                            side: BorderSide(
                              color:
                                  _currentChipFilter == chip
                                      ? Colors.indigo.shade300
                                      : Colors.grey.shade300,
                            ),
                            labelStyle: TextStyle(
                              color:
                                  _currentChipFilter == chip
                                      ? Colors.indigo.shade800
                                      : Colors.black87,
                              fontWeight: FontWeight.w500,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                        ),
                      )
                      .toList(),
            ),
          ),

          const SizedBox(height: 16),

          // Hackathon List View
          Expanded(
            child: FutureBuilder<List<Hackathon>>(
              key: _futureBuilderKey,
              future: fetchHackathons(_currentFilter, source: source),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (snapshot.hasError) {
                  String errorMsg =
                      'Error loading hackathons: ${snapshot.error}';
                  if (snapshot.error.toString().contains('index')) {
                    errorMsg =
                        'Error loading hackathons: The query requires a composite index. Check console for details.';
                  }
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(
                            Icons.wifi_off,
                            size: 64,
                            color: Colors.orange,
                          ),
                          const SizedBox(height: 16),
                          Text(
                            errorMsg,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Colors.red.shade700,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 16),
                          ElevatedButton(
                            onPressed:
                                () => setState(() {
                                  _forceServerFetch = true;
                                  _futureBuilderKey = UniqueKey();
                                }),
                            child: const Text('Retry'),
                          ),
                        ],
                      ),
                    ),
                  );
                }

                final List<Hackathon> allHackathons = snapshot.data ?? [];

                if (_listAnimationController == null) {
                  _listAnimationController = AnimationController(
                    duration: const Duration(milliseconds: 500),
                    vsync: this,
                  );
                  _listAnimationController?.forward();
                }

                // Apply in-memory filtering (Search & Chip filters)
                final filteredList =
                    allHackathons.where((hackathon) {
                      final query = _searchController.text.toLowerCase();
                      final matchesSearch =
                          hackathon.title.toLowerCase().contains(query) ||
                          hackathon.organizer.toLowerCase().contains(query) ||
                          hackathon.theme.toLowerCase().contains(query);
                      final matchesChip =
                          _currentChipFilter == 'All' ||
                          hackathon.mode.toLowerCase() ==
                              _currentChipFilter.toLowerCase() ||
                          hackathon.difficulty.toLowerCase() ==
                              _currentChipFilter.toLowerCase();
                      return matchesSearch && matchesChip;
                    }).toList();

                if (filteredList.isEmpty) {
                  return Center(
                    child: Text(
                      'No ${(_currentFilter == 'Enrolled' ? 'enrolled' : '')} hackathons found that match your filters.',
                    ),
                  );
                }

                return ListView.builder(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16.0,
                    vertical: 8.0,
                  ),
                  itemCount: filteredList.length,
                  itemBuilder: (context, index) {
                    final animation = _listAnimationController;

                    if (animation == null) {
                      return HackathonCard(
                        hackathon: filteredList[index],
                        onEnroll: _handleEnroll,
                        onViewDetails: _navigateToHackathonDetails,
                      );
                    }

                    return FadeTransition(
                      opacity: Tween<double>(begin: 0.0, end: 1.0).animate(
                        CurvedAnimation(
                          parent: animation,
                          curve: Interval(
                            index * 0.1,
                            1.0,
                            curve: Curves.easeOut,
                          ),
                        ),
                      ),
                      child: HackathonCard(
                        hackathon: filteredList[index],
                        onEnroll: _handleEnroll,
                        onViewDetails: _navigateToHackathonDetails,
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _tabController.removeListener(_handleTabSelection);
    _tabController.dispose();
    _searchController.dispose();
    _listAnimationController?.dispose();
    super.dispose();
  }
}

// =========================================================================
// 6. HACKATHON CARD WIDGET
// =========================================================================

class HackathonCard extends StatelessWidget {
  final Hackathon hackathon;
  final Function(Hackathon) onEnroll;
  final Function(Hackathon) onViewDetails;

  const HackathonCard({
    super.key,
    required this.hackathon,
    required this.onEnroll,
    required this.onViewDetails,
  });

  @override
  Widget build(BuildContext context) {
    String dateFormat(DateTime date) => '${date.month}/${date.day}';
    final dateRange =
        '${dateFormat(hackathon.startDate)} - ${dateFormat(hackathon.endDate)}';

    final isUpcoming = hackathon.status.toLowerCase() == 'upcoming';
    final isOngoing = hackathon.status.toLowerCase() == 'ongoing';

    Widget primaryButton;
    if (hackathon.isRegistered) {
      primaryButton = _buildEnrollmentButton(
        text: 'Registered',
        icon: Icons.check_circle_outline,
        bgColor: Color(0xFFE5F0FF), // pastel blue
        fgColor: Color(0xFF375DE7), // indigo
        borderColor: Color(0xFF375DE7),
        onPressed: () => onEnroll(hackathon),
      );
    } else if (isUpcoming || isOngoing) {
      primaryButton = SizedBox(
        height: 38, // Optional: fixes button height for better appearance
        child: TextButton.icon(
          onPressed: () => onEnroll(hackathon),
          icon: Icon(Icons.group_add, color: Colors.white, size: 16),
          label: Text(
            'Enroll Now',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 13,
            ),
          ),
          style: TextButton.styleFrom(
            backgroundColor: Color.fromARGB(
              255,
              62,
              84,
              118,
            ), // <-- Your AppBar color
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            // No shadow, no parent container decoration
          ),
        ),
      );
    } else {
      primaryButton = const SizedBox.shrink();
    }

    // return Card(
    //   margin: const EdgeInsets.only(bottom: 16.0),
    //   elevation: 5,
    //   color: Color(0xFFF1F6FF), // pastel card background
    //   shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.0)),
    //   child: InkWell(
    //     onTap: () => onViewDetails(hackathon),
    //     borderRadius: BorderRadius.circular(15.0),
    //     child: Padding(
    //       padding: const EdgeInsets.all(16.0),
    //       child: Column(
    //         crossAxisAlignment: CrossAxisAlignment.start,
    //         children: [

    return Card(
      margin: const EdgeInsets.only(bottom: 16.0),
      elevation: 10, // Increased for stronger visibility
      color: Color(0xFFEFF4FF), // Enhanced pale blue, clearer than before
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15.0),
        side: BorderSide(
          color: Color(
            0xFF375DE7,
          ).withOpacity(0.12), // Subtle indigo border (optional)
          width: 2, // Change width for more/less separation
        ),
      ),
      child: InkWell(
        onTap: () => onViewDetails(hackathon),
        borderRadius: BorderRadius.circular(15.0),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top Row: Icon, Title, Featured
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Color(0xFFE5F0FF), // icon container background
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(
                      Icons.code,
                      size: 30,
                      color: Color(0xFF375DE7),
                    ), // indigo icon
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          hackathon.title,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF375DE7), // indigo
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        Text(
                          'by ${hackathon.organizer}',
                          style: TextStyle(
                            fontSize: 13,
                            color: Color(0xFF7A869A), // muted blue-gray
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (hackathon.isFeatured)
                    _buildTag(
                      'FEATURED',
                      Color(0xFFFFE066),
                      Color(0xFFCAA200),
                      isOutline: true,
                    ),
                ],
              ),

              const Divider(height: 24),

              // Prize and Enrollment Status Row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Prize Money
                  Row(
                    children: [
                      Icon(
                        Icons.emoji_events,
                        size: 16,
                        color: Color(0xFF10B981),
                      ), // green prize icon
                      const SizedBox(width: 4),
                      Text(
                        hackathon.prizeText,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF10B981), // custom green prize
                        ),
                      ),
                    ],
                  ),
                  // Enrollment Button
                  primaryButton,
                ],
              ),

              const SizedBox(height: 12),

              // Info & Tags Row
              Wrap(
                spacing: 12,
                runSpacing: 8,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.calendar_today,
                        size: 14,
                        color: Color(0xFF7A869A),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        dateRange,
                        style: const TextStyle(
                          fontSize: 13,
                          color: Color(0xFF7A869A),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.group, size: 14, color: Color(0xFF7A869A)),
                      const SizedBox(width: 4),
                      Text(
                        '${hackathon.registrationsCount} Participants',
                        style: const TextStyle(
                          fontSize: 13,
                          color: Color(0xFF7A869A),
                        ),
                      ),
                    ],
                  ),
                  _buildTag(
                    hackathon.mode,
                    Color(0xFFE5F0FF),
                    Color(0xFF375DE7),
                  ),
                  _buildTag(
                    hackathon.difficulty,
                    Color(0xFFE1CFFF),
                    Color(0xFF6C51BF),
                  ),
                  _buildTag(
                    hackathon.branch,
                    Color(0xFFCFFFE7),
                    Color(0xFF149765),
                  ),
                  if (hackathon.status.toLowerCase() == 'completed')
                    _buildTag(
                      'COMPLETED',
                      Color(0xFFD1FADF),
                      Color(0xFF2DBB7F),
                    ),

                  TextButton.icon(
                    onPressed: () => onViewDetails(hackathon),
                    icon: Icon(
                      Icons.info_outline,
                      size: 16,
                      color: Color(0xFF7A869A),
                    ),
                    label: Text(
                      'View More Details',
                      style: TextStyle(fontSize: 13, color: Color(0xFF7A869A)),
                    ),
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.zero,
                      minimumSize: const Size(0, 30),
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Helper function for the status tags
  Widget _buildTag(
    String text,
    Color bgColor,
    Color textColor, {
    bool isOutline = false,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(8),
        border: isOutline ? Border.all(color: textColor, width: 1) : null,
      ),
      child: Text(
        text.toUpperCase(),
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w700,
          color: textColor,
        ),
      ),
    );
  }

  // Helper function for the Enrollment Button
  Widget _buildEnrollmentButton({
    required String text,
    required IconData icon,
    required Color bgColor,
    required Color fgColor,
    required Color borderColor,
    required VoidCallback onPressed,
    bool isPrimary = false,
  }) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      icon: Icon(icon, size: 16, color: fgColor),
      label: Text(
        text,
        style: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.bold,
          color: fgColor,
        ),
      ),
      style: ElevatedButton.styleFrom(
        backgroundColor: bgColor,
        foregroundColor: fgColor,
        elevation: isPrimary ? 5 : 0,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
          side: BorderSide(color: borderColor, width: 1),
        ),
      ),
    );
  }
}
