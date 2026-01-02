
import 'package:educourse/student_login/heaalth/ai_workout/services/gemini_services.dart';
import 'package:flutter/material.dart';
import '../models/workout.dart';
import '../models/user_input.dart';
import '../services/storage_service.dart';

class WorkoutProvider with ChangeNotifier {
  final GeminiService _geminiService = GeminiService();
  final StorageService _storageService = StorageService();

  UserInput? _userInput;
  List<Workout> _workouts = [];
  bool _isGenerating = false;
  bool _isChatOpen = false;
  List<Message> _messages = [];
  bool _isTyping = false;

  // Getters
  UserInput? get userInput => _userInput;
  List<Workout> get workouts => _workouts;
  bool get isGenerating => _isGenerating;
  bool get isChatOpen => _isChatOpen;
  List<Message> get messages => _messages;
  bool get isTyping => _isTyping;

  // Initialize - load saved data
  Future<void> init() async {
    _userInput = await _storageService.loadUserInput();
    _workouts = await _storageService.loadWorkoutPlan() ?? [];
    _messages = await _storageService.loadChatHistory() ?? [];
    
    // Add initial AI message if no chat history
    if (_messages.isEmpty) {
      _messages.add(Message(
        text: "Hi! 👋 I'm your AI fitness assistant. I can help you modify exercises, answer questions about your workout, or provide fitness tips. How can I help you today?",
        sender: MessageSender.ai,
      ));
    }
    
    notifyListeners();
  }

  // Generate workout plan
  Future<void> generateWorkoutPlan(UserInput input) async {
    _userInput = input;
    _isGenerating = true;
    notifyListeners();

    try {
      final generatedWorkouts = await _geminiService.generateWorkoutPlan(input);
      _workouts = generatedWorkouts;
      await _storageService.saveUserInput(input);
      await _storageService.saveWorkoutPlan(_workouts);
    } catch (e) {
      print('Error generating workout plan: $e');
    } finally {
      _isGenerating = false;
      notifyListeners();
    }
  }

  // Regenerate workout plan
  Future<void> regenerateWorkoutPlan() async {
    if (_userInput == null) return;
    await generateWorkoutPlan(_userInput!);
  }

  // Replace a single exercise
  Future<void> replaceExercise(String workoutId) async {
    if (_userInput == null) return;

    final index = _workouts.indexWhere((w) => w.id == workoutId);
    if (index == -1) return;

    try {
      // Generate new workouts from Gemini
      final newWorkouts = await _geminiService.generateWorkoutPlan(_userInput!);
      
      // Find a different exercise than the current one
      final currentName = _workouts[index].name;
      final replacement = newWorkouts.firstWhere(
        (w) => w.name != currentName,
        orElse: () => newWorkouts.first,
      );

      // Replace the exercise
      _workouts[index] = replacement;
      await _storageService.saveWorkoutPlan(_workouts);
      notifyListeners();
    } catch (e) {
      print('Error replacing exercise: $e');
    }
  }

  // Start/Stop exercise
  void toggleExerciseStart(String workoutId) {
    final index = _workouts.indexWhere((w) => w.id == workoutId);
    if (index != -1) {
      _workouts[index] = _workouts[index].copyWith(
        isStarted: !_workouts[index].isStarted,
        completedSets: _workouts[index].isStarted ? 0 : _workouts[index].completedSets,
      );
      _storageService.saveWorkoutPlan(_workouts);
      notifyListeners();
    }
  }

  // Complete a set
  void completeSet(String workoutId) {
    final index = _workouts.indexWhere((w) => w.id == workoutId);
    if (index != -1) {
      final workout = _workouts[index];
      if (workout.isStarted && workout.completedSets < workout.totalSets) {
        _workouts[index] = workout.copyWith(
          completedSets: workout.completedSets + 1,
        );
        
        // If all sets completed, mark as not started
        if (_workouts[index].completedSets >= _workouts[index].totalSets) {
          _workouts[index] = _workouts[index].copyWith(
            isStarted: false,
          );
        }
        
        _storageService.saveWorkoutPlan(_workouts);
        notifyListeners();
      }
    }
  }

  // Save plan
  Future<void> savePlan() async {
    if (_userInput != null && _workouts.isNotEmpty) {
      await _storageService.saveWorkoutPlan(_workouts);
      await _storageService.saveUserInput(_userInput!);
    }
  }

  // Chat functions
  void toggleChat() {
    _isChatOpen = !_isChatOpen;
    notifyListeners();
  }

  Future<void> sendMessage(String text) async {
    if (text.trim().isEmpty || _userInput == null) return;

    // Add user message
    final userMessage = Message(
      text: text,
      sender: MessageSender.user,
    );
    _messages.add(userMessage);
    _isTyping = true;
    notifyListeners();

    try {
      // Get AI response
      final aiResponse = await _geminiService.generateChatResponse(
        userMessage: text,
        workouts: _workouts,
        userData: _userInput!,
      );

      // Add AI message
      final aiMessage = Message(
        text: aiResponse,
        sender: MessageSender.ai,
      );
      _messages.add(aiMessage);
      
      // Save chat history
      await _storageService.saveChatHistory(_messages);
    } catch (e) {
      print('Error sending message: $e');
      final errorMessage = Message(
        text: "I'm here to help! Feel free to ask about exercise modifications, form tips, or workout adjustments. 💪",
        sender: MessageSender.ai,
      );
      _messages.add(errorMessage);
    } finally {
      _isTyping = false;
      notifyListeners();
    }
  }

  // Clear chat
  void clearChat() {
    _messages.clear();
    _messages.add(Message(
      text: "Hi! 👋 I'm your AI fitness assistant. How can I help you today?",
      sender: MessageSender.ai,
    ));
    _storageService.saveChatHistory(_messages);
    notifyListeners();
  }

  // Reset all data
  Future<void> resetAll() async {
    _userInput = null;
    _workouts = [];
    _messages = [];
    await _storageService.clearAll();
    notifyListeners();
  }
}

