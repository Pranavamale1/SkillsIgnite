
import 'package:flutter/material.dart';
import '../models/workout.dart';

class WorkoutCard extends StatefulWidget {
  final Workout workout;
  final int index;
  final VoidCallback onReplace;
  final VoidCallback onStart;
  final VoidCallback onCompleteSet;

  const WorkoutCard({
    Key? key,
    required this.workout,
    required this.index,
    required this.onReplace,
    required this.onStart,
    required this.onCompleteSet,
  }) : super(key: key);

  @override
  State<WorkoutCard> createState() => _WorkoutCardState();
}

class _WorkoutCardState extends State<WorkoutCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: Duration(milliseconds: 400 + (widget.index * 100)),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.2),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _showReplaceDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: const Row(
          children: [
            Icon(Icons.refresh, color: Colors.blue),
            SizedBox(width: 12),
            Text('Replace Exercise?'),
          ],
        ),
        content: Text(
          'Do you want to replace "${widget.workout.name}" with a new AI-generated exercise?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              widget.onReplace();
              _showSuccessSnackbar('Exercise replaced! 🔄');
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue.shade500,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text('Replace'),
          ),
        ],
      ),
    );
  }

  void _showSuccessSnackbar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.check_circle, color: Colors.white),
            const SizedBox(width: 12),
            Text(message),
          ],
        ),
        backgroundColor: Colors.green.shade600,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _handleStartStop() {
    if (widget.workout.isStarted) {
      // Stop exercise
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: const Row(
            children: [
              Icon(Icons.stop_circle, color: Colors.red),
              SizedBox(width: 12),
              Text('Stop Exercise?'),
            ],
          ),
          content: Text(
            'You completed ${widget.workout.completedSets}/${widget.workout.totalSets} sets.\n\nDo you want to stop this exercise?',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                widget.onStart();
                _showSuccessSnackbar('Exercise stopped!');
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red.shade500,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text('Stop'),
            ),
          ],
        ),
      );
    } else {
      // Start exercise
      widget.onStart();
      _showExerciseStartedDialog();
    }
  }

  void _showExerciseStartedDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: Row(
          children: [
            Icon(Icons.play_circle, color: Colors.green.shade600),
            const SizedBox(width: 12),
            const Text('Exercise Started!'),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.workout.name,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Text('Duration: ${widget.workout.duration}'),
            Text('Target: ${widget.workout.targetMuscles}'),
            Text('Calories: ${widget.workout.calories} kcal'),
            if (widget.workout.description != null) ...[
              const SizedBox(height: 12),
              Text(
                widget.workout.description!,
                style: TextStyle(
                  color: Colors.grey.shade700,
                  fontSize: 13,
                ),
              ),
            ],
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Row(
                children: [
                  Icon(Icons.info_outline, color: Colors.blue, size: 20),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Tap "Complete Set" after finishing each set',
                      style: TextStyle(fontSize: 13),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green.shade500,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text('Let\'s Go! 💪'),
          ),
        ],
      ),
    );
  }

  void _handleCompleteSet() {
    if (!widget.workout.isStarted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Row(
            children: [
              Icon(Icons.warning, color: Colors.white),
              SizedBox(width: 12),
              Text('Start the exercise first!'),
            ],
          ),
          backgroundColor: Colors.orange.shade600,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          duration: const Duration(seconds: 2),
        ),
      );
      return;
    }

    widget.onCompleteSet();

    final newCompletedSets = widget.workout.completedSets + 1;
    if (newCompletedSets >= widget.workout.totalSets) {
      // All sets completed
      _showExerciseCompletedDialog();
    } else {
      // Set completed, more to go
      _showSuccessSnackbar(
        'Set ${newCompletedSets}/${widget.workout.totalSets} completed! 💪',
      );
    }
  }

  void _showExerciseCompletedDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: Row(
          children: [
            Icon(Icons.celebration, color: Colors.amber.shade600),
            const SizedBox(width: 12),
            const Text('Exercise Completed!'),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              '🎉 Awesome work!',
              style: TextStyle(fontSize: 24),
            ),
            const SizedBox(height: 12),
            Text(
              'You finished all ${widget.workout.totalSets} sets of ${widget.workout.name}',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              '🔥 ${widget.workout.calories} calories burned',
              style: TextStyle(
                color: Colors.orange.shade700,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        actions: [
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green.shade500,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text('Keep Going! 💪'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: SlideTransition(
        position: _slideAnimation,
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Colors.blue.shade50,
                Colors.cyan.shade50,
                Colors.purple.shade50,
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.shade300,
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Stack(
            children: [
              // Decorative gradient overlay
              Positioned(
                top: 0,
                right: 0,
                child: Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Colors.blue.shade200.withOpacity(0.3),
                        Colors.purple.shade200.withOpacity(0.3),
                      ],
                    ),
                    borderRadius: const BorderRadius.only(
                      topRight: Radius.circular(20),
                      bottomLeft: Radius.circular(80),
                    ),
                  ),
                ),
              ),

              // Content
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Exercise Name with Status Badge
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            widget.workout.name,
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        if (widget.workout.isStarted)
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.green.shade500,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Text(
                              'Active',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                      ],
                    ),

                    const SizedBox(height: 16),

                    // Details
                    _buildDetailRow(
                      Icons.access_time,
                      widget.workout.duration,
                      Colors.blue.shade500,
                    ),
                    const SizedBox(height: 8),
                    _buildDetailRow(
                      Icons.gps_fixed,
                      widget.workout.targetMuscles,
                      Colors.purple.shade500,
                    ),
                    const SizedBox(height: 8),
                    _buildDetailRow(
                      Icons.local_fire_department,
                      '${widget.workout.calories} calories',
                      Colors.orange.shade500,
                    ),

                    // Progress Indicator (if started)
                    if (widget.workout.isStarted) ...[
                      const SizedBox(height: 12),
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.8),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text(
                                  'Progress',
                                  style: TextStyle(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                Text(
                                  '${widget.workout.completedSets}/${widget.workout.totalSets} sets',
                                  style: TextStyle(
                                    color: Colors.blue.shade700,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            LinearProgressIndicator(
                              value: widget.workout.completedSets /
                                  widget.workout.totalSets,
                              backgroundColor: Colors.grey.shade200,
                              valueColor: AlwaysStoppedAnimation(
                                Colors.green.shade500,
                              ),
                              minHeight: 8,
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ],
                        ),
                      ),
                    ],

                    const Spacer(),

                    // Action Buttons
                    Row(
                      children: [
                        // Start/Stop Button
                        Expanded(
                          flex: 2,
                          child: ElevatedButton.icon(
                            onPressed: _handleStartStop,
                            icon: Icon(
                              widget.workout.isStarted
                                  ? Icons.stop
                                  : Icons.play_arrow,
                              size: 18,
                            ),
                            label: Text(
                              widget.workout.isStarted ? 'Stop' : 'Start',
                            ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: widget.workout.isStarted
                                  ? Colors.red.shade500
                                  : Colors.green.shade500,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              elevation: 2,
                            ),
                          ),
                        ),

                        const SizedBox(width: 8),

                        // Complete Set Button (only when started)
                        if (widget.workout.isStarted)
                          Expanded(
                            child: ElevatedButton(
                              onPressed: _handleCompleteSet,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.blue.shade500,
                                foregroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(vertical: 12),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                elevation: 2,
                              ),
                              child: const Icon(Icons.check, size: 18),
                            ),
                          ),

                        const SizedBox(width: 8),

                        // Replace Button
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: _showReplaceDialog,
                            icon: const Icon(Icons.refresh, size: 16),
                            label: const Text(''),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: Colors.blue.shade600,
                              side: BorderSide(
                                color: Colors.blue.shade300,
                                width: 2,
                              ),
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDetailRow(IconData icon, String text, Color color) {
    return Row(
      children: [
        Icon(icon, size: 18, color: color),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              color: Colors.grey.shade700,
              fontSize: 14,
            ),
          ),
        ),
      ],
    );
  }
}
