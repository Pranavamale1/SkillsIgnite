// import 'dart:convert';
// import 'package:google_generative_ai/google_generative_ai.dart';
// import '../models/workout.dart';
// import '../models/user_input.dart';

// class GeminiService {
//   static const String apiKey = 'GEMINI_API_KEY_REDACTED';

//   Future<List<Workout>> generateWorkoutPlan(UserInput userInput) async {
//     final model = GenerativeModel(model: 'gemini-pro', apiKey: apiKey);

//     final equipmentList =
//         userInput.equipment.isEmpty
//             ? 'No equipment (bodyweight only)'
//             : userInput.equipment.join(', ');

//     final prompt = '''
// You are an expert fitness trainer and exercise physiologist. Create a personalized workout plan with the following details:

// User Profile:
// - Age: ${userInput.age}
// - Gender: ${userInput.gender}
// - Fitness Goal: ${userInput.fitnessGoal}
// - Experience Level: ${userInput.experienceLevel}
// - Available Equipment: $equipmentList

// Generate exactly 6 exercises for a complete workout session. For each exercise, provide:
// 1. Exercise name
// 2. Sets and reps (or duration for cardio/time-based exercises)
// 3. Target muscle groups
// 4. Estimated calories burned for that exercise
// 5. Brief description (1 sentence)

// Format your response as a valid JSON array with this exact structure:
// [
//   {
//     "name": "Exercise name",
//     "duration": "3 sets × 12 reps",
//     "targetMuscles": "Primary muscle groups",
//     "calories": 85,
//     "description": "Brief exercise description"
//   }
// ]

// Important:
// - Ensure exercises match the available equipment
// - Scale difficulty to the experience level
// - Focus exercises on the stated fitness goal
// - Provide realistic calorie estimates
// - Make sure all exercises are safe and effective
// - Return ONLY the JSON array, no other text
// ''';

//     try {
//       final content = [Content.text(prompt)];
//       final response = await model.generateContent(content);
//       final text = response.text ?? '[]';

//       // Extract JSON from response (handle markdown code blocks)
//       String jsonText = text.trim();

//       // Remove markdown code blocks if present
//       if (jsonText.startsWith('```json')) {
//         jsonText =
//             jsonText.replaceAll('```json', '').replaceAll('```', '').trim();
//       } else if (jsonText.startsWith('```')) {
//         jsonText = jsonText.replaceAll('```', '').trim();
//       }

//       final List<dynamic> jsonData = jsonDecode(jsonText);

//       // Validate and ensure we have 6 workouts
//       if (jsonData.isEmpty) {
//         throw Exception('Empty response from Gemini');
//       }

//       final workouts =
//           jsonData.take(6).map((json) {
//             return Workout.fromJson(json as Map<String, dynamic>);
//           }).toList();

//       return workouts;
//     } catch (e) {
//       print('Gemini API Error: $e');
//       // Fallback to local workouts if API fails
//       return _getFallbackWorkouts(userInput.fitnessGoal);
//     }
//   }

//   Future<String> generateChatResponse({
//     required String userMessage,
//     required List<Workout> workouts,
//     required UserInput userData,
//   }) async {
//     final model = GenerativeModel(model: 'gemini-pro', apiKey: apiKey);

//     final currentWorkouts = workouts.map((w) => w.name).join(', ');

//     final prompt = '''
// You are an AI fitness assistant helping a user with their workout plan.

// User Profile:
// - Age: ${userData.age}
// - Gender: ${userData.gender}
// - Fitness Goal: ${userData.fitnessGoal}
// - Experience Level: ${userData.experienceLevel}
// - Available Equipment: ${userData.equipment.join(', ')}

// Current Workout Plan: $currentWorkouts

// User Question: $userMessage

// Provide a helpful, encouraging, and concise response (2-3 sentences max). Be friendly and motivating. Focus on actionable fitness advice.
// ''';

//     try {
//       final content = [Content.text(prompt)];
//       final response = await model.generateContent(content);
//       return response.text ??
//           "I'm here to help! Feel free to ask about exercise modifications, form tips, or workout adjustments. Let's reach your fitness goals together! 💪";
//     } catch (e) {
//       print('Chat API Error: $e');
//       return "I'm here to help! Feel free to ask about exercise modifications, form tips, or workout adjustments. Let's reach your fitness goals together! 💪";
//     }
//   }

//   List<Workout> _getFallbackWorkouts(String goal) {
//     final fallbacks = {
//       'Fat Loss': [
//         Workout(
//           name: 'Burpees',
//           duration: '4 sets × 12 reps',
//           targetMuscles: 'Full Body',
//           calories: 120,
//           description: 'High-intensity full body exercise',
//         ),
//         Workout(
//           name: 'Mountain Climbers',
//           duration: '3 sets × 20 reps',
//           targetMuscles: 'Core, Shoulders',
//           calories: 95,
//           description: 'Dynamic core strengthening',
//         ),
//         Workout(
//           name: 'Jump Squats',
//           duration: '4 sets × 15 reps',
//           targetMuscles: 'Legs, Glutes',
//           calories: 110,
//           description: 'Explosive leg power',
//         ),
//         Workout(
//           name: 'High Knees',
//           duration: '3 sets × 30 sec',
//           targetMuscles: 'Legs, Core',
//           calories: 85,
//           description: 'Cardio conditioning',
//         ),
//         Workout(
//           name: 'Jumping Jacks',
//           duration: '4 sets × 25 reps',
//           targetMuscles: 'Full Body',
//           calories: 75,
//           description: 'Classic cardio warmup',
//         ),
//         Workout(
//           name: 'Box Jumps',
//           duration: '3 sets × 12 reps',
//           targetMuscles: 'Legs, Core',
//           calories: 100,
//           description: 'Plyometric power training',
//         ),
//       ],
//       'Muscle Gain': [
//         Workout(
//           name: 'Push-ups',
//           duration: '4 sets × 15 reps',
//           targetMuscles: 'Chest, Triceps',
//           calories: 90,
//           description: 'Upper body strength builder',
//         ),
//         Workout(
//           name: 'Squats',
//           duration: '4 sets × 12 reps',
//           targetMuscles: 'Legs, Glutes',
//           calories: 105,
//           description: 'Lower body mass builder',
//         ),
//         Workout(
//           name: 'Pull-ups',
//           duration: '3 sets × 8 reps',
//           targetMuscles: 'Back, Biceps',
//           calories: 80,
//           description: 'Back width developer',
//         ),
//         Workout(
//           name: 'Lunges',
//           duration: '3 sets × 12 reps',
//           targetMuscles: 'Legs, Glutes',
//           calories: 85,
//           description: 'Unilateral leg strength',
//         ),
//         Workout(
//           name: 'Plank',
//           duration: '3 sets × 45 sec',
//           targetMuscles: 'Core',
//           calories: 60,
//           description: 'Core stability exercise',
//         ),
//         Workout(
//           name: 'Dips',
//           duration: '3 sets × 10 reps',
//           targetMuscles: 'Triceps, Chest',
//           calories: 75,
//           description: 'Tricep mass builder',
//         ),
//       ],
//       'Endurance': [
//         Workout(
//           name: 'Running',
//           duration: '30 minutes',
//           targetMuscles: 'Legs, Cardio',
//           calories: 250,
//           description: 'Aerobic conditioning',
//         ),
//         Workout(
//           name: 'Cycling',
//           duration: '25 minutes',
//           targetMuscles: 'Legs, Cardio',
//           calories: 220,
//           description: 'Low-impact cardio',
//         ),
//         Workout(
//           name: 'Jump Rope',
//           duration: '15 minutes',
//           targetMuscles: 'Full Body, Cardio',
//           calories: 180,
//           description: 'High-intensity cardio',
//         ),
//         Workout(
//           name: 'Rowing',
//           duration: '20 minutes',
//           targetMuscles: 'Full Body',
//           calories: 200,
//           description: 'Full body cardio',
//         ),
//         Workout(
//           name: 'Stair Climbing',
//           duration: '20 minutes',
//           targetMuscles: 'Legs, Cardio',
//           calories: 190,
//           description: 'Leg endurance builder',
//         ),
//         Workout(
//           name: 'Shadow Boxing',
//           duration: '15 minutes',
//           targetMuscles: 'Full Body, Cardio',
//           calories: 150,
//           description: 'Combat cardio',
//         ),
//       ],
//       'Flexibility': [
//         Workout(
//           name: 'Yoga Flow',
//           duration: '20 minutes',
//           targetMuscles: 'Full Body',
//           calories: 60,
//           description: 'Dynamic flexibility',
//         ),
//         Workout(
//           name: 'Dynamic Stretching',
//           duration: '15 minutes',
//           targetMuscles: 'Full Body',
//           calories: 45,
//           description: 'Movement-based stretching',
//         ),
//         Workout(
//           name: 'Pilates',
//           duration: '25 minutes',
//           targetMuscles: 'Core, Flexibility',
//           calories: 70,
//           description: 'Core and flexibility work',
//         ),
//         Workout(
//           name: 'Foam Rolling',
//           duration: '10 minutes',
//           targetMuscles: 'Recovery',
//           calories: 30,
//           description: 'Myofascial release',
//         ),
//         Workout(
//           name: 'Hip Openers',
//           duration: '15 minutes',
//           targetMuscles: 'Hips, Legs',
//           calories: 40,
//           description: 'Hip mobility work',
//         ),
//         Workout(
//           name: 'Cat-Cow Stretch',
//           duration: '12 minutes',
//           targetMuscles: 'Spine, Core',
//           calories: 35,
//           description: 'Spinal mobility',
//         ),
//       ],
//     };

//     return fallbacks[goal] ?? fallbacks['Fat Loss']!;
//   }
// }

import 'dart:convert';
import 'package:google_generative_ai/google_generative_ai.dart';
import '../models/workout.dart';
import '../models/user_input.dart';

class GeminiService {
  static const String apiKey = 'GEMINI_API_KEY_REDACTED';

  /// ------------------------------------------------------------------------
  /// Generate AI-based workout plan (returns a clean list of 6 Workout objects)
  /// ------------------------------------------------------------------------
  Future<List<Workout>> generateWorkoutPlan(UserInput userInput) async {
    final model = GenerativeModel(model: 'gemini-pro', apiKey: apiKey);

    // Handle empty equipment gracefully
    final equipmentList =
        (userInput.equipment.isEmpty)
            ? 'No equipment (bodyweight only)'
            : userInput.equipment.join(', ');

    // 🧠 AI Prompt — structured, clear, JSON-safe
    final prompt = '''
You are an expert certified fitness trainer and exercise physiologist.
Create a highly personalized, safe, and effective workout plan based on the user profile below.

User Profile:
- Age: ${userInput.age ?? 'Not specified'}
- Gender: ${userInput.gender ?? 'Not specified'}
- Fitness Goal: ${userInput.fitnessGoal ?? 'Not specified'}
- Experience Level: ${userInput.experienceLevel ?? 'Not specified'}
- Available Equipment: $equipmentList

🧩 Requirements:
- Generate **exactly 6 exercises** for a single workout session.
- Match difficulty to the user's experience level.
- Align exercises with the user's fitness goal.
- Use only available equipment.
- Include realistic calorie estimates.

For each exercise, provide:
1. name
2. duration (sets × reps or time)
3. targetMuscles
4. calories
5. description (brief 1-line summary)

📦 Respond ONLY in valid JSON array format (no markdown, no text before/after):

[
  {
    "name": "Push Ups",
    "duration": "3 sets × 12 reps",
    "targetMuscles": "Chest, Shoulders, Triceps",
    "calories": 90,
    "description": "Strengthens the upper body and core stability."
  }
]
''';

    try {
      final content = [Content.text(prompt)];
      final response = await model.generateContent(content);
      String text = response.text ?? '[]';

      // 🧹 Clean possible markdown wrapping from Gemini
      text = text.trim();
      if (text.startsWith('```json')) {
        text = text.replaceAll('```json', '').replaceAll('```', '').trim();
      } else if (text.startsWith('```')) {
        text = text.replaceAll('```', '').trim();
      }

      // 🧠 Decode JSON safely
      dynamic jsonData;
      try {
        jsonData = jsonDecode(text);
      } catch (e) {
        print('JSON Decode Error: $e');
        throw Exception('Invalid JSON response from Gemini.');
      }

      if (jsonData is! List || jsonData.isEmpty) {
        throw Exception('Empty or invalid AI response.');
      }

      // ✅ Convert to Workout objects
      final workouts =
          jsonData.take(6).map((item) {
            return Workout.fromJson(item as Map<String, dynamic>);
          }).toList();

      return workouts;
    } catch (e) {
      print('⚠️ Gemini API Error: $e');
      // fallback plan if AI fails
      return _getFallbackWorkouts(userInput.fitnessGoal);
    }
  }

  /// ------------------------------------------------------------------------
  /// Chat functionality — for user Q&A based on workout plan
  /// ------------------------------------------------------------------------
  Future<String> generateChatResponse({
    required String userMessage,
    required List<Workout> workouts,
    required UserInput userData,
  }) async {
    final model = GenerativeModel(model: 'gemini-2.5-flash', apiKey: apiKey);

    final currentWorkouts =
        workouts.isEmpty
            ? 'No current workouts yet.'
            : workouts.map((w) => w.name).join(', ');

    final prompt = '''
You are a friendly AI fitness assistant helping the user understand and modify their workout plan.

User Profile:
- Age: ${userData.age ?? 'N/A'}
- Gender: ${userData.gender ?? 'N/A'}
- Fitness Goal: ${userData.fitnessGoal ?? 'N/A'}
- Experience Level: ${userData.experienceLevel ?? 'N/A'}
- Available Equipment: ${(userData.equipment.isNotEmpty) ? userData.equipment.join(', ') : 'None'}

Current Workout Plan: $currentWorkouts

User Question: $userMessage

Reply concisely in 2–3 sentences, be motivational and clear. Use simple language.
''';

    try {
      final response = await model.generateContent([Content.text(prompt)]);
      return response.text ??
          "I'm here to help you improve your form, plan, or motivation. Keep going — you’ve got this! 💪";
    } catch (e) {
      print('Chat API Error: $e');
      return "I'm here to help you improve your form, plan, or motivation. Keep going — you’ve got this! 💪";
    }
  }

  /// ------------------------------------------------------------------------
  /// Local fallback data (if Gemini API fails)
  /// ------------------------------------------------------------------------
  List<Workout> _getFallbackWorkouts(String? goal) {
    final defaultGoal = goal ?? 'Fat Loss';

    final fallbacks = {
      'Fat Loss': [
        Workout(
          name: 'Burpees',
          duration: '4 sets × 12 reps',
          targetMuscles: 'Full Body',
          calories: 120,
          description: 'High-intensity full-body cardio exercise.',
        ),
        Workout(
          name: 'Mountain Climbers',
          duration: '3 sets × 20 reps',
          targetMuscles: 'Core, Shoulders',
          calories: 95,
          description: 'Dynamic core-strengthening cardio move.',
        ),
        Workout(
          name: 'Jump Squats',
          duration: '4 sets × 15 reps',
          targetMuscles: 'Legs, Glutes',
          calories: 110,
          description: 'Explosive lower body movement.',
        ),
        Workout(
          name: 'High Knees',
          duration: '3 sets × 30 sec',
          targetMuscles: 'Legs, Core',
          calories: 85,
          description: 'Cardio conditioning movement.',
        ),
        Workout(
          name: 'Jumping Jacks',
          duration: '4 sets × 25 reps',
          targetMuscles: 'Full Body',
          calories: 75,
          description: 'Classic warm-up and cardio exercise.',
        ),
        Workout(
          name: 'Box Jumps',
          duration: '3 sets × 12 reps',
          targetMuscles: 'Legs, Core',
          calories: 100,
          description: 'Power-based plyometric exercise.',
        ),
      ],
      'Muscle Gain': [
        Workout(
          name: 'Push-ups',
          duration: '4 sets × 15 reps',
          targetMuscles: 'Chest, Triceps',
          calories: 90,
          description: 'Upper-body strength builder.',
        ),
        Workout(
          name: 'Squats',
          duration: '4 sets × 12 reps',
          targetMuscles: 'Legs, Glutes',
          calories: 105,
          description: 'Lower-body strength and mass builder.',
        ),
        Workout(
          name: 'Pull-ups',
          duration: '3 sets × 8 reps',
          targetMuscles: 'Back, Biceps',
          calories: 80,
          description: 'Back width and strength exercise.',
        ),
        Workout(
          name: 'Lunges',
          duration: '3 sets × 12 reps',
          targetMuscles: 'Legs, Glutes',
          calories: 85,
          description: 'Unilateral leg strength exercise.',
        ),
        Workout(
          name: 'Plank',
          duration: '3 sets × 45 sec',
          targetMuscles: 'Core',
          calories: 60,
          description: 'Core stability builder.',
        ),
        Workout(
          name: 'Dips',
          duration: '3 sets × 10 reps',
          targetMuscles: 'Triceps, Chest',
          calories: 75,
          description: 'Tricep and chest mass builder.',
        ),
      ],
      'Endurance': [
        Workout(
          name: 'Running',
          duration: '30 minutes',
          targetMuscles: 'Legs, Cardio',
          calories: 250,
          description: 'Improves cardiovascular endurance.',
        ),
        Workout(
          name: 'Cycling',
          duration: '25 minutes',
          targetMuscles: 'Legs, Cardio',
          calories: 220,
          description: 'Low-impact cardio workout.',
        ),
        Workout(
          name: 'Jump Rope',
          duration: '15 minutes',
          targetMuscles: 'Full Body, Cardio',
          calories: 180,
          description: 'High-intensity coordination exercise.',
        ),
        Workout(
          name: 'Rowing',
          duration: '20 minutes',
          targetMuscles: 'Full Body',
          calories: 200,
          description: 'Total-body endurance exercise.',
        ),
        Workout(
          name: 'Stair Climbing',
          duration: '20 minutes',
          targetMuscles: 'Legs, Cardio',
          calories: 190,
          description: 'Improves leg endurance.',
        ),
        Workout(
          name: 'Shadow Boxing',
          duration: '15 minutes',
          targetMuscles: 'Full Body, Cardio',
          calories: 150,
          description: 'Cardio with combat rhythm.',
        ),
      ],
      'Flexibility': [
        Workout(
          name: 'Yoga Flow',
          duration: '20 minutes',
          targetMuscles: 'Full Body',
          calories: 60,
          description: 'Promotes flexibility and mindfulness.',
        ),
        Workout(
          name: 'Dynamic Stretching',
          duration: '15 minutes',
          targetMuscles: 'Full Body',
          calories: 45,
          description: 'Prepares muscles for movement.',
        ),
        Workout(
          name: 'Pilates',
          duration: '25 minutes',
          targetMuscles: 'Core, Flexibility',
          calories: 70,
          description: 'Improves core control and flexibility.',
        ),
        Workout(
          name: 'Foam Rolling',
          duration: '10 minutes',
          targetMuscles: 'Recovery',
          calories: 30,
          description: 'Myofascial release for muscle recovery.',
        ),
        Workout(
          name: 'Hip Openers',
          duration: '15 minutes',
          targetMuscles: 'Hips, Legs',
          calories: 40,
          description: 'Enhances hip flexibility.',
        ),
        Workout(
          name: 'Cat-Cow Stretch',
          duration: '12 minutes',
          targetMuscles: 'Spine, Core',
          calories: 35,
          description: 'Increases spinal mobility.',
        ),
      ],
    };

    return fallbacks[defaultGoal] ?? fallbacks['Fat Loss']!;
  }
}
