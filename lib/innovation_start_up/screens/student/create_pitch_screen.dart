import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';
import '../../providers/app_provider.dart';
import '../../models/pitch_model.dart';
import '../../utils/constants.dart';

class CreatePitchScreen extends StatefulWidget {
  const CreatePitchScreen({super.key});

  @override
  State<CreatePitchScreen> createState() => _CreatePitchScreenState();
}

class _CreatePitchScreenState extends State<CreatePitchScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _taglineController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _fundingController = TextEditingController();

  PitchCategory _selectedCategory = PitchCategory.aiMl;
  final List<String> _teamMembers =
      []; // Note: Aapne iska UI nahi diya, toh yeh empty save hoga

  // --- NAYA LOADING STATE ---
  bool _isLoading = false;

  @override
  void dispose() {
    _titleController.dispose();
    _taglineController.dispose();
    _descriptionController.dispose();
    _fundingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Create New Pitch')),
      body: Stack(
        // --- STACK MEIN WRAP KIYA ---
        children: [
          Form(
            key: _formKey,
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _buildSectionTitle('Project Details'),
                  const SizedBox(height: AppSpacing.md),

                  TextFormField(
                    controller: _titleController,
                    decoration: const InputDecoration(
                      labelText: 'Project Title',
                      hintText: 'Enter your project title',
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter a title';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: AppSpacing.md),

                  TextFormField(
                    controller: _taglineController,
                    decoration: const InputDecoration(
                      labelText: 'Tagline',
                      hintText: 'A catchy one-liner',
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter a tagline';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: AppSpacing.md),

                  TextFormField(
                    controller: _descriptionController,
                    decoration: const InputDecoration(
                      labelText: 'Description',
                      hintText: 'Describe your project in detail',
                    ),
                    maxLines: 5,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter a description';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: AppSpacing.xl),

                  _buildSectionTitle('Category'),
                  const SizedBox(height: AppSpacing.md),

                  DropdownButtonFormField<PitchCategory>(
                    value: _selectedCategory,
                    decoration: const InputDecoration(
                      labelText: 'Select Category',
                    ),
                    items:
                        PitchCategory.values.map((category) {
                          return DropdownMenuItem(
                            value: category,
                            child: Text(category.displayName),
                          );
                        }).toList(),
                    onChanged: (value) {
                      if (value != null) {
                        setState(() {
                          _selectedCategory = value;
                        });
                      }
                    },
                  ),
                  const SizedBox(height: AppSpacing.xl),

                  _buildSectionTitle('Funding'),
                  const SizedBox(height: AppSpacing.md),

                  TextFormField(
                    controller: _fundingController,
                    decoration: const InputDecoration(
                      labelText: 'Funding Requested (₹)',
                      hintText: 'Enter amount in rupees',
                      prefixText: '₹ ',
                    ),
                    keyboardType: TextInputType.number,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter funding amount';
                      }
                      if (double.tryParse(value) == null) {
                        return 'Please enter a valid number';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: AppSpacing.xl),

                  // Submit Button
                  ElevatedButton(
                    // --- SUBMIT FUNCTION UPDATE HUA ---
                    onPressed:
                        _isLoading ? null : _submitPitch, // Disable if loading
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.all(AppSpacing.lg),
                    ),
                    child:
                        _isLoading
                            ? const CircularProgressIndicator(
                              valueColor: AlwaysStoppedAnimation<Color>(
                                Colors.white,
                              ),
                            )
                            : const Text('Submit Pitch'),
                  ),
                ],
              ),
            ),
          ),
          // --- NAYA LOADING OVERLAY ---
          if (_isLoading)
            Container(
              color: Colors.black.withOpacity(0.5),
              child: const Center(child: CircularProgressIndicator()),
            ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(title, style: AppTextStyles.heading4);
  }

  // --- SUBMIT FUNCTION KO 'async' BANAYA GAYA ---
  void _submitPitch() async {
    if (!_formKey.currentState!.validate()) {
      return; // Validation fail
    }

    setState(() => _isLoading = true);

    try {
      final provider = Provider.of<AppProvider>(context, listen: false);
      final user = provider.currentUser!;

      final pitch = Pitch(
        id: const Uuid().v4(), // Nayi unique ID
        studentId: user.id,
        studentName: user.name,
        institutionName: user.institutionName ?? 'N/A',
        title: _titleController.text,
        tagline: _taglineController.text,
        description: _descriptionController.text,
        category: _selectedCategory,
        fundingRequested: double.parse(_fundingController.text),
        status: PitchStatus.pending,
        teamMembers: _teamMembers,
        createdAt:
            DateTime.now(), // Yeh Firebase `toJson` mein server time se replace ho jayega
        // Baaki fields default rahenge (fundedAmount, views, etc.)
      );

      // --- NAYA ASYNC CALL ---
      await provider.addPitch(pitch);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Pitch submitted successfully!'),
            backgroundColor: AppColors.success,
          ),
        );
        Navigator.pop(context);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error submitting pitch: $e'),
            backgroundColor: AppColors.error,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }
}
