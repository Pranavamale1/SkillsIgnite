// lib/controllers/chat_controller.dart

import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../models/chat.dart';

class ChatController extends ChangeNotifier {
  final Uuid _uuid = const Uuid();

  // Mock data for chat sessions
  final List<ChatSession> _sessions = [
    ChatSession(
      id: 's1',
      participantId: '1',
      participantName: 'Rahul Sharma',
      lastMessage: 'Sure, I\'m free next Tuesday afternoon.',
      lastActive: DateTime.now().subtract(const Duration(minutes: 5)),
      unreadCount: 1,
      appliedFor: 'Software Engineer',
    ),
    ChatSession(
      id: 's2',
      participantId: '2',
      participantName: 'Priya Patel',
      lastMessage: 'Thank you for the update!',
      lastActive: DateTime.now().subtract(const Duration(hours: 2)),
      unreadCount: 0,
      appliedFor: 'Frontend Developer',
    ),
  ];

  // Mock data for messages
  final Map<String, List<ChatMessage>> _messages = {
    's1': [
      ChatMessage(
        id: 'm1',
        sessionId: 's1',
        senderId: '1',
        text: 'Hello, I received your shortlisting notification.',
        timestamp: DateTime.now().subtract(const Duration(hours: 1)),
      ),
      ChatMessage(
        id: 'm2',
        sessionId: 's1',
        senderId: 'company',
        text:
            'Great! We would like to schedule an interview. Are you free next Tuesday?',
        timestamp: DateTime.now().subtract(const Duration(minutes: 15)),
      ),
      ChatMessage(
        id: 'm3',
        sessionId: 's1',
        senderId: '1',
        text: 'Sure, I\'m free next Tuesday afternoon.',
        timestamp: DateTime.now().subtract(const Duration(minutes: 5)),
      ),
    ],
  };

  List<ChatSession> get sessions => _sessions;

  List<ChatMessage> getMessagesForSession(String sessionId) {
    return _messages[sessionId] ?? [];
  }

  ChatSession? getSessionByApplicantId(String applicantId) {
    try {
      return _sessions.firstWhere((s) => s.participantId == applicantId);
    } catch (e) {
      return null;
    }
  }

  // Two-way chat logic: 'senderId' determines bubble side
  void sendMessage(String sessionId, String senderId, String text) {
    final newMessage = ChatMessage(
      id: _uuid.v4(),
      sessionId: sessionId,
      senderId: senderId,
      text: text,
      timestamp: DateTime.now(),
    );

    // Update messages map
    _messages.putIfAbsent(sessionId, () => []).add(newMessage);

    // Update session status (last message/time)
    final sessionIndex = _sessions.indexWhere((s) => s.id == sessionId);
    if (sessionIndex != -1) {
      _sessions[sessionIndex] = _sessions[sessionIndex].copyWith(
        lastMessage: text,
        lastActive: newMessage.timestamp,
        unreadCount: 0,
      );
      // Sort sessions by activity
      _sessions.sort((a, b) => b.lastActive.compareTo(a.lastActive));
    }
    notifyListeners();
  }

  // NOTE FOR STUDENT UI MERGE:
  // Your friend should use the 'sendMessage' method above.
  // Their ChatController instance should expose a method like this
  // to filter sessions relevant only to the logged-in student:
  /*
  List<ChatSession> getStudentSessions(String studentId) {
    // In a real application, this would fetch data based on the student's ID.
    return _sessions.where((s) => s.participantId == studentId).toList();
  }
  */
}
