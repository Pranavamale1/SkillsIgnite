import 'package:flutter/material.dart';
import '../widgets/post_widgets.dart';
import '../models/mock_data.dart';
import '../services/firebase_service.dart';
import 'package:flutter_animate/flutter_animate.dart';

class TeamsTab extends StatefulWidget {
  final FirebaseService firebaseService;
  const TeamsTab({super.key, required this.firebaseService});

  @override
  State<TeamsTab> createState() => _TeamsTabState();
}

class _TeamsTabState extends State<TeamsTab> {
  String _selectedFilter = 'All';
  final List<String> _filters = ['All', 'Open Teams', 'My Teams'];

  @override
  Widget build(BuildContext context) {
    final currentUserId = widget.firebaseService.currentUserId;

    return Column(
      children: [
        // --- Filter Chips ---
        SizedBox(
          height: 50,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            itemCount: _filters.length,
            itemBuilder: (context, index) {
              final filter = _filters[index];
              final bool isSelected = _selectedFilter == filter;
              return Padding(
                padding: const EdgeInsets.only(right: 8.0),
                child: ChoiceChip(
                  label: Text(
                    filter,
                    style: const TextStyle(fontFamily: 'Poppins'),
                  ),
                  selected: isSelected,
                  onSelected: (selected) {
                    setState(() => _selectedFilter = filter);
                  },
                  backgroundColor: Theme.of(
                    context,
                  ).colorScheme.surfaceContainerHighest.withOpacity(0.5),
                  selectedColor: Theme.of(
                    context,
                  ).colorScheme.primary.withOpacity(0.2),
                  labelStyle: TextStyle(
                    color:
                        isSelected
                            ? Theme.of(context).colorScheme.primary
                            : Theme.of(context).colorScheme.onSurfaceVariant,
                    fontWeight: FontWeight.w500,
                  ),
                  side: BorderSide(
                    color: Theme.of(
                      context,
                    ).colorScheme.outline.withOpacity(0.1),
                  ),
                ),
              );
            },
          ),
        ),
        // --- Teams List ---
        Expanded(
          child: RefreshIndicator(
            onRefresh: () async {
              await Future.delayed(const Duration(seconds: 1));
            },
            child: StreamBuilder<List<TeamPost>>(
              stream: widget.firebaseService.getTeamPostsStream(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (snapshot.hasError) {
                  return Center(child: Text('Error: ${snapshot.error}'));
                }

                List<TeamPost> allTeams = snapshot.data ?? [];

                // --- FILTER LOGIC ---
                List<TeamPost> filteredTeams =
                    allTeams.where((team) {
                      switch (_selectedFilter) {
                        case 'My Teams':
                          return team.authorId ==
                              currentUserId; // Current user ka team
                        case 'Open Teams':
                          return team.currentMembers <
                              team.totalMembers; // Agar members ki jagah hai
                        case 'All':
                        default:
                          return true;
                      }
                    }).toList();
                // --- END FILTER LOGIC ---

                if (filteredTeams.isEmpty) {
                  return Center(
                    child: Text(
                      _selectedFilter == 'My Teams'
                          ? 'You haven\'t created any teams.'
                          : 'No teams found for this filter.',
                      style: TextStyle(
                        color: Colors.grey,
                        fontFamily: 'Poppins',
                      ),
                    ),
                  );
                }

                return ListView.builder(
                  padding: const EdgeInsets.fromLTRB(12.0, 0.0, 12.0, 80.0),
                  itemCount: filteredTeams.length,
                  itemBuilder: (context, index) {
                    final team = filteredTeams[index];
                    final isMyTeam = team.authorId == currentUserId;
                    return TeamCard(
                          teamPost: team,
                          isMyTeam: isMyTeam, // Isko pass karein
                        )
                        .animate()
                        .fadeIn(duration: 400.ms, delay: (100 * index).ms)
                        .slideY(begin: 0.1, end: 0, curve: Curves.easeOutCubic);
                  },
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}
