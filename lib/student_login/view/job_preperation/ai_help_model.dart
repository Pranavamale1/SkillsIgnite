import 'package:educourse/student_login/view/job_preperation/constants.dart';
import 'package:flutter/material.dart';
import 'dart:ui'; // For BackdropFilter
import 'package:flutter_animate/flutter_animate.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:provider/provider.dart';
// Note: Assuming these imported files contain the necessary classes/constants

class AIHelpChatModal extends StatefulWidget {
  const AIHelpChatModal({super.key});

  @override
  State<AIHelpChatModal> createState() => _AIHelpChatModalState();
}

class _AIHelpChatModalState extends State<AIHelpChatModal> {
  final TextEditingController _controller = TextEditingController();
  final List<Map<String, String>> _chatHistory = [];
  bool _isAITyping = false;
  final ScrollController _scrollController = ScrollController();
  
  // NOTE: In a real app, this method would use GeminiService
  // to ask a non-structured, general help question.
  Future<void> _sendMessage(String message) async {
    if (message.trim().isEmpty) return;
    
    // 1. Add User Message
    setState(() {
      _chatHistory.add({'sender': 'user', 'message': message});
      _controller.clear();
      _isAITyping = true;
    });
    _scrollToBottom();
    
    // Simulate AI Response (2-second delay)
    await Future.delayed(const Duration(seconds: 2));

    String aiResponse = "";
    if (message.toLowerCase().contains("aptitude")) {
      aiResponse = "To improve your aptitude score, focus on two areas: *Time & Work formulas* and *Data Interpretation speed*. Practice mental math techniques to save time!";
    } else if (message.toLowerCase().contains("resume")) {
      aiResponse = "A powerful resume uses *quantifiable achievements*. Instead of 'Managed project,' try 'Reduced deployment time by 20% using CI/CD.'";
    } else {
      aiResponse = "Hello! I'm Gemini, your personalized placement guide. What specific area are you struggling with (e.g., Interview questions, Aptitude tips, Resume review)?";
    }

    // 2. Add AI Response
    setState(() {
      _chatHistory.add({'sender': 'ai', 'message': aiResponse});
      _isAITyping = false;
    });
    _scrollToBottom();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  void initState() {
    super.initState();
    // Start with a welcoming message from the AI
    Future.delayed(Duration.zero, () {
      _sendMessage("Hello! How can I help you today with your placement preparation?");
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.9,
      decoration: BoxDecoration(
        color: kCardBackground, // Lighter background for the chat modal
        borderRadius: const BorderRadius.vertical(top: Radius.circular(35)),
      ),
      child: Column(
        children: [
          // --- Custom Header ---
          _buildHeader(context),

          // --- Chat Messages Area ---
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              itemCount: _chatHistory.length,
              itemBuilder: (context, index) {
                final entry = _chatHistory[index];
                return _buildMessageBubble(entry['sender']!, entry['message']!);
              },
            ),
          ),
          
          // --- AI Typing Indicator ---
          if (_isAITyping)
             Padding(
               padding: const EdgeInsets.only(left: 16.0, bottom: 8),
               child: Align(
                 alignment: Alignment.centerLeft,
                 child: LoadingAnimationWidget.waveDots(
                   color: kAccentColor.withOpacity(0.8),
                   size: 30,
                 ),
               ),
             ),

          // --- Input Field ---
          _buildChatInput(),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      padding: kContentPadding.copyWith(bottom: 10),
      decoration: BoxDecoration(
        color: kPrimaryColor,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(35)),
        boxShadow: [BoxShadow(color: kMutedTextColor.withOpacity(0.1), blurRadius: 10)]
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(Icons.psychology_rounded, color: kAccentColor, size: 28),
              const SizedBox(width: 10),
              Text("Gemini Placement Assistant", style: Theme.of(context).textTheme.titleLarge),
            ],
          ),
          IconButton(onPressed: () => Navigator.pop(context), icon: const Icon(Icons.close)),
        ],
      ),
    );
  }

  Widget _buildMessageBubble(String sender, String message) {
    final isUser = sender == 'user';
    final color = isUser ? kAccentColor : kWarningColor;
    
    return Align(
      alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 6),
        padding: const EdgeInsets.all(12),
        constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.75),
        decoration: BoxDecoration(
          color: isUser ? color : kPrimaryColor,
          borderRadius: BorderRadius.circular(15).copyWith(
            topRight: isUser ? const Radius.circular(0) : const Radius.circular(15),
            topLeft: isUser ? const Radius.circular(15) : const Radius.circular(0),
          ),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.2), 
              blurRadius: 5, 
              offset: isUser ? const Offset(2, 2) : const Offset(-2, 2)
            )
          ]
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (!isUser)
              Text("Gemini AI", style: Theme.of(context).textTheme.labelMedium!.copyWith(color: kAccentDark, fontWeight: FontWeight.bold)),
            if (!isUser) const SizedBox(height: 4),
            Text(
              message,
              style: Theme.of(context).textTheme.bodyMedium!.copyWith(color: isUser ? kPrimaryColor : kTextColor),
            ),
          ],
        ),
      ),
    ).animate().fadeIn(duration: 300.ms).slideY(begin: isUser ? 0.2 : -0.2, duration: 300.ms);
  }

  Widget _buildChatInput() {
    return Container(
      padding: kContentPadding.copyWith(top: 10, bottom: 30),
      decoration: BoxDecoration(
        color: kPrimaryColor,
        border: Border(top: BorderSide(color: kMutedTextColor.withOpacity(0.1)))
      ),
      child: TextField(
        controller: _controller,
        enabled: !_isAITyping,
        onSubmitted: _sendMessage,
        decoration: InputDecoration(
          hintText: "Ask Gemini for a hint, tip, or explanation...",
          filled: true,
          fillColor: kCardBackground,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
          suffixIcon: Container(
            margin: const EdgeInsets.all(5),
            decoration: BoxDecoration(
              gradient: kPrimaryGradient,
              borderRadius: BorderRadius.circular(10),
            ),
            child: IconButton(
              icon: _isAITyping
                  ? SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2, color: kPrimaryColor))
                  : Icon(Icons.send_rounded, color: kPrimaryColor),
              onPressed: _isAITyping ? null : () => _sendMessage(_controller.text),
            ),
          ),
        ),
      ),
    );
  }
}