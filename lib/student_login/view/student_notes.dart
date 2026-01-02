// // ignore_for_file: prefer_const_literals_to_create_immutables, unused_element, unnecessary_to_list_in_spreads, deprecated_member_use

// import 'package:flutter/material.dart';

// // --- Data Models ---

// class SubjectCardData {
//   final String name;
//   final int notes;
//   final double progress;
//   final Color cardColor;
//   final IconData icon;

//   const SubjectCardData(this.name, this.notes, this.progress, this.cardColor, this.icon);
// }

// class NoteItemData {
//   final String title;
//   final String subject;
//   final String readTime;
//   final String date;
//   final bool isBookmarked;

//   const NoteItemData(this.title, this.subject, this.readTime, this.date, {required this.isBookmarked});
// }

// class TrendingTopicData {
//   final String title;
//   final String views;
//   final String change;
//   final Color changeColor;

//   const TrendingTopicData(this.title, this.views, this.change, this.changeColor);
// }

// class PYQItemData {
//   final String year;
//   final String subject;
//   final int questions;
//   final String difficulty;
//   final Color difficultyColor;

//   const PYQItemData(this.year, this.subject, this.questions, this.difficulty, this.difficultyColor);
// }

// // --- Stateful NotesPage Widget ---

// class StudentNotes extends StatefulWidget {
//   const StudentNotes({super.key});

//   @override
//   State<StudentNotes> createState() => _StudentNotesState();
// }

// // Removed TickerProviderStateMixin and animation variables to ensure stability
// class _StudentNotesState extends State<StudentNotes> {
  
//   static const Color primaryDarkColor = Color.fromARGB(255, 5, 30, 73); 

//   // --- Mock Data Setup ---
//   final List<NoteItemData> recentNotes = const [
//     NoteItemData('Binary Search Trees', 'Data Structures', '5 min read', 'Oct 25, 2025', isBookmarked: true),
//     NoteItemData('Dynamic Programming Basics', 'Algorithms', '8 min read', 'Oct 24, 2025', isBookmarked: false),
//     NoteItemData('Normalization in DBMS', 'Database Management', '6 min read', 'Oct 23, 2025', isBookmarked: false),
//     NoteItemData('Process Scheduling', 'Operating Systems', '7 min read', 'Oct 22, 2025', isBookmarked: false),
//   ];

//   final List<TrendingTopicData> trendingTopics = [
//     TrendingTopicData('Graph Algorithms', '1.2k views', '+12%', Colors.green.shade600),
//     TrendingTopicData('System Design Basics', '980 views', '+8%', Colors.orange.shade600),
//     TrendingTopicData('SQL Optimization', '756 views', '+15%', Colors.blue.shade600),
//   ];

//   final List<SubjectCardData> subjectCards = const [
//     SubjectCardData('Data Structures', 45, 0.75, Color(0xFFE3F2FD), Icons.book_rounded),
//     SubjectCardData('Algorithms', 38, 0.60, Color(0xFFE8F5E9), Icons.book_rounded),
//     SubjectCardData('Database Management', 32, 0.45, Color(0xFFF3E5F5), Icons.book_rounded),
//     SubjectCardData('Operating Systems', 28, 0.80, Color(0xFFFFF3E0), Icons.book_rounded),
//     SubjectCardData('Computer Networks', 25, 0.55, Color(0xFFFCE4EC), Icons.book_rounded),
//     SubjectCardData('Software Engineering', 30, 0.70, Color(0xFFDCEDC8), Icons.book_rounded),
//   ];

//   final List<PYQItemData> pyqItems = const [
//     PYQItemData('2024', 'Data Structures', 50, 'Medium', Colors.amber), 
//     PYQItemData('2023', 'Algorithms', 45, 'Hard', Colors.red),
//     PYQItemData('2024', 'DBMS', 40, 'Easy', Colors.green),
//     PYQItemData('2023', 'Operating Systems', 38, 'Medium', Colors.amber),
//   ];
//   // --- End Mock Data Setup ---

//   @override
//   Widget build(BuildContext context) {
//     return DefaultTabController(
//       length: 3,
//       child: Scaffold(
//         backgroundColor: const Color(0xFFF9FAFB),
//         body: NestedScrollView(
//           headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
//             return <Widget>[
//               _buildSliverAppBar(context),
//             ];
//           },
//           // Removed FadeTransition/animation wrapper here
//           body: const TabBarView(
//             children: [
//               _AllNotesTabContent(),
//               _SubjectsTabContent(),
//               _PYQsTabContent(),
//             ],
//           ),
//         ),
//         // floatingActionButton: Padding(
//         //   padding: const EdgeInsets.only(bottom: 70.0),
//         //   child: FloatingActionButton(
//         //     onPressed: () {},
//         //     backgroundColor: Colors.white,
//         //     foregroundColor: primaryDarkColor,
//         //     shape: const CircleBorder(),
//         //     elevation: 4.0,
//         //     child: const Icon(Icons.chat_bubble_outline),
//         //   ),
//         // ),
//         // bottomNavigationBar: BottomNavigationBar(
//         //   type: BottomNavigationBarType.fixed,
//         //   selectedItemColor: Colors.blue.shade600,
//         //   unselectedItemColor: Colors.grey.shade600,
//         //   showUnselectedLabels: true,
//         //   currentIndex: 0, 
//         //   onTap: (index) {},
//         //   items: const [
//         //     BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
//         //     BottomNavigationBarItem(icon: Icon(Icons.book), label: 'Notes'),
//         //     BottomNavigationBarItem(icon: Icon(Icons.notifications), label: 'Reminders'),
//         //     BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
//         //   ],
//         // ),
//       ),
//     );
//   }

//   // --- Header Widgets (SliverAppBar and Components) ---

//   SliverAppBar _buildSliverAppBar(BuildContext context) {
//     return SliverAppBar(
//       pinned: true,
//       elevation: 0,
//       backgroundColor: primaryDarkColor,
//       toolbarHeight: 65, 
//       leading: IconButton(
//         icon: const Icon(Icons.arrow_back, color: Colors.white),
//         onPressed: () => Navigator.pop(context),
//       ),
//       title: const Text(
//         'Notes & Study Material',
//         style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w600),
//       ),
//       actions: [
//         // Download Icon
//         IconButton(
//           icon: const Icon(Icons.download, color: Colors.white),
//           onPressed: () {
//             ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Downloading materials...')));
//           },
//         ),
//         const SizedBox(width: 10),
//       ],
      
//       flexibleSpace: FlexibleSpaceBar(
//         collapseMode: CollapseMode.pin,
//         background: Column(
//           children: [
//             const SizedBox(height: kToolbarHeight + 8),
//             Container(
//               color: primaryDarkColor,
//               padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
//               // Search bar is now static (no slide animation wrapper)
//               child: _buildSearchBar(),
//             ),
//           ],
//         ),
//       ),
//       expandedHeight: 180, 
      
//       bottom: PreferredSize(
//         preferredSize: const Size.fromHeight(48.0),
//         child: Container(
//           color: const Color(0xFFE3F2FD),
//           child: TabBar(
//             indicatorColor: Colors.blue.shade600,
//             labelColor: Colors.black87,
//             unselectedLabelColor: Colors.grey.shade600,
//             indicatorSize: TabBarIndicatorSize.tab,
//             labelStyle: const TextStyle(fontWeight: FontWeight.w600),
//             tabs: const [
//               Tab(text: 'All Notes'),
//               Tab(text: 'Subjects'),
//               Tab(text: 'PYQs'),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildSearchBar() {
//     return Container(
//       height: 50,
//       decoration: BoxDecoration(
//         color: const Color.fromARGB(255, 60, 85, 126),
//         borderRadius: BorderRadius.circular(12),
//       ),
//       child: const TextField(
//         decoration: InputDecoration(
//           hintText: 'Search notes, subjects...',
//           hintStyle: TextStyle(color: Colors.white70),
//           prefixIcon: Icon(Icons.search, color: Colors.white70),
//           border: InputBorder.none,
//           contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
//         ),
//         style: TextStyle(color: Colors.white),
//       ),
//     );
//   }

//   // --- Reusable Stats Card Row ---
//   Widget _buildStatsCardsRow(BuildContext context) {
//     final statsData = [
//       {'title': 'Total Notes', 'count': '198', 'icon': Icons.book_rounded, 'color': Colors.blue.shade600},
//       {'title': 'Bookmarked', 'count': '12', 'icon': Icons.star, 'color': Colors.amber.shade600},
//       {'title': 'Recent', 'count': '4', 'icon': Icons.access_time_filled, 'color': Colors.green.shade600},
//     ];

//     return Padding(
//       padding: const EdgeInsets.fromLTRB(20.0, 10.0, 20.0, 20.0), 
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceAround,
//         children: statsData.map((data) {
//           return Expanded(
//             child: _buildStatCard(context, data['title'] as String, data['count'] as String, data['icon'] as IconData, data['color'] as Color),
//           );
//         }).toList(),
//       ),
//     );
//   }
  
//   Widget _buildStatCard(BuildContext context, String title, String count, IconData icon, Color color) {
//     return Container(
//         margin: const EdgeInsets.symmetric(horizontal: 5),
//         padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 10),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(12),
//           border: Border.all(color: Colors.grey.shade200),
//         ),
//         child: Column(
//           children: [
//             Icon(icon, size: 28, color: color), 
//             const SizedBox(height: 8),
//             Text(
//               count,
//               style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: primaryDarkColor),
//             ),
//             Text(
//               title,
//               style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
//             ),
//           ],
//         ),
//       );
//   }

//   // --- Tab 1: All Notes Content ---

//   Widget _buildTopicListItem(TrendingTopicData topic) {
//     return Container(
//       margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
//       padding: const EdgeInsets.all(18),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(12),
//         boxShadow: [
//           BoxShadow(color: Colors.grey.withOpacity(0.1), spreadRadius: 1, blurRadius: 5, offset: const Offset(0, 3)),
//         ],
//       ),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.center,
//         children: [
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(topic.title, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16)),
//                 const SizedBox(height: 4),
//                 Text(topic.views, style: TextStyle(color: Colors.grey.shade600, fontSize: 13)),
//               ],
//             ),
//           ),
//           Row(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               Text(topic.change, style: TextStyle(color: topic.changeColor, fontWeight: FontWeight.bold, fontSize: 13)),
//               Icon(Icons.chevron_right, size: 20, color: Colors.grey.shade400),
//             ],
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildNoteListItem(NoteItemData note) {
//     return Container(
//       margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
//       padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 20),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(12),
//         boxShadow: [
//           BoxShadow(color: Colors.grey.withOpacity(0.1), spreadRadius: 1, blurRadius: 5, offset: const Offset(0, 3)),
//         ],
//       ),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.center,
//         children: [
//           Container(
//             padding: const EdgeInsets.all(8),
//             decoration: BoxDecoration(color: Colors.blue.shade50, borderRadius: BorderRadius.circular(8)),
//             child: Icon(Icons.description, color: Colors.blue.shade600, size: 24),
//           ),
//           const SizedBox(width: 15),
          
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(note.title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
//                 const SizedBox(height: 6),
//                 Row(
//                   children: [
//                     Flexible(child: Text(note.subject, style: TextStyle(color: Colors.grey.shade700, fontSize: 13))),
//                     const SizedBox(width: 6),
//                     Flexible(child: Text('• ${note.readTime} • ${note.date}', style: TextStyle(color: Colors.grey.shade700, fontSize: 13))),
//                   ],
//                 ),
//               ],
//             ),
//           ),
          
//           Icon(
//             Icons.bookmark,
//             color: note.isBookmarked ? Colors.amber.shade600 : Colors.grey.shade400,
//             size: 24,
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildBookmarkedCTA() {
//     return Padding(
//       padding: const EdgeInsets.fromLTRB(20.0, 20.0, 20.0, 0),
//       child: Container(
//         padding: const EdgeInsets.symmetric(vertical: 20),
//         decoration: BoxDecoration(
//           color: Colors.amber.shade600,
//           borderRadius: BorderRadius.circular(12),
//         ),
//         alignment: Alignment.center,
//         child: const Row(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Icon(Icons.bookmark, color: Colors.white, size: 24),
//             SizedBox(width: 10),
//             Text('2 Bookmarked Notes', style: TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.bold)),
//           ],
//         ),
//       ),
//     );
//   }


//   // --- Tab 2: Subjects Content ---

//   Widget _buildSubjectCard(SubjectCardData subject) {
//     return Container(
//       padding: const EdgeInsets.all(20),
//       decoration: BoxDecoration(
//         color: subject.cardColor,
//         borderRadius: BorderRadius.circular(16),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Icon(subject.icon, color: primaryDarkColor, size: 30),
//           const SizedBox(height: 12),
//           Text(subject.name, style: const TextStyle(color: primaryDarkColor, fontSize: 16, fontWeight: FontWeight.bold)),
//           const SizedBox(height: 4),
//           Text('${subject.notes} notes available', style: TextStyle(color: Colors.grey.shade700, fontSize: 13)),
//           const Spacer(),
//           Text('Progress ${((subject.progress) * 100).toInt()}%', style: const TextStyle(color: primaryDarkColor, fontSize: 12, fontWeight: FontWeight.w500)),
//           const SizedBox(height: 4),
//           LinearProgressIndicator(
//             value: subject.progress,
//             backgroundColor: Colors.grey.shade300,
//             valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF8E24AA)),
//             borderRadius: BorderRadius.circular(10),
//             minHeight: 8,
//           ),
//         ],
//       ),
//     );
//   }

//   // --- Tab 3: PYQs Content ---

//   Widget _buildPYQItem(PYQItemData pyq) {
//     Color difficultyTextColor;
//     if (pyq.difficultyColor is MaterialColor) {
//         difficultyTextColor = (pyq.difficultyColor as MaterialColor).shade800;
//     } else {
//         difficultyTextColor = pyq.difficultyColor;
//     }

//     return Container(
//       margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
//       padding: const EdgeInsets.all(20),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(16),
//         boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 5, offset: const Offset(0, 2))],
//       ),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.center,
//         children: [
//           Container(
//             width: 60,
//             padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
//             decoration: BoxDecoration(
//               color: const Color(0xFFE1BEE7),
//               borderRadius: BorderRadius.circular(10),
//             ),
//             child: Center(
//               child: Text(pyq.year, style: TextStyle(color: Colors.purple.shade900, fontWeight: FontWeight.w600)),
//             ),
//           ),
//           const SizedBox(width: 15),
          
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(pyq.subject, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
//                 const SizedBox(height: 4),
//                 Row(
//                   children: [
//                     Text('${pyq.questions} questions', style: TextStyle(color: Colors.grey.shade700, fontSize: 13)),
//                     const SizedBox(width: 8),
//                     Container(
//                       padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
//                       decoration: BoxDecoration(
//                         color: pyq.difficultyColor.withOpacity(0.2),
//                         borderRadius: BorderRadius.circular(4),
//                       ),
//                       child: Text(
//                         pyq.difficulty,
//                         style: TextStyle(color: difficultyTextColor, fontSize: 11, fontWeight: FontWeight.bold),
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//           Icon(Icons.chevron_right, color: Colors.grey.shade400, size: 20),
//         ],
//       ),
//     );
//   }

//   Widget _buildPYQCollectionCTA() {
//     return Container(
//       margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
//       padding: const EdgeInsets.all(24),
//       decoration: BoxDecoration(
//         gradient: const LinearGradient(
//           colors: [Color(0xFF5E35B1), Color(0xFF8E24AA)],
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//         ),
//         borderRadius: BorderRadius.circular(16),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           const Text('Complete PYQ Collection', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
//           const SizedBox(height: 8),
//           const Text('Access 500+ previous year questions across all subjects', style: TextStyle(color: Colors.white70, fontSize: 14)),
//           const SizedBox(height: 20),
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               _buildStatDetail('10+', 'Years', Colors.white),
//               _buildStatDetail('500+', 'Questions', Colors.white),
//               _buildStatDetail('15', 'Subjects', Colors.white),
//             ],
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildStatDetail(String value, String label, Color color) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(value, style: TextStyle(color: color, fontSize: 20, fontWeight: FontWeight.bold)),
//         const SizedBox(height: 4),
//         Text(label, style: TextStyle(color: color.withOpacity(0.7), fontSize: 13)),
//       ],
//     );
//   }
// }

// // --- Content Widgets for TabBarView (Stateless to access parent state via context) ---

// class _AllNotesTabContent extends StatelessWidget {
//   const _AllNotesTabContent();
  
//   @override
//   Widget build(BuildContext context) {
//     final _StudentNotesState state = context.findAncestorStateOfType<_StudentNotesState>()!;
    
//     final allNotesContent = <Widget>[
//       state._buildStatsCardsRow(context), 
//       // ignore: prefer_const_constructors
//       Padding(
//         padding: const EdgeInsets.fromLTRB(20.0, 10.0, 20.0, 10.0),
//         // ignore: prefer_const_constructors
//         child: Row(
//           children: [
//             const Icon(Icons.trending_up, color: Colors.black87, size: 20),
//             const SizedBox(width: 8),
//             const Text('Trending Topics', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87)),
//           ],
//         ),
//       ),
//       ...state.trendingTopics.map((topic) => state._buildTopicListItem(topic)).toList(),
      
//       const Padding(
//         padding: EdgeInsets.fromLTRB(20.0, 20.0, 20.0, 10.0),
//         child: Text('Recently Viewed', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87)),
//       ),
//       ...state.recentNotes.map((note) => state._buildNoteListItem(note)).toList(),
      
//       state._buildBookmarkedCTA(),
//       const SizedBox(height: 80),
//     ];

//     return SingleChildScrollView(
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: allNotesContent,
//       ),
//     );
//   }
// }

// class _SubjectsTabContent extends StatelessWidget {
//   const _SubjectsTabContent();
  
//   @override
//   Widget build(BuildContext context) {
//     final _StudentNotesState state = context.findAncestorStateOfType<_StudentNotesState>()!;
//     return SingleChildScrollView(
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           state._buildStatsCardsRow(context),
//           Padding(
//             padding: const EdgeInsets.all(20.0),
//             child: GridView.builder(
//               shrinkWrap: true,
//               physics: const NeverScrollableScrollPhysics(),
//               gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//                 crossAxisCount: 2,
//                 crossAxisSpacing: 20,
//                 mainAxisSpacing: 20,
//                 childAspectRatio: 0.95, 
//               ),
//               itemCount: state.subjectCards.length,
//               itemBuilder: (context, index) {
//                 return state._buildSubjectCard(state.subjectCards[index]);
//               },
//             ),
//           ),
//           const SizedBox(height: 80),
//         ],
//       ),
//     );
//   }
// }

// class _PYQsTabContent extends StatelessWidget {
//   const _PYQsTabContent();
  
//   @override
//   Widget build(BuildContext context) {
//     final _StudentNotesState state = context.findAncestorStateOfType<_StudentNotesState>()!;
//     return SingleChildScrollView(
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           state._buildStatsCardsRow(context),
//           Padding(
//             padding: const EdgeInsets.fromLTRB(20.0, 20.0, 20.0, 10.0),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 const Text('Previous Year Questions', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87)),
//                 TextButton(
//                   onPressed: () {
//                     ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Viewing all PYQs...')));
//                   },
//                   child: Row(
//                     children: [
//                       Text('View All', style: TextStyle(color: Colors.blue.shade600, fontSize: 14)),
//                       Icon(Icons.chevron_right, color: Colors.blue.shade600, size: 16),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           ...state.pyqItems.map((pyq) => state._buildPYQItem(pyq)).toList(),
//           state._buildPYQCollectionCTA(),
//           const SizedBox(height: 80),
//         ],
//       ),
//     );
//   }
// }