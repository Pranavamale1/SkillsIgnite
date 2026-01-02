// lib/views/screens/chat/chat_detail_screen.dart

import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../../../controllers/chat_controller.dart';
import '../../../theme/app_theme.dart';
import '../../widgets/top_app_bar.dart';

class ChatDetailScreen extends StatefulWidget {
  final String sessionId;
  final String applicantName;

  const ChatDetailScreen({
    super.key,
    required this.sessionId,
    required this.applicantName,
  });

  @override
  State<ChatDetailScreen> createState() => _ChatDetailScreenState();
}

class _ChatDetailScreenState extends State<ChatDetailScreen> {
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  // MERGE POINT 1: Dynamic Sender ID
  // This ID must be set dynamically based on the logged-in user type (Company or Student).
  final String _currentUserId = 'company'; // Placeholder for Company ID

  @override
  void initState() {
    super.initState();
    // Scroll to the bottom when messages load
    WidgetsBinding.instance.addPostFrameCallback((_) => _scrollToBottom());
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToBottom() {
    if (_scrollController.hasClients) {
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
  }

  void _handleSend() {
    final text = _messageController.text.trim();
    if (text.isNotEmpty) {
      final chatController = Provider.of<ChatController>(
        context,
        listen: false,
      );

      // MERGE POINT 2: Sender Identification
      // The sender ID passed here determines which side the bubble appears on.
      chatController.sendMessage(widget.sessionId, _currentUserId, text);

      _messageController.clear();
      _scrollToBottom();
    }
  }

  @override
  Widget build(BuildContext context) {
    final chatController = Provider.of<ChatController>(context);
    final messages = chatController.getMessagesForSession(widget.sessionId);

    // Auto-scroll when messages update
    WidgetsBinding.instance.addPostFrameCallback((_) => _scrollToBottom());

    return Scaffold(
      appBar: TopAppBar(
        centerTitle: true,
        title: widget.applicantName,
        onBackPressed: () => Navigator.pop(context), backgroundColor: const Color.fromARGB(255, 21, 58, 105), titleColor: Colors.white, iconColor: Colors.white,
      ),
      body: Column(
        children: [
          // Message List
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.all(16),
              itemCount: messages.length,
              itemBuilder: (context, index) {
                final message = messages[index];

                // MERGE POINT 3: Bubble Side Check
                // If the message sender ID matches the currently logged-in user ID, it's the sender's bubble (right side).
                final isCurrentUser = message.senderId == _currentUserId;

                return _MessageBubble(
                  message: message,
                  isCompany: isCurrentUser,
                );
              },
            ),
          ),

          // Input Area
          Container(
            padding: const EdgeInsets.only(
              left: 16,
              right: 16,
              top: 8,
              bottom: 8,
            ),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border(top: BorderSide(color: AppTheme.borderColor)),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      color: AppTheme.mutedColor,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: TextField(
                      controller: _messageController,
                      decoration: const InputDecoration(
                        hintText: 'Type your message...',
                        border: InputBorder.none,
                      ),
                      onSubmitted: (_) => _handleSend(),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                // Send Button (Gradient)
                Container(
                  decoration: BoxDecoration(
                    gradient: AppTheme.purpleTealGradient,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: IconButton(
                    icon: const Icon(LucideIcons.send, color: Colors.white),
                    onPressed: _handleSend,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MessageBubble extends StatelessWidget {
  final dynamic message;
  final bool
  isCompany; // Indicates if the bubble is from the local user (Company)

  const _MessageBubble({required this.message, required this.isCompany});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    // Bubble color and alignment logic
    final alignment = isCompany ? Alignment.centerRight : Alignment.centerLeft;
    final textColor = isCompany
        ? Colors.white
        : theme.textTheme.bodyMedium!.color;

    // Gradient is used only for the local user's (Company's) bubble
    final bubbleDecoration = BoxDecoration(
      color: isCompany ? null : AppTheme.mutedColor,
      gradient: isCompany ? AppTheme.purpleTealGradient : null,
      borderRadius: BorderRadius.only(
        topLeft: const Radius.circular(16),
        topRight: const Radius.circular(16),
        bottomLeft: isCompany
            ? const Radius.circular(16)
            : const Radius.circular(4),
        bottomRight: isCompany
            ? const Radius.circular(4)
            : const Radius.circular(16),
      ),
    );

    return Align(
      alignment: alignment,
      child: Container(
        margin: const EdgeInsets.only(top: 8, bottom: 8),
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.75,
        ),
        decoration: bubbleDecoration,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                message.text,
                style: theme.textTheme.bodyMedium!.copyWith(color: textColor),
              ),
              const SizedBox(height: 4),
              Text(
                DateFormat('h:mm a').format(message.timestamp),
                style: theme.textTheme.bodySmall!.copyWith(
                  color: isCompany
                      ? Colors.white.withOpacity(0.7)
                      : AppTheme.mutedForeground,
                  fontSize: 10,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
