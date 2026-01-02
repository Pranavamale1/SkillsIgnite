// lib/models/chat.dart

class ChatSession {
  final String id;
  final String participantId;
  final String participantName;
  final String lastMessage;
  final DateTime lastActive;
  final int unreadCount;
  final String appliedFor;

  ChatSession({
    required this.id,
    required this.participantId,
    required this.participantName,
    required this.lastMessage,
    required this.lastActive,
    this.unreadCount = 0,
    required this.appliedFor,
  });

  ChatSession copyWith({
    String? lastMessage,
    DateTime? lastActive,
    int? unreadCount,
  }) {
    return ChatSession(
      id: id,
      participantId: participantId,
      participantName: participantName,
      lastMessage: lastMessage ?? this.lastMessage,
      lastActive: lastActive ?? this.lastActive,
      unreadCount: unreadCount ?? this.unreadCount,
      appliedFor: appliedFor,
    );
  }
}

class ChatMessage {
  final String id;
  final String sessionId;
  final String senderId; // 'company' or student's applicantId
  final String text;
  final DateTime timestamp;
  final bool isRead;

  ChatMessage({
    required this.id,
    required this.sessionId,
    required this.senderId,
    required this.text,
    required this.timestamp,
    this.isRead = false,
  });
}
