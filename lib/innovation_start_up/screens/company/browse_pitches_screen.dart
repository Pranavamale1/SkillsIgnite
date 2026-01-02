import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/app_provider.dart';
import '../../models/pitch_model.dart';
import '../../utils/constants.dart';
import '../../widgets/pitch_card.dart';
import 'pitch_detail_screen.dart';

class BrowsePitchesScreen extends StatefulWidget {
  const BrowsePitchesScreen({super.key});

  @override
  State<BrowsePitchesScreen> createState() => _BrowsePitchesScreenState();
}

class _BrowsePitchesScreenState extends State<BrowsePitchesScreen> {
  PitchCategory? _selectedCategory;
  PitchStatus? _selectedStatus;
  String _searchQuery = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Browse Pitches'),
      ),
      body: Consumer<AppProvider>(
        builder: (context, provider, child) {
          var pitches = provider.pitches;

          // Apply filters
          if (_selectedCategory != null) {
            pitches = pitches.where((p) => p.category == _selectedCategory).toList();
          }
          if (_selectedStatus != null) {
            pitches = pitches.where((p) => p.status == _selectedStatus).toList();
          }
          if (_searchQuery.isNotEmpty) {
            pitches = pitches.where((p) {
              return p.title.toLowerCase().contains(_searchQuery.toLowerCase()) ||
                  p.studentName.toLowerCase().contains(_searchQuery.toLowerCase()) ||
                  p.institutionName.toLowerCase().contains(_searchQuery.toLowerCase());
            }).toList();
          }

          return Column(
            children: [
              // Filters
              Container(
                padding: const EdgeInsets.all(AppSpacing.md),
                color: Colors.white,
                child: Column(
                  children: [
                    // Search Bar
                    TextField(
                      decoration: InputDecoration(
                        hintText: 'Search pitches...',
                        prefixIcon: const Icon(Icons.search),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(AppBorderRadius.md),
                        ),
                        filled: true,
                        fillColor: AppColors.gray50,
                      ),
                      onChanged: (value) {
                        setState(() {
                          _searchQuery = value;
                        });
                      },
                    ),
                    const SizedBox(height: AppSpacing.md),
                    
                    // Filter Chips
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          FilterChip(
                            label: const Text('All Categories'),
                            selected: _selectedCategory == null,
                            onSelected: (selected) {
                              setState(() {
                                _selectedCategory = null;
                              });
                            },
                          ),
                          const SizedBox(width: AppSpacing.sm),
                          ...PitchCategory.values.map((category) {
                            return Padding(
                              padding: const EdgeInsets.only(right: AppSpacing.sm),
                              child: FilterChip(
                                label: Text(category.displayName),
                                selected: _selectedCategory == category,
                                onSelected: (selected) {
                                  setState(() {
                                    _selectedCategory = selected ? category : null;
                                  });
                                },
                              ),
                            );
                          }),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // Results
              Expanded(
                child: pitches.isEmpty
                    ? _buildEmptyState()
                    : ListView.separated(
                        padding: const EdgeInsets.all(AppSpacing.lg),
                        itemCount: pitches.length,
                        separatorBuilder: (context, index) =>
                            const SizedBox(height: AppSpacing.md),
                        itemBuilder: (context, index) {
                          return PitchCard(
                            pitch: pitches[index],
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => PitchDetailScreen(
                                    pitch: pitches[index],
                                  ),
                                ),
                              );
                            },
                          );
                        },
                      ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.search_off,
            size: 80,
            color: AppColors.gray400,
          ),
          const SizedBox(height: AppSpacing.lg),
          Text(
            'No pitches found',
            style: AppTextStyles.heading4.copyWith(
              color: AppColors.gray600,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            'Try adjusting your filters',
            style: AppTextStyles.body.copyWith(
              color: AppColors.gray500,
            ),
          ),
        ],
      ),
    );
  }
}
