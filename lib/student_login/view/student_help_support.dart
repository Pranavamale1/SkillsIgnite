import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:record/record.dart';
import 'package:audioplayers/audioplayers.dart';
import 'dart:io';
import 'dart:math';
import 'dart:async';

// Enum for voice recording state
enum RecordingState { initial, recording, stopped }

// ----------------------------------------------------
// APP THEME
// ----------------------------------------------------

class AppTheme {
  static const primaryColor = Color(0xFF152A4A);
  static const secondaryColor = Color(0xFF3B82F6);
  static const backgroundColor = Color(0xFFF7F9FC);
  static const tertiaryColor = Color(0xFFE5E7EB);

  static const successGradient = [Color(0xFF10B981), Color(0xFF06D6A0)];
  static const errorGradient = [Color(0xFFEF4444), Color(0xFFF97316)];
}

// ----------------------------------------------------
// 🎯 SUPPORT TICKET SERVICE (Tier 2: Send Report)
// ----------------------------------------------------

class SupportService {
  final CollectionReference<Map<String, dynamic>> _ticketsCollection =
      FirebaseFirestore.instance.collection('support_tickets');

  Future<void> submitTicket({
    required String subject,
    required String description,
    required String studentId,
    required String studentName,
    String? studentEmail,
  }) async {
    final docRef = _ticketsCollection.doc(studentId);

    await docRef.set({
      'studentId': studentId,
      'studentEmail': studentEmail ?? 'N/A',
      'subject': subject,
      'description': description,
      'status': 'Open',
      'timestamp': Timestamp.now(),
      'lastUpdated': Timestamp.now(),
      'studentName': studentName,
    }, SetOptions(merge: true));
  }
}

final SupportService supportService = SupportService();

// ----------------------------------------------------
// 🎯 SUPPORT CHAT SERVICE (Tier 3: Live Chat)
// ----------------------------------------------------

class SupportChatService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseStorage _storage = FirebaseStorage.instance;

  DocumentReference _getThreadRef(String studentId) {
    return _firestore.collection('support_tickets').doc(studentId);
  }

  Stream<QuerySnapshot<Map<String, dynamic>>> getMessagesStream(
    String studentId,
  ) {
    return _getThreadRef(
      studentId,
    ).collection('messages').orderBy('timestamp', descending: true).snapshots();
  }

  Future<void> sendMessage({
    required String studentId,
    required String senderName,
    String? text,
    String? imageUrl,
    String? audioUrl,
    required bool isStudent,
  }) async {
    if (text?.trim().isEmpty == true && imageUrl == null && audioUrl == null)
      return;

    final threadRef = _getThreadRef(studentId);
    final now = Timestamp.now();
    final messageContent =
        text ?? (imageUrl != null ? 'Image Attachment' : 'Voice Message');

    await threadRef.set({
      'lastUpdated': now,
      'lastMessage': messageContent,
      'status': 'Active',
    }, SetOptions(merge: true));

    await threadRef.collection('messages').add({
      'sender': senderName,
      'content': text,
      'imageUrl': imageUrl,
      'audioUrl': audioUrl,
      'timestamp': now,
      'isStudent': isStudent,
      'status': 1,
    });
  }

  Future<String> uploadImage(File imageFile, String studentId) async {
    final fileName =
        '${DateTime.now().millisecondsSinceEpoch}_${imageFile.path.split('/').last}';
    final storageRef = _storage.ref().child(
      'support_attachments/$studentId/$fileName',
    );

    final uploadTask = storageRef.putFile(imageFile);
    final snapshot = await uploadTask;
    final downloadUrl = await snapshot.ref.getDownloadURL();

    return downloadUrl;
  }

  Future<String> uploadAudio(File audioFile, String studentId) async {
    final fileName = '${DateTime.now().millisecondsSinceEpoch}_voice.m4a';
    final storageRef = _storage.ref().child(
      'support_audio/$studentId/$fileName',
    );

    final uploadTask = storageRef.putFile(audioFile);
    final snapshot = await uploadTask;
    final downloadUrl = await snapshot.ref.getDownloadURL();

    return downloadUrl;
  }
}

final SupportChatService supportChatService = SupportChatService();

// ----------------------------------------------------
// 1. SUPPORT PAGE (Tiered Structure UI)
// ----------------------------------------------------

class SupportPage extends StatefulWidget {
  const SupportPage({super.key});

  @override
  State<SupportPage> createState() => _SupportPageState();
}

class _SupportPageState extends State<SupportPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _subjectController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();

  String _currentStudentId = '';
  String _currentStudentEmail = '';
  String _currentStudentName = 'Authenticated User';

  final Map<String, Map<String, dynamic>> _commonIssues = {
    'Login/Auth Error': {
      'icon': Icons.lock_outline,
      'color': const Color(0xFFF97316),
      'solution':
          'Solution: Please try clearing your browser cache or re-installing the app. Ensure you are using the email registered with the university.',
    },
    'Data Not Refreshing': {
      'icon': Icons.refresh_sharp,
      'color': const Color(0xFF10B981),
      'solution':
          'Solution: Swipe down on the main list pages to manually refresh data. If the problem persists, check your network connection.',
    },
    'Interface Lagging': {
      'icon': Icons.speed,
      'color': const Color(0xFF3B82F6),
      'solution':
          'Solution: Close all background apps on your device. If using a desktop, try restarting your browser or application client.',
    },
  };

  @override
  void initState() {
    super.initState();
    _initializeUser();
  }

  void _initializeUser() {
    final user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      setState(() {
        _currentStudentId = user.uid;
        _currentStudentEmail = user.email ?? 'N/A';
        _currentStudentName =
            user.displayName ?? user.email?.split('@').first ?? 'Student';
      });
    } else {
      _currentStudentId = 'ANON-UNAUTH';
      _currentStudentEmail = 'Requires Login';
      _currentStudentName = 'Guest';
    }
  }

  @override
  void dispose() {
    _subjectController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  void _showCommonIssueDialog(String title, String content) {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            title: Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: AppTheme.primaryColor,
              ),
            ),
            content: Text(content),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text(
                  'Close',
                  style: TextStyle(color: AppTheme.secondaryColor),
                ),
              ),
            ],
          ),
    );
  }

  void _submitProblem() async {
    if (_currentStudentId == 'ANON-UNAUTH' || _currentStudentId.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Error: You must be logged in to submit a report.'),
          backgroundColor: Color(0xFFEF4444),
        ),
      );
      return;
    }

    if (_formKey.currentState?.validate() ?? false) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Submitting report... Starting Tier 3 Chat.'),
          backgroundColor: AppTheme.secondaryColor,
        ),
      );

      try {
        final subject = _subjectController.text;
        final description = _descriptionController.text;

        await supportService.submitTicket(
          subject: subject,
          description: description,
          studentId: _currentStudentId,
          studentEmail: _currentStudentEmail,
          studentName: _currentStudentName,
        );

        await supportChatService.sendMessage(
          studentId: _currentStudentId,
          senderName: _currentStudentName,
          text: 'Report: $subject\n\n$description',
          isStudent: true,
        );

        if (!mounted) return;

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder:
                (context) => AdminChatPage(
                  studentId: _currentStudentId,
                  studentName: _currentStudentName,
                ),
          ),
        );
      } catch (e) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to submit report or start chat: $e'),
            backgroundColor: const Color(0xFFEF4444),
          ),
        );
      }
    }
  }

  Widget _buildIssueCard(String title, Map<String, dynamic> data) {
    return InkWell(
      onTap: () => _showCommonIssueDialog(title, data['solution']),
      borderRadius: BorderRadius.circular(15),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
              color: (data['color'] as Color).withOpacity(0.1),
              spreadRadius: 1,
              blurRadius: 5,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(data['icon'], color: data['color'], size: 30),
            const SizedBox(height: 8),
            Text(
              title,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 14,
                color: AppTheme.primaryColor,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFormField(
    TextEditingController controller,
    String label, {
    int maxLines = 1,
    required String? Function(String?) validator,
  }) {
    const OutlineInputBorder baseBorder = OutlineInputBorder(
      borderRadius: BorderRadius.all(Radius.circular(10.0)),
      borderSide: BorderSide(color: Colors.grey, width: 1.0),
    );

    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: AppTheme.primaryColor),
        fillColor: Colors.white,
        filled: true,
        border: baseBorder,
        enabledBorder: baseBorder,
        focusedBorder: const OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(10.0)),
          borderSide: BorderSide(color: AppTheme.secondaryColor, width: 2.0),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 12,
        ),
      ),
      validator: validator,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        title: const Text('Help & Support'),
        backgroundColor: Colors.white,
        foregroundColor: AppTheme.primaryColor,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Tier 1: Quick Solutions',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w800,
                color: AppTheme.primaryColor,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'Tap below for immediate self-service answers to common problems.',
              style: TextStyle(color: Colors.grey, fontSize: 14),
            ),
            const SizedBox(height: 15),

            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 0.8,
              ),
              itemCount: _commonIssues.length,
              itemBuilder: (context, index) {
                final entry = _commonIssues.entries.elementAt(index);
                return _buildIssueCard(entry.key, entry.value);
              },
            ),

            const SizedBox(height: 40),

            const Text(
              'Tier 2: Send Report',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w800,
                color: AppTheme.primaryColor,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'Fill out this form to submit a report for unique or complex issues. This will open the chat immediately.',
              style: TextStyle(color: Colors.grey, fontSize: 14),
            ),
            const SizedBox(height: 15),

            Form(
              key: _formKey,
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.1),
                      spreadRadius: 1,
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    // User Info Display
                    ListTile(
                      leading: const CircleAvatar(
                        backgroundColor: AppTheme.secondaryColor,
                        child: Icon(Icons.person_rounded, color: Colors.white),
                      ),
                      title: Text(
                        _currentStudentName,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Text(_currentStudentEmail),
                      contentPadding: EdgeInsets.zero,
                    ),
                    const Divider(height: 20),

                    _buildFormField(
                      _subjectController,
                      'Subject / Issue Summary',
                      validator:
                          (value) =>
                              (_currentStudentId.isEmpty ||
                                      _currentStudentId == 'ANON-UNAUTH')
                                  ? 'Please login to submit a report.'
                                  : (value == null || value.isEmpty)
                                  ? 'Please enter a subject.'
                                  : null,
                    ),
                    const SizedBox(height: 16),

                    _buildFormField(
                      _descriptionController,
                      'Initial Problem Description (Be detailed)',
                      maxLines: 5,
                      validator:
                          (value) =>
                              (value == null || value.isEmpty)
                                  ? 'Please describe the problem in detail.'
                                  : null,
                    ),
                    const SizedBox(height: 24),

                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: _submitProblem,
                        icon: const Icon(
                          Icons.send_rounded,
                          color: Colors.white,
                        ),
                        label: const Text(
                          'Send Report & Open Chat',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppTheme.secondaryColor,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          elevation: 5,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 40),

            const Text(
              'Tier 3: Live Chat Support',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w800,
                color: AppTheme.primaryColor,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'This conversation starts immediately after your report is successfully sent above.',
              style: TextStyle(color: Colors.grey, fontSize: 14),
            ),
            const SizedBox(height: 15),

            // Link to return to an open chat
            TextButton.icon(
              onPressed: () {
                if (_currentStudentId.isNotEmpty &&
                    _currentStudentId != 'ANON-UNAUTH') {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder:
                          (context) => AdminChatPage(
                            studentId: _currentStudentId,
                            studentName: _currentStudentName,
                          ),
                    ),
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Please login and submit a report first.'),
                      duration: Duration(seconds: 2),
                    ),
                  );
                }
              },
              icon: const Icon(
                Icons.message_rounded,
                color: AppTheme.primaryColor,
              ),
              label: const Text(
                'Go to Ongoing Chat',
                style: TextStyle(
                  color: AppTheme.primaryColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ----------------------------------------------------
// 2. LIVE CHAT SCREEN (AdminChatPage) - (Recording Fixes)
// ----------------------------------------------------

class AdminChatPage extends StatefulWidget {
  final String studentId;
  final String studentName;
  const AdminChatPage({
    super.key,
    required this.studentId,
    required this.studentName,
  });
  @override
  State<AdminChatPage> createState() => _AdminChatPageState();
}

class _AdminChatPageState extends State<AdminChatPage> {
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final ImagePicker _picker = ImagePicker();

  final AudioRecorder _audioRecorder = AudioRecorder();
  final AudioPlayer _audioPlayer = AudioPlayer();
  RecordingState _recordingState = RecordingState.initial;
  String? _audioFilePath;
  String? _currentlyPlayingUrl;

  static const String _adminSenderName = 'Admin';

  @override
  void initState() {
    super.initState();
    _messageController.addListener(() {
      // Only call setState if the widget is not recording to avoid conflict
      if (_recordingState != RecordingState.recording) {
        setState(() {});
      }
    });
  }

  @override
  Future<void> dispose() async {
    _messageController.dispose();
    _scrollController.dispose();
    // Safely stop and dispose audio resources
    if (await _audioRecorder.isRecording()) {
      _audioRecorder.stop();
    }
    _audioRecorder.dispose();
    _audioPlayer.dispose();
    super.dispose();
  }

  // --- Image Handling ---
  void _pickAndSendImage() async {
    final XFile? xFile = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 70,
    );

    if (xFile != null) {
      final File imageFile = File(xFile.path);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Uploading image...'),
          duration: Duration(seconds: 5),
        ),
      );

      try {
        final imageUrl = await supportChatService.uploadImage(
          imageFile,
          widget.studentId,
        );

        await supportChatService.sendMessage(
          studentId: widget.studentId,
          senderName: widget.studentName,
          text:
              _messageController.text.trim().isNotEmpty
                  ? _messageController.text.trim()
                  : null,
          imageUrl: imageUrl,
          isStudent: true,
        );

        _messageController.clear();
        ScaffoldMessenger.of(context).hideCurrentSnackBar();
        _scrollToBottom();
      } catch (e) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to upload image: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  // --- Audio Recording Methods (FIXES APPLIED HERE) ---
  void _startRecording() async {
    try {
      if (await _audioRecorder.hasPermission()) {
        final tempDir = await getTemporaryDirectory();
        // Use a unique name to ensure no file access conflicts
        _audioFilePath =
            '${tempDir.path}/voice_message_${DateTime.now().millisecondsSinceEpoch}.m4a';

        // FIX: Corrected the RecordConfig call based on the package changes.
        await _audioRecorder.start(
          const RecordConfig(
            encoder: AudioEncoder.aacLc,
            sampleRate: 44100,
          ), // Specify SampleRate for compatibility
          path: _audioFilePath!,
        );

        setState(() => _recordingState = RecordingState.recording);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Microphone permission required for voice notes.'),
          ),
        );
      }
    } catch (e) {
      print('Error starting recording: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Failed to start recording. Check permissions. Error: $e',
          ),
          backgroundColor: Colors.red,
        ),
      );
      if (mounted) setState(() => _recordingState = RecordingState.initial);
    }
  }

  void _stopRecordingAndSend() async {
    String? path;
    try {
      path = await _audioRecorder.stop();
    } catch (e) {
      print("Error stopping recorder: $e");
    }

    // Reset state before sending to allow new interaction
    if (mounted) setState(() => _recordingState = RecordingState.initial);

    if (path != null && path == _audioFilePath) {
      final audioFile = File(path);
      if (await audioFile.exists()) {
        await _sendAudio(audioFile);
      }
    }
    _audioFilePath = null;
  }

  Future<void> _sendAudio(File audioFile) async {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Uploading voice message...'),
        duration: Duration(seconds: 5),
      ),
    );

    try {
      final audioUrl = await supportChatService.uploadAudio(
        audioFile,
        widget.studentId,
      );

      await supportChatService.sendMessage(
        studentId: widget.studentId,
        senderName: widget.studentName,
        audioUrl: audioUrl,
        isStudent: true,
      );

      ScaffoldMessenger.of(context).hideCurrentSnackBar();
      _scrollToBottom();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Failed to upload audio: $e'),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      // Clean up the local file after sending/failing
      if (await audioFile.exists()) {
        audioFile.delete();
      }
    }
  }

  void _playPauseAudio(String audioUrl) async {
    if (_currentlyPlayingUrl == audioUrl) {
      await _audioPlayer.pause();
      setState(() => _currentlyPlayingUrl = null);
    } else {
      if (_currentlyPlayingUrl != null) {
        await _audioPlayer.stop();
      }

      try {
        await _audioPlayer.play(DeviceFileSource(audioUrl));
        setState(() => _currentlyPlayingUrl = audioUrl);

        _audioPlayer.onPlayerComplete.listen((event) {
          setState(() => _currentlyPlayingUrl = null);
        });
      } catch (e) {
        print('Error during audio playback: $e');
      }
    }
  }

  // --- General Methods ---
  void _scrollToBottom() {
    Future.delayed(const Duration(milliseconds: 50), () {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.minScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  void _sendMessage() async {
    if (_messageController.text.trim().isEmpty) return;
    final text = _messageController.text.trim();
    _messageController.clear();

    _scrollToBottom();

    try {
      await supportChatService.sendMessage(
        studentId: widget.studentId,
        senderName: widget.studentName,
        text: text,
        isStudent: true,
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Failed to send message.'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  Widget _buildMessageInput() {
    final bool isInputEmpty = _messageController.text.trim().isEmpty;
    final bool isRecording = _recordingState == RecordingState.recording;

    return Card(
      margin: EdgeInsets.zero,
      elevation: 5,
      shape: const RoundedRectangleBorder(),
      child: Padding(
        padding: EdgeInsets.only(
          left: 8,
          right: 8,
          top: 8,
          bottom: MediaQuery.of(context).padding.bottom + 8,
        ),
        child: Row(
          children: [
            // Attachment Icon (visible when not recording)
            if (!isRecording)
              IconButton(
                icon: const Icon(
                  Icons.attachment_rounded,
                  color: AppTheme.primaryColor,
                ),
                onPressed: _pickAndSendImage,
              ),

            // Text Input / Recording Indicator
            Expanded(
              child:
                  isRecording
                      ? Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                        decoration: BoxDecoration(
                          color: AppTheme.tertiaryColor.withOpacity(0.5),
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.mic, color: Colors.red),
                            const SizedBox(width: 8),
                            Text(
                              'Recording...',
                              style: TextStyle(
                                color: Colors.red.shade700,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      )
                      : TextField(
                        controller: _messageController,
                        decoration: InputDecoration(
                          hintText: "Type message or hold mic to record...",
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(30),
                            borderSide: const BorderSide(
                              color: Colors.grey,
                              width: 0.5,
                            ),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(30),
                            borderSide: const BorderSide(
                              color: Colors.grey,
                              width: 0.5,
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(30),
                            borderSide: const BorderSide(
                              color: AppTheme.secondaryColor,
                              width: 1.5,
                            ),
                          ),
                          filled: true,
                          fillColor: Colors.white,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 12,
                          ),
                        ),
                        onSubmitted: (_) => _sendMessage(),
                      ),
            ),
            const SizedBox(width: 8),

            // Send Button / Mic Button
            GestureDetector(
              onLongPress:
                  isInputEmpty && !isRecording ? _startRecording : null,
              onLongPressUp: isRecording ? _stopRecordingAndSend : null,
              onTap: isInputEmpty ? null : _sendMessage,
              child: CircleAvatar(
                backgroundColor:
                    isInputEmpty
                        ? AppTheme.tertiaryColor
                        : AppTheme.secondaryColor,
                radius: 24,
                child:
                    isInputEmpty && !isRecording
                        ? const Icon(Icons.mic, color: AppTheme.primaryColor)
                        : isRecording
                        ? const Icon(Icons.stop, color: Colors.white)
                        : const Icon(Icons.send_rounded, color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --- Message Bubble Widgets ---

  Widget _buildTickStatus(int status) {
    if (status >= 1) {
      return Padding(
        padding: const EdgeInsets.only(left: 6, bottom: 0),
        child: Icon(
          Icons.done_all,
          size: 14,
          color: status == 2 ? AppTheme.secondaryColor : Colors.white70,
        ),
      );
    }
    return const SizedBox.shrink();
  }

  Widget _buildAdminAvatar() {
    return const CircleAvatar(
      radius: 16,
      backgroundColor: AppTheme.primaryColor,
      child: Text(
        'A',
        style: TextStyle(
          color: Colors.white,
          fontSize: 12,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildAudioBubble(String audioUrl, bool isStudentMessage) {
    final isPlaying = _currentlyPlayingUrl == audioUrl;
    final color = isStudentMessage ? Colors.white : AppTheme.primaryColor;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          icon: Icon(
            isPlaying ? Icons.pause_circle_filled : Icons.play_circle_fill,
            color: color,
            size: 30,
          ),
          onPressed: () => _playPauseAudio(audioUrl),
        ),
        Text('Voice Message', style: TextStyle(color: color, fontSize: 15)),
      ],
    );
  }

  Widget _buildMessageBubble(
    String text,
    String? imageUrl,
    String? audioUrl,
    bool isStudentMessage,
    int messageStatus,
  ) {
    final messageContent = Container(
      constraints: BoxConstraints(
        maxWidth: MediaQuery.of(context).size.width * 0.7,
      ),
      margin: const EdgeInsets.symmetric(vertical: 4),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color:
            isStudentMessage ? AppTheme.secondaryColor : AppTheme.tertiaryColor,
        borderRadius: BorderRadius.only(
          topLeft: const Radius.circular(18),
          topRight: const Radius.circular(18),
          bottomLeft: Radius.circular(isStudentMessage ? 18 : 4),
          bottomRight: Radius.circular(isStudentMessage ? 4 : 18),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image Display
          if (imageUrl != null)
            Padding(
              padding: const EdgeInsets.only(bottom: 8.0),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(
                  imageUrl,
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) return child;
                    return Container(
                      width: 150,
                      height: 100,
                      color: Colors.grey.shade200,
                      child: Center(
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: AppTheme.primaryColor,
                        ),
                      ),
                    );
                  },
                  errorBuilder:
                      (context, error, stackTrace) => const Text(
                        'Image failed to load.',
                        style: TextStyle(color: Colors.red),
                      ),
                  fit: BoxFit.cover,
                ),
              ),
            ),

          // Audio Display
          if (audioUrl != null) _buildAudioBubble(audioUrl, isStudentMessage),

          // Text Content
          if (text.isNotEmpty)
            Text(
              text,
              style: TextStyle(
                color: isStudentMessage ? Colors.white : Colors.black87,
                fontSize: 15,
              ),
            ),

          // Tick Status Row (only for student's message)
          if (isStudentMessage)
            Align(
              alignment: Alignment.centerRight,
              child: _buildTickStatus(messageStatus),
            ),
        ],
      ),
    );

    const double avatarOffset = 40.0;

    if (isStudentMessage) {
      return Align(
        alignment: Alignment.centerRight,
        child: Padding(
          padding: const EdgeInsets.only(right: 18.0, left: avatarOffset + 40),
          child: messageContent,
        ),
      );
    }

    // Admin message with avatar
    return Padding(
      padding: const EdgeInsets.only(
        left: 18.0,
        right: avatarOffset + 40,
        bottom: 8,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          _buildAdminAvatar(),
          const SizedBox(width: 8),
          messageContent,
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        title: Text(
          widget.studentName,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: false,
        backgroundColor: AppTheme.primaryColor,
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(icon: const Icon(Icons.more_vert), onPressed: () {}),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
              stream: supportChatService.getMessagesStream(widget.studentId),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (snapshot.hasError) {
                  return Center(
                    child: Text('Error loading chat: ${snapshot.error}'),
                  );
                }

                final messages = snapshot.data?.docs ?? [];

                if (messages.isEmpty) {
                  return Center(
                    child: Container(
                      padding: const EdgeInsets.all(24.0),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.9),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: const Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.chat_bubble_outline,
                            size: 40,
                            color: AppTheme.primaryColor,
                          ),
                          SizedBox(height: 10),
                          Text(
                            'Conversation started. Waiting for admin response...',
                            textAlign: TextAlign.center,
                            style: TextStyle(color: Colors.grey),
                          ),
                        ],
                      ),
                    ),
                  );
                }

                final bool adminHasReplied =
                    messages.isNotEmpty &&
                    (messages.first.data()['sender'] == _adminSenderName);

                return ListView.builder(
                  controller: _scrollController,
                  reverse: true,
                  padding: const EdgeInsets.only(top: 10, bottom: 10),
                  itemCount: messages.length,
                  itemBuilder: (context, index) {
                    final messageData = messages[index].data();

                    final sender = messageData['sender'] as String? ?? '';
                    final text = messageData['content'] as String? ?? '';
                    final imageUrl = messageData['imageUrl'] as String?;
                    final audioUrl = messageData['audioUrl'] as String?;

                    final isStudentMessage =
                        (sender == widget.studentName ||
                            sender.toLowerCase() !=
                                _adminSenderName.toLowerCase());

                    int status = 1;
                    if (isStudentMessage) {
                      if (adminHasReplied || index > 2) {
                        status = 2;
                      } else {
                        status = 1;
                      }
                    } else {
                      status = 0;
                    }

                    return _buildMessageBubble(
                      text,
                      imageUrl,
                      audioUrl,
                      isStudentMessage,
                      status,
                    );
                  },
                );
              },
            ),
          ),
          _buildMessageInput(),
        ],
      ),
    );
  }
}

// ----------------------------------------------------
// 3. AUTHENTICATION WRAPPER (Entry Point)
// ----------------------------------------------------

class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        final user = snapshot.data;

        if (user == null) {
          return const Scaffold(
            body: Center(
              child: Padding(
                padding: EdgeInsets.all(32.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.lock_outline,
                      size: 60,
                      color: AppTheme.primaryColor,
                    ),
                    SizedBox(height: 16),
                    Text(
                      'Access Denied: Please log in.',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'You must be an authenticated user to access the support portal.',
                    ),
                  ],
                ),
              ),
            ),
          );
        } else {
          return const SupportPage();
        }
      },
    );
  }
}

// ----------------------------------------------------
// MAIN APPLICATION
// ----------------------------------------------------

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    await Firebase.initializeApp();
  } catch (e) {
    print('Firebase initialization error: $e');
  }

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Support Portal',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: AppTheme.primaryColor,
        colorScheme: ColorScheme.fromSwatch(
          primarySwatch: MaterialColor(
            AppTheme.primaryColor.value,
            const <int, Color>{
              50: Color(0xFFE3E5E8),
              500: AppTheme.primaryColor,
              900: Color(0xFF071227),
            },
          ),
        ).copyWith(secondary: AppTheme.secondaryColor),
        scaffoldBackgroundColor: AppTheme.backgroundColor,
        appBarTheme: const AppBarTheme(
          backgroundColor: AppTheme.primaryColor,
          foregroundColor: Colors.white,
        ),
      ),
      home: const AuthWrapper(),
    );
  }
}
