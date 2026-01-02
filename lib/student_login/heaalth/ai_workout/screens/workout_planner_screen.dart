import 'package:educourse/student_login/heaalth/ai_workout/provider/workout_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../widgets/app_header.dart';
import '../widgets/user_input_form.dart';
import '../widgets/workout_card.dart';
import '../widgets/loading_animation.dart';
import 'chat_screen.dart';

class WorkoutPlannerScreen extends StatefulWidget {
  const WorkoutPlannerScreen({Key? key}) : super(key: key);

  @override
  State<WorkoutPlannerScreen> createState() => _WorkoutPlannerScreenState();
}

class _WorkoutPlannerScreenState extends State<WorkoutPlannerScreen> {
  @override
  void initState() {
    super.initState();
    // Initialize provider
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<WorkoutProvider>().init();
    });
  }

  void _showChatSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const ChatScreen(),
    );
  }

  void _showSaveSuccessSnackbar() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Row(
          children: [
            Icon(Icons.check_circle, color: Colors.white),
            SizedBox(width: 12),
            Text('💾 Workout plan saved successfully!'),
          ],
        ),
        backgroundColor: Colors.green.shade600,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _showRegenerateSnackbar() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Row(
          children: [
            Icon(Icons.auto_awesome, color: Colors.white),
            SizedBox(width: 12),
            Text('✨ New AI plan generated!'),
          ],
        ),
        backgroundColor: Colors.blue.shade600,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            const AppHeader(),
            Expanded(
              child: Consumer<WorkoutProvider>(
                builder: (context, provider, child) {
                  return SingleChildScrollView(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        // User Input Form
                        UserInputForm(
                          onGenerate: (input) {
                            provider.generateWorkoutPlan(input);
                          },
                          isGenerating: provider.isGenerating,
                        ),

                        const SizedBox(height: 24),

                        // Loading Animation
                        if (provider.isGenerating) const LoadingAnimation(),

                        // Workout Cards
                        if (!provider.isGenerating &&
                            provider.workouts.isNotEmpty) ...[
                          // Workout Grid
                          GridView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 1,
                                  mainAxisSpacing: 16,
                                  childAspectRatio: 1.3,
                                ),
                            itemCount: provider.workouts.length,
                            itemBuilder: (context, index) {
                              return WorkoutCard(
                                workout: provider.workouts[index],
                                index: index,
                                onReplace: () {
                                  provider.replaceExercise(
                                    provider.workouts[index].id,
                                  );
                                },
                                onStart: () {
                                  provider.toggleExerciseStart(
                                    provider.workouts[index].id,
                                  );
                                },
                                onCompleteSet: () {
                                  provider.completeSet(
                                    provider.workouts[index].id,
                                  );
                                },
                              );
                            },
                          ),

                          const SizedBox(height: 24),

                          // Action Buttons
                          Column(
                            children: [
                              // Regenerate Button
                              SizedBox(
                                width: double.infinity,
                                child: ElevatedButton.icon(
                                  onPressed:
                                      provider.isGenerating
                                          ? null
                                          : () async {
                                            await provider
                                                .regenerateWorkoutPlan();
                                            _showRegenerateSnackbar();
                                          },
                                  icon: const Icon(Icons.refresh),
                                  label: const Text('💡 Regenerate Plan'),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.blue.shade500,
                                    foregroundColor: Colors.white,
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 16,
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    elevation: 4,
                                  ),
                                ),
                              ),

                              const SizedBox(height: 12),

                              // Save Button
                              SizedBox(
                                width: double.infinity,
                                child: ElevatedButton.icon(
                                  onPressed: () async {
                                    await provider.savePlan();
                                    _showSaveSuccessSnackbar();
                                  },
                                  icon: const Icon(Icons.save),
                                  label: const Text('💾 Save Plan'),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.green.shade500,
                                    foregroundColor: Colors.white,
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 16,
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    elevation: 4,
                                  ),
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 80),
                        ],
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),

      // Floating Chat Button
      floatingActionButton: FloatingActionButton(
        onPressed: _showChatSheet,
        backgroundColor: Colors.blue.shade500,
        child: const Icon(Icons.chat, color: Colors.white),
      ),
    );
  }
}
