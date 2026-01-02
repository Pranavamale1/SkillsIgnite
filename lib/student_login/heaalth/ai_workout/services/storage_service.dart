
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/workout.dart';
import '../models/user_input.dart';

class StorageService {
  static const String _workoutPlanKey = 'saved_workout_plan';
  static const String _userInputKey = 'saved_user_input';
  static const String _chatHistoryKey = 'chat_history';

  // Save workout plan
  Future<void> saveWorkoutPlan(List<Workout> workouts) async {
    final prefs = await SharedPreferences.getInstance();
    final jsonList = workouts.map((w) => w.toJson()).toList();
    await prefs.setString(_workoutPlanKey, jsonEncode(jsonList));
  }

  // Load workout plan
  Future<List<Workout>?> loadWorkoutPlan() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString(_workoutPlanKey);
    if (jsonString != null) {
      final List<dynamic> jsonList = jsonDecode(jsonString);
      return jsonList.map((json) => Workout.fromJson(json)).toList();
    }
    return null;
  }

  // Save user input
  Future<void> saveUserInput(UserInput userInput) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_userInputKey, jsonEncode(userInput.toJson()));
  }

  // Load user input
  Future<UserInput?> loadUserInput() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString(_userInputKey);
    if (jsonString != null) {
      return UserInput.fromJson(jsonDecode(jsonString));
    }
    return null;
  }

  // Save chat history
  Future<void> saveChatHistory(List<Message> messages) async {
    final prefs = await SharedPreferences.getInstance();
    final jsonList = messages.map((m) => m.toJson()).toList();
    await prefs.setString(_chatHistoryKey, jsonEncode(jsonList));
  }

  // Load chat history
  Future<List<Message>?> loadChatHistory() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString(_chatHistoryKey);
    if (jsonString != null) {
      final List<dynamic> jsonList = jsonDecode(jsonString);
      return jsonList.map((json) => Message.fromJson(json)).toList();
    }
    return null;
  }

  // Clear all saved data
  Future<void> clearAll() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_workoutPlanKey);
    await prefs.remove(_userInputKey);
    await prefs.remove(_chatHistoryKey);
  }
}

