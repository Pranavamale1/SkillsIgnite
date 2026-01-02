import 'package:flutter/material.dart';
import '../models/fitness_models.dart';

class ChatbotPage extends StatefulWidget {
  const ChatbotPage({super.key});

  @override
  State<ChatbotPage> createState() => _ChatbotPageState();
}

class _ChatbotPageState extends State<ChatbotPage> {
  final TextEditingController _controller = TextEditingController();
  final List<ChatMessage> _messages = [];
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _sendWelcomeMessage();
  }

  @override
  void dispose() {
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _sendWelcomeMessage() {
    setState(() {
      _messages.add(
        ChatMessage(
          text:
              "Hi! I'm your AI fitness coach. I can see you've walked 8,245 steps today - great progress! How can I help you stay active and healthy?",
          isUser: false,
          timestamp: DateTime.now(),
        ),
      );
    });
  }

  void _sendMessage() {
    if (_controller.text.trim().isEmpty) return;

    final userMessage = _controller.text.trim();
    _controller.clear();

    setState(() {
      _messages.add(
        ChatMessage(text: userMessage, isUser: true, timestamp: DateTime.now()),
      );
    });

    // Scroll to bottom
    Future.delayed(const Duration(milliseconds: 100), () {
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    });

    // Show typing indicator
    setState(() {
      _messages.add(
        ChatMessage(
          text: '...',
          isUser: false,
          timestamp: DateTime.now(),
          isTyping: true,
        ),
      );
    });

    // Simulate AI response
    Future.delayed(const Duration(seconds: 2), () {
      setState(() {
        _messages.removeLast(); // Remove typing indicator
        _messages.add(
          ChatMessage(
            text: _getAIResponse(userMessage),
            isUser: false,
            timestamp: DateTime.now(),
          ),
        );
      });

      // Scroll to bottom
      Future.delayed(const Duration(milliseconds: 100), () {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      });
    });
  }

  String _getAIResponse(String message) {
    final lowerMessage = message.toLowerCase();

    if (lowerMessage.contains('workout') || lowerMessage.contains('exercise')) {
      return "Based on your activity level, I recommend a 15-minute study break workout: 10 squats, 10 push-ups, and 30-second plank. Want me to guide you through it?";
    } else if (lowerMessage.contains('sleep')) {
      return "Your sleep quality has been 72/100 this week. Try going to bed 30 minutes earlier and avoid screens before bedtime. Would you like sleep tracking tips?";
    } else if (lowerMessage.contains('water') ||
        lowerMessage.contains('hydration')) {
      return "You've had 1,650ml of water today. You need 350ml more to hit your 2L goal. I'll remind you in 30 minutes!";
    } else if (lowerMessage.contains('stress')) {
      return "I noticed your heart rate variability suggests mild stress. Try a 5-minute breathing exercise or take a short walk outside. Want me to guide you?";
    } else if (lowerMessage.contains('challenge')) {
      return "You're ranked #3 in the 10K Steps Challenge! You're only 2,179 steps away from today's goal. Keep going!";
    } else {
      return "That's a great question! Based on your data - 8,245 steps, 312 calories burned, and 6.2km distance today - you're on track. Keep up the great work! What specific area would you like to focus on?";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('AI Fitness Coach'),
        // backgroundColor: const Color(0xFF6C5CE7),
        backgroundColor: Color(0xFF163968),
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.all(16),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                return _buildMessageBubble(_messages[index]);
              },
            ),
          ),
          _buildInputField(),
        ],
      ),
    );
  }

  Widget _buildMessageBubble(ChatMessage message) {
    return Align(
      alignment: message.isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: message.isUser ? const Color(0xFF6C5CE7) : Colors.grey[200],
          borderRadius: BorderRadius.circular(20),
        ),
        constraints: const BoxConstraints(maxWidth: 280),
        child:
            message.isTyping
                ? const SizedBox(
                  width: 40,
                  child: Text('...', style: TextStyle(fontSize: 20)),
                )
                : Text(
                  message.text,
                  style: TextStyle(
                    color: message.isUser ? Colors.white : Colors.black87,
                  ),
                ),
      ),
    );
  }

  Widget _buildInputField() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 4,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _controller,
              decoration: InputDecoration(
                hintText: 'Ask about your fitness...',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: Colors.grey[100],
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 12,
                ),
              ),
              onSubmitted: (_) => _sendMessage(),
            ),
          ),
          const SizedBox(width: 12),
          CircleAvatar(
            // backgroundColor: const Color(0xFF6C5CE7),
            backgroundColor: Color(0xFF163968),
            child: IconButton(
              icon: const Icon(Icons.send, color: Colors.white, size: 20),
              onPressed: _sendMessage,
            ),
          ),
        ],
      ),
    );
  }
}
