import 'package:educourse/student_login/view/job_preperation/constants.dart';
import 'package:educourse/student_login/view/job_preperation/custom_cards.dart';
import 'package:educourse/student_login/view/job_preperation/gemini_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';

// import '../../constants.dart';
// import '../../services/gemini_service.dart';
// import '../../widgets/custom_cards.dart';

class QnALibraryCard extends StatelessWidget {
  const QnALibraryCard({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomFeatureCard(
      title: "HR & Technical Q&A Library",
      subtitle: "Generate fresh, non-repeated questions and suggested answers.",
      icon: Icons.lightbulb_outline_rounded,
      iconColor: kVioletColor,
      onTap: () => _showQnAModal(context),
      buttonText: "Browse Q&A",
    );
  }

  void _showQnAModal(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => const QnALibraryModal(),
    );
  }
}

class QnALibraryModal extends StatefulWidget {
  const QnALibraryModal({super.key});

  @override
  State<QnALibraryModal> createState() => _QnALibraryModalState();
}

class _QnALibraryModalState extends State<QnALibraryModal> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final List<String> _tabs = ['HR Questions', 'Technical Questions', 'Behavioral Questions'];
  List<QnAItem> _currentQnA = [];
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: _tabs.length, vsync: this);
    _tabController.addListener(_fetchQnA);
    _fetchQnA(); // Initial fetch
  }

  @override
  void dispose() {
    _tabController.removeListener(_fetchQnA);
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _fetchQnA() async {
    if (_tabController.indexIsChanging || _isLoading) return;

    final service = Provider.of<GeminiService>(context, listen: false);
    final type = _tabs[_tabController.index].split(' ')[0];

    setState(() {
      _isLoading = true;
      _currentQnA = [];
    });

    try {
      final qnaList = await service.fetchQnALibrary(type);
      setState(() => _currentQnA = qnaList);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Failed to load Q&A: $e')));
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.9,
      decoration: BoxDecoration(
        color: kPrimaryColor,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(25)),
      ),
      child: Column(
        children: [
          Padding(
            padding: kContentPadding.copyWith(bottom: 0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Dynamic Q&A Library", style: Theme.of(context).textTheme.titleLarge),
                IconButton(onPressed: () => Navigator.pop(context), icon: const Icon(Icons.close)),
              ],
            ),
          ),
          const Divider(),
          
          // Tab Bar
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            color: kPrimaryColor,
            child: TabBar(
              controller: _tabController,
              isScrollable: true,
              labelColor: kAccentColor,
              unselectedLabelColor: kMutedTextColor,
              indicatorColor: kAccentColor,
              tabs: _tabs.map((e) => Tab(text: e)).toList(),
            ),
          ),

          // Tab Content
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: _tabs.map((e) => _buildQnAList()).toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQnAList() {
    if (_isLoading) {
      return Center(child: CircularProgressIndicator(color: kAccentColor));
    }
    
    return ListView(
      padding: kContentPadding,
      children: [
        Text(
          "Fresh AI-Generated Questions for ${_tabs[_tabController.index].split(' ')[0]}",
          style: Theme.of(context).textTheme.titleMedium!.copyWith(color: kMutedTextColor),
        ),
        const SizedBox(height: 15),
        
        ..._currentQnA.asMap().entries.map((entry) {
          final qna = entry.value;
          return QuestionAnswerTile(qna: qna).animate().fadeIn(delay: (100 * entry.key).ms);
        }),
        
        const SizedBox(height: 20),
        SizedBox(
          width: double.infinity,
          child: OutlinedButton.icon(
            onPressed: _isLoading ? null : _fetchQnA,
            icon: const Icon(Icons.refresh_rounded),
            label: const Text("Generate New Set of Questions"),
          ),
        ),
        const SizedBox(height: 50),
      ],
    );
  }
}

class QuestionAnswerTile extends StatelessWidget {
  final QnAItem qna;
  const QuestionAnswerTile({super.key, required this.qna});

  @override
  Widget build(BuildContext context) {
    return CustomCard(
      padding: const EdgeInsets.all(0),
      child: ExpansionTile(
        tilePadding: kContentPadding.copyWith(top: 15, bottom: 15),
        childrenPadding: kContentPadding.copyWith(top: 0),
        iconColor: kAccentColor,
        collapsedIconColor: kAccentColor.withOpacity(0.7),
        title: Text(qna.question, style: Theme.of(context).textTheme.titleMedium),
        leading: Icon(Icons.quiz_rounded, color: kAccentColor),
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: kAccentColor.withOpacity(0.05),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: kAccentColor.withOpacity(0.1)),
            ),
            width: double.infinity,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("AI Suggested Answer:", style: Theme.of(context).textTheme.labelMedium!.copyWith(color: kAccentColor)),
                const SizedBox(height: 5),
                Text(qna.suggestedAnswer, style: Theme.of(context).textTheme.bodyMedium),
              ],
            ),
          )
        ],
      ),
    );
  }
}