import 'dart:async';
import 'dart:convert';
import 'dart:math'; // For AI Idea Generator
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shimmer/shimmer.dart';
import 'package:url_launcher/url_launcher.dart';

//==================================================================
// 1. APP ENTRY POINT (main.dart)
//==================================================================

// 🔹 --- App Colors ---
class AppColors {
  // 🔹 MODIFIED: Using your requested colors
  static const Color appBarColor = Color.fromARGB(255, 4, 30, 68);
  static const Color primaryButtonColor = Color.fromARGB(255, 4, 30, 68);
  static const Color scaffoldBackground = Color(0xFFF8F9FB); // White background
  static const Color cardColor = Colors.white;
  static const Color titleBlack = Colors.black87;
  static const Color textGrey = Colors.black54;
  static const Color textWhite = Colors.white;
}

// void main() {
//   runApp(const IndustryExplore());
// }

class IndustryExplore extends StatelessWidget {
  const IndustryExplore({super.key});

  @override
  Widget build(BuildContext context) {
    // Set up all the providers for the app
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => HomeProvider()),
        ChangeNotifierProvider(create: (_) => SavedProvider()),
        ChangeNotifierProvider(create: (_) => DetailsProvider()),
      ],
      child: MaterialApp(
        title: 'Industry ShowCase',
        debugShowCheckedModeBanner: false,
        theme: _buildAppTheme(),
        // 🔹 MODIFIED: Removed MainScreen, starts at HomeScreen
        home: const HomeScreen(),
      ),
    );
  }

  // 🔹 --- App Visual Style ---
  ThemeData _buildAppTheme() {
    // 🔹 MODIFIED: Using a light base theme
    final base = ThemeData.light();
    return base.copyWith(
      primaryColor: AppColors.appBarColor,
      scaffoldBackgroundColor: AppColors.scaffoldBackground,

      // 🔹 AppBar
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.appBarColor, // Dark purple
        elevation: 0,
        titleTextStyle: GoogleFonts.poppins(
          color: AppColors.textWhite, // White title
          fontSize: 20,
          fontWeight: FontWeight.w600,
        ),
        iconTheme: const IconThemeData(
          color: AppColors.textWhite,
        ), // White back arrow
      ),

      // 🔹 Card
      cardTheme: CardThemeData(
        color: AppColors.cardColor,
        // 🔹 MODIFIED: Increased elevation and shadow darkness
        elevation: 6,
        shadowColor: Colors.black.withOpacity(0.1),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),

      // 🔹 Buttons
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primaryButtonColor, // Dark purple
          foregroundColor: AppColors.textWhite,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          textStyle: GoogleFonts.poppins(fontWeight: FontWeight.w600),
        ),
      ),

      // 🔹 Floating Action Button
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: AppColors.primaryButtonColor,
        foregroundColor: Colors.white,
      ),

      // 🔹 Tab Bar (on dark purple background)
      tabBarTheme: TabBarThemeData(
        labelColor: AppColors.textWhite,
        unselectedLabelColor: Colors.white.withOpacity(0.7),
        indicator: const UnderlineTabIndicator(
          borderSide: BorderSide(color: Colors.white, width: 2),
        ),
        labelStyle: GoogleFonts.poppins(fontWeight: FontWeight.w600),
        unselectedLabelStyle: GoogleFonts.poppins(),
      ),

      // 🔹 Text
      textTheme: GoogleFonts.poppinsTextTheme(base.textTheme).copyWith(
        // Set default text to be black/grey
        titleLarge: GoogleFonts.poppins(color: AppColors.titleBlack),
        bodyMedium: GoogleFonts.poppins(color: AppColors.textGrey),
      ),
    );
  }
}

// 🔹 REMOVED: GradientBackground. App now uses a solid white background.

//==================================================================
// 2. MODELS (lib/models/)
//==================================================================

// --- lib/models/github_repo.dart ---

class GithubRepo {
  final int id;
  final String name;
  final String fullName;
  final String description;
  final int stars;
  final int forks;
  final String language;
  final String htmlUrl;
  final Owner owner;

  GithubRepo({
    required this.id,
    required this.name,
    required this.fullName,
    required this.description,
    required this.stars,
    required this.forks,
    required this.language,
    required this.htmlUrl,
    required this.owner,
  });

  factory GithubRepo.fromJson(Map<String, dynamic> json) {
    return GithubRepo(
      id: json['id'],
      name: json['name'] ?? 'No Name',
      fullName: json['full_name'] ?? '',
      description: json['description'] ?? 'No description available.',
      stars: json['stargazers_count'] ?? 0,
      forks: json['forks_count'] ?? 0,
      language: json['language'] ?? 'Unknown',
      htmlUrl: json['html_url'] ?? '',
      owner: Owner.fromJson(json['owner']),
    );
  }

  // 🔹 Helper to convert a detailed model back to a simple one
  factory GithubRepo.fromDetails(RepoDetails details) {
    return GithubRepo(
      id: details.id,
      name: details.name,
      fullName: details.fullName,
      description: details.description,
      stars: details.stars,
      forks: details.forks,
      language: details.language,
      htmlUrl: details.htmlUrl,
      owner: details.owner,
    );
  }
}

class Owner {
  final String login;
  final String avatarUrl;

  Owner({required this.login, required this.avatarUrl});

  factory Owner.fromJson(Map<String, dynamic> json) {
    return Owner(
      login: json['login'] ?? 'Unknown',
      avatarUrl:
          json['avatar_url'] ?? 'https://github.com/identicons/default.png',
    );
  }
}

// --- lib/models/repo_details.dart ---

class RepoDetails {
  final int id;
  final String name;
  final String fullName;
  final String description;
  final int stars;
  final int forks;
  final int openIssues;
  final String language;
  final String htmlUrl;
  final Owner owner;
  final String updatedAt;

  RepoDetails({
    required this.id,
    required this.name,
    required this.fullName,
    required this.description,
    required this.stars,
    required this.forks,
    required this.openIssues,
    required this.language,
    required this.htmlUrl,
    required this.owner,
    required this.updatedAt,
  });

  factory RepoDetails.fromJson(Map<String, dynamic> json) {
    return RepoDetails(
      id: json['id'],
      name: json['name'] ?? 'No Name',
      fullName: json['full_name'] ?? '',
      description: json['description'] ?? 'No description available.',
      stars: json['stargazers_count'] ?? 0,
      forks: json['forks_count'] ?? 0,
      openIssues: json['open_issues_count'] ?? 0,
      language: json['language'] ?? 'Unknown',
      htmlUrl: json['html_url'] ?? '',
      owner: Owner.fromJson(json['owner']),
      updatedAt: json['updated_at'] ?? '',
    );
  }
}

//==================================================================
// 3. SERVICES (lib/services/)
//==================================================================

// --- lib/services/github_service.dart ---

class GithubService {
  static const String _baseUrl = "https://api.github.com";

  /// 🔐 GitHub token is injected securely using --dart-define
  static const String _githubToken = String.fromEnvironment(
    'GITHUB_TOKEN',
    defaultValue: '',
  );

  Map<String, String> get _headers {
    final headers = {"Accept": "application/vnd.github.v3+json"};

    // Add Authorization header ONLY if token exists
    if (_githubToken.isNotEmpty) {
      headers["Authorization"] = "Bearer $_githubToken";
    }

    return headers;
  }

  // 🔹 Fetches a list of repositories (for search and tabs)
  Future<List<GithubRepo>> searchRepositories({
    required String query,
    String sort = 'stars',
    int page = 1,
    int perPage = 20,
  }) async {
    final url = Uri.parse(
      "$_baseUrl/search/repositories?q=$query&sort=$sort&page=$page&per_page=$perPage",
    );

    try {
      final response = await http.get(url, headers: _headers);

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final List items = data['items'];
        return items.map((item) => GithubRepo.fromJson(item)).toList();
      } else {
        throw Exception(
          "Failed to load repositories. Status code: ${response.statusCode}",
        );
      }
    } catch (e) {
      throw Exception("Failed to load repositories: $e");
    }
  }

  // 🔹 Fetches details for a single repository
  Future<RepoDetails> getRepoDetails(String owner, String repoName) async {
    final url = Uri.parse("$_baseUrl/repos/$owner/$repoName");

    try {
      final response = await http.get(url, headers: _headers);

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return RepoDetails.fromJson(data);
      } else {
        throw Exception(
          "Failed to load repository details. Status code: ${response.statusCode}",
        );
      }
    } catch (e) {
      throw Exception("Failed to load repository details: $e");
    }
  }

  // 🔹 Fetches a list of repos from a list of full names (for saved page)
  Future<List<GithubRepo>> getReposFromFullNames(List<String> fullNames) async {
    List<GithubRepo> repos = [];
    for (String fullName in fullNames) {
      try {
        final parts = fullName.split('/');
        if (parts.length == 2) {
          // We fetch the full details but parse it back into a GithubRepo
          // This ensures the data is live, as requested.
          final details = await getRepoDetails(parts[0], parts[1]);
          repos.add(GithubRepo.fromDetails(details));
        }
      } catch (e) {
        print("Failed to fetch saved repo $fullName: $e");
        // Silently fail for one repo and continue with others
      }
    }
    return repos;
  }
}

// --- lib/services/local_storage_service.dart ---

class LocalStorageService {
  static const String _savedKey = 'saved_repos';

  Future<List<String>> getSavedRepos() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(_savedKey) ?? [];
  }

  Future<void> saveRepo(String repoFullName) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> saved = await getSavedRepos();
    if (!saved.contains(repoFullName)) {
      saved.add(repoFullName);
      await prefs.setStringList(_savedKey, saved);
    }
  }

  Future<void> removeRepo(String repoFullName) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> saved = await getSavedRepos();
    saved.remove(repoFullName);
    await prefs.setStringList(_savedKey, saved);
  }

  Future<bool> isRepoSaved(String repoFullName) async {
    List<String> saved = await getSavedRepos();
    return saved.contains(repoFullName);
  }
}

//==================================================================
// 4. PROVIDERS (lib/providers/)
//==================================================================

// --- lib/providers/home_provider.dart ---

class HomeProvider extends ChangeNotifier {
  final GithubService _githubService = GithubService();

  // ⭐ ⭐ ⭐ ⭐ ⭐
  // 🔹 FIXED: Added searchController for the "Generate Ideas" feature
  // ⭐ ⭐ ⭐ ⭐ ⭐
  final TextEditingController searchController = TextEditingController();

  List<GithubRepo> _repositories = [];
  List<GithubRepo> get repositories => _repositories;

  List<GithubRepo> _recommendations = [];
  List<GithubRepo> get recommendations => _recommendations;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  String _selectedTab = "CS / IT";
  String get selectedTab => _selectedTab;

  String _sortOption = "stars";
  String get sortOption => _sortOption;

  String _searchTerm = "";
  String _lastSearchTerm = "flutter"; // For initial recommendations

  HomeProvider() {
    // Initial fetch when app starts
    fetchRepositories();
    fetchRecommendations();
  }

  // 🔹 Builds the correct query based on tabs or search
  String _buildQuery() {
    if (_searchTerm.isNotEmpty) {
      return _searchTerm;
    }
    switch (_selectedTab) {
      case "Mechanical":
        return "mechanical+engineering+project";
      case "Electronics":
        return "electronics+project";
      case "Civil":
        return "civil+engineering+project";
      case "AI & Robotics":
        return "ai+robotics+project";
      case "CS / IT":
      default:
        return "computer+science+project";
    }
  }

  void setSortOption(String newSort) {
    _sortOption = newSort;
    notifyListeners();
    fetchRepositories(); // Re-fetch with new sorting
  }

  void setSelectedTab(String newTab) {
    _selectedTab = newTab;
    _searchTerm = ""; // Clear search when changing tabs
    searchController.clear(); // 🔹 FIXED: Clear controller text
    notifyListeners();
    fetchRepositories();
  }

  void setSearchTerm(String newSearch) {
    _searchTerm = newSearch;
    // 🔹 FIXED: Update controller text if it's different
    if (searchController.text != newSearch) {
      searchController.text = newSearch;
    }
    notifyListeners();
    // Don't fetch on every keystroke, wait for user to submit
  }

  // 🔹 Main data fetching function
  Future<void> fetchRepositories() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final query = _buildQuery();
      _repositories = await _githubService.searchRepositories(
        query: query,
        sort: _sortOption,
      );
      _lastSearchTerm = query; // Save for recommendations
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // 🔹 Fetches recommendations based on the last search
  Future<void> fetchRecommendations() async {
    try {
      // Fetch by "updated" to get different results
      _recommendations = await _githubService.searchRepositories(
        query: _lastSearchTerm,
        sort: "updated",
        perPage: 5,
      );
    } catch (e) {
      // Don't show an error, just fail silently
      print("Failed to load recommendations: $e");
      _recommendations = [];
    }
    notifyListeners();
  }
}

// --- lib/providers/saved_provider.dart ---

class SavedProvider extends ChangeNotifier {
  final LocalStorageService _storageService = LocalStorageService();
  final GithubService _githubService = GithubService();

  List<GithubRepo> _savedRepositories = [];
  List<GithubRepo> get savedRepositories => _savedRepositories;

  List<String> _savedRepoIds = [];

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  // 🔹 Check if a repo is saved (for the heart icon)
  bool isRepoSaved(String repoFullName) {
    return _savedRepoIds.contains(repoFullName);
  }

  // 🔹 Load all saved projects
  Future<void> loadSavedProjects() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final idStrings = await _storageService.getSavedRepos();
      _savedRepoIds = idStrings;

      // As requested, fetch live data for all saved repos
      _savedRepositories = await _githubService.getReposFromFullNames(
        idStrings,
      );
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // 🔹 Save a new project
  Future<void> saveProject(GithubRepo repo) async {
    try {
      await _storageService.saveRepo(repo.fullName);
      _savedRepositories.add(repo);
      _savedRepoIds.add(repo.fullName);
      notifyListeners();
    } catch (e) {
      _errorOnSave(e);
    }
  }

  // 🔹 Remove a project
  Future<void> removeProject(GithubRepo repo) async {
    try {
      await _storageService.removeRepo(repo.fullName);
      _savedRepositories.removeWhere((r) => r.id == repo.id);
      _savedRepoIds.remove(repo.fullName);
      notifyListeners();
    } catch (e) {
      _errorOnSave(e);
    }
  }

  // 🔹 Toggle save state
  Future<void> toggleSave(GithubRepo repo) async {
    if (isRepoSaved(repo.fullName)) {
      await removeProject(repo);
    } else {
      await saveProject(repo);
    }
  }

  void _errorOnSave(Object e) {
    // This is a non-critical error, just print to console
    print("Failed to save/remove project: $e");
  }
}

// --- lib/providers/details_provider.dart ---

class DetailsProvider extends ChangeNotifier {
  final GithubService _githubService = GithubService();

  RepoDetails? _repoDetails;
  RepoDetails? get repoDetails => _repoDetails;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  Future<void> fetchDetails(String owner, String repoName) async {
    _isLoading = true;
    _errorMessage = null;
    _repoDetails = null;
    notifyListeners();

    try {
      _repoDetails = await _githubService.getRepoDetails(owner, repoName);
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}

//==================================================================
// 5. SCREENS (lib/screens/)
//==================================================================

// --- lib/screens/main_screen.dart ---
// 🔹 REMOVED: This file is no longer needed as we start with HomeScreen.

// --- lib/screens/home/home_screen.dart ---

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 🔹 MODIFIED: Background is now white
      backgroundColor: AppColors.scaffoldBackground,
      appBar: AppBar(
        title: const Text("Industry ShowCase", textAlign: TextAlign.left),
        centerTitle: false,
        // 🔹 MODIFIED: Removed profile button
        actions: [
          // 🔹 ADDED: Button to go to Saved screen
          IconButton(
            icon: const Icon(Icons.bookmark),
            tooltip: "Saved Projects",
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const SavedScreen()),
              );
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Column(
        children: [
          // 🔹 Search and Tabs
          _buildHeader(context),

          // 🔹 Project List
          Expanded(
            child: Consumer<HomeProvider>(
              builder: (context, provider, child) {
                if (provider.isLoading && provider.repositories.isEmpty) {
                  return const LoadingShimmer(
                    isDark: false,
                  ); // 🔹 Light shimmer
                }
                if (provider.errorMessage != null) {
                  return ErrorDisplay(
                    message: provider.errorMessage!,
                    onRetry: () => provider.fetchRepositories(),
                    isDark: false, // 🔹 Light error display
                  );
                }
                if (provider.repositories.isEmpty) {
                  return const Center(
                    child: Text(
                      "No projects found. Try a different search.",
                      style: TextStyle(color: AppColors.textGrey),
                    ),
                  );
                }

                // ⭐ ⭐ ⭐ ⭐ ⭐
                // 🔹 FIXED: This is the new, correct layout
                // ⭐ ⭐ ⭐ ⭐ ⭐
                return ListView.builder(
                  padding: const EdgeInsets.all(16),
                  // 🔹 +1 to add the recommendation section at the end
                  itemCount: provider.repositories.length + 1,
                  itemBuilder: (context, index) {
                    // 🔹 This is the last item, show recommendations
                    if (index == provider.repositories.length) {
                      return _buildRecommendedSection(context);
                    }

                    // 🔹 This is a normal repo card
                    final repo = provider.repositories[index];
                    return RepoCard(repo: repo);
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // 🔹 Header containing Search, Tabs, and Sort
  Widget _buildHeader(BuildContext context) {
    final provider = context.read<HomeProvider>();

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        color: AppColors.appBarColor,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(20),
          bottomRight: Radius.circular(20),
        ),
      ),
      child: Column(
        children: [
          // 🔹 Search Bar
          TextField(
            // 🔹 FIXED: Use the controller from the provider
            controller: provider.searchController,
            style: const TextStyle(color: AppColors.titleBlack),
            onChanged: provider.setSearchTerm,
            onSubmitted: (_) => provider.fetchRepositories(),
            decoration: InputDecoration(
              hintText: "Search engineering projects...",
              hintStyle: const TextStyle(color: AppColors.textGrey),
              prefixIcon: const Icon(Icons.search, color: AppColors.textGrey),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const SizedBox(height: 16),

          // 🔹 Sorting Dropdown
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: provider.sortOption,
                    icon: const Icon(Icons.sort, color: Colors.white),
                    dropdownColor: AppColors.primaryButtonColor,
                    style: const TextStyle(color: Colors.white),
                    onChanged: (String? newValue) {
                      if (newValue != null) {
                        provider.setSortOption(newValue);
                      }
                    },
                    items:
                        <String>[
                          'stars',
                          'updated',
                          'forks',
                        ].map<DropdownMenuItem<String>>((String value) {
                          return DropdownMenuItem<String>(
                            value: value,
                            child: Text(
                              value == 'stars'
                                  ? 'Most Starred'
                                  : value == 'updated'
                                  ? 'Recently Updated'
                                  : 'Most Forked',
                              style: GoogleFonts.poppins(color: Colors.white),
                            ),
                          );
                        }).toList(),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),

          // 🔹 Tab Bar
          DefaultTabController(
            length: 5,
            child: TabBar(
              isScrollable: true,
              onTap: (index) {
                const tabs = [
                  "CS / IT",
                  "Mechanical",
                  "Electronics",
                  "Civil",
                  "AI & Robotics",
                ];
                provider.setSelectedTab(tabs[index]);
              },
              tabs: const [
                Tab(text: "💻 CS / IT"),
                Tab(text: "⚙ Mechanical"),
                Tab(text: "🧩 Electronics"),
                Tab(text: "🏗 Civil"),
                Tab(text: "🤖 AI & Robotics"),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // 🔹 Horizontal list for recommendations
  Widget _buildRecommendedSection(BuildContext context) {
    return Consumer<HomeProvider>(
      builder: (context, provider, child) {
        if (provider.recommendations.isEmpty) {
          return const SizedBox.shrink();
        }

        // 🔹 FIXED: Get screen width for dynamic card sizing
        final screenWidth = MediaQuery.of(context).size.width;
        // Calculate card width to match the main list (screen width - horizontal padding)
        final cardWidth = screenWidth - 32; // 16 padding on each side

        return Container(
          // 🔹 MODIFIED: Light background for this section
          padding: const EdgeInsets.only(top: 16), // Padding only at the top
          color: AppColors.scaffoldBackground,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Text(
                  "Recommended for You",
                  style: GoogleFonts.poppins(
                    color: AppColors.titleBlack,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              // 🔹 FIXED: Set a consistent height for the horizontal list
              SizedBox(
                height: 230, // 🔹 SET a new, consistent height
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: provider.recommendations.length,
                  // 🔹 Add padding to the list itself
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemBuilder: (context, index) {
                    final repo = provider.recommendations[index];
                    // 🔹 FIXED: Make card width dynamic (Screen width - padding)
                    return Container(
                      width: cardWidth, // 🔹 Use dynamic width
                      margin: const EdgeInsets.only(
                        right: 16,
                      ), // 🔹 Add spacing
                      child: RepoCard(repo: repo),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

// --- lib/screens/saved/saved_screen.dart ---

class SavedScreen extends StatelessWidget {
  const SavedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 🔹 MODIFIED: White background
      backgroundColor: AppColors.scaffoldBackground,
      appBar: AppBar(title: const Text("Saved Projects")),
      body: Consumer<SavedProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading) {
            return const LoadingShimmer(isDark: false); // 🔹 Light shimmer
          }
          if (provider.errorMessage != null) {
            return ErrorDisplay(
              message: provider.errorMessage!,
              onRetry: () => provider.loadSavedProjects(),
              isDark: false, // 🔹 Light error
            );
          }
          if (provider.savedRepositories.isEmpty) {
            return const Center(
              child: Text(
                "You haven't saved any projects yet.\nTap the ❤ on a project to save it.",
                textAlign: TextAlign.center,
                style: TextStyle(color: AppColors.textGrey, height: 1.5),
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: provider.savedRepositories.length,
            itemBuilder: (context, index) {
              final repo = provider.savedRepositories[index];
              return RepoCard(
                repo: repo,
                // Add a dismissible for easy removal
                onDismissed: () {
                  provider.removeProject(repo);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("${repo.name} removed from saved.")),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}

// --- lib/screens/details/details_screen.dart ---

class DetailsScreen extends StatefulWidget {
  final String owner;
  final String repoName;

  const DetailsScreen({super.key, required this.owner, required this.repoName});

  @override
  State<DetailsScreen> createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<DetailsScreen> {
  @override
  void initState() {
    super.initState();
    // Fetch details when the screen is first built
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<DetailsProvider>().fetchDetails(
        widget.owner,
        widget.repoName,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 🔹 MODIFIED: White background
      backgroundColor: AppColors.scaffoldBackground,
      appBar: AppBar(title: Text(widget.repoName)),
      body: Consumer<DetailsProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading) {
            return const LoadingShimmer(isDark: false); // 🔹 Light shimmer
          }
          if (provider.errorMessage != null) {
            return ErrorDisplay(
              message: provider.errorMessage!,
              onRetry:
                  () => provider.fetchDetails(widget.owner, widget.repoName),
              isDark: false, // 🔹 Light error
            );
          }
          if (provider.repoDetails == null) {
            return const Center(child: Text("Project not found."));
          }

          final repo = provider.repoDetails!;
          return _buildDetailsBody(context, repo);
        },
      ),
    );
  }

  Widget _buildDetailsBody(BuildContext context, RepoDetails repo) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 🔹 Header Card
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        backgroundImage: NetworkImage(repo.owner.avatarUrl),
                        radius: 20,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          repo.fullName,
                          style: GoogleFonts.poppins(
                            color: AppColors.titleBlack,
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    repo.description,
                    style: GoogleFonts.poppins(
                      color: AppColors.textGrey,
                      fontSize: 15,
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // 🔹 Stats Grid
          GridView(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              // ⭐ ⭐ ⭐ ⭐ ⭐
              // 🔹 FIXED: Changed from 2.5 to 2.0 to make cards taller
              // ⭐ ⭐ ⭐ ⭐ ⭐
              childAspectRatio: 2.0,
            ),
            children: [
              _buildStatCard("⭐ Stars", repo.stars.toString()),
              _buildStatCard("🍴 Forks", repo.forks.toString()),
              _buildStatCard("🐞 Issues", repo.openIssues.toString()),
              _buildStatCard("🗣 Language", repo.language),
            ],
          ),
          const SizedBox(height: 20),

          // 🔹 Action Buttons
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              icon: const Icon(Icons.open_in_new),
              label: const Text("Open on GitHub"),
              onPressed: () => _launchURL(repo.htmlUrl),
            ),
          ),
          const SizedBox(height: 12),
          // SizedBox(
          //   width: double.infinity,
          //   child: ElevatedButton.icon(
          //     icon: const Icon(Icons.lightbulb_outline),
          //     label: const Text("Generate Similar Ideas"),
          //     style: ElevatedButton.styleFrom(
          //       backgroundColor: Colors.blueGrey,
          //     ),
          //     onPressed: () {
          //       // Show the simulated AI Idea Generator
          //   showModalBottomSheet(
          //         context: context,
          //         isScrollControlled: true,
          //         backgroundColor: Colors.transparent,
          //         builder: (_) => AiIdeaGeneratorSheet(repo: repo),
          //       );
          //     },
          //   ),
          // ),
        ],
      ),
    );
  }

  Widget _buildStatCard(String title, String value) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              title,
              style: GoogleFonts.poppins(
                color: AppColors.textGrey,
                fontSize: 14,
              ),
            ),
            Text(
              value,
              style: GoogleFonts.poppins(
                color: AppColors.titleBlack,
                fontSize: 18,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _launchURL(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Could not launch $url')));
    }
  }
}

// --- lib/screens/details/ai_idea_generator.dart ---

// 🔹 This is the simulated AI logic
class AiIdeaGenerator {
  static List<Map<String, String>> generate(String repoName) {
    final rand = Random();
    final keywords = ['AI', 'ML', 'Vision', 'NLP', 'Data', 'Bot', 'Agent'];
    final projectTypes = [
      'Analyzer',
      'Detector',
      'Generator',
      'Chatbot',
      'Simulator',
    ];

    // Make some simple, dynamic ideas based on keywords
    String term = "Project";
    if (repoName.toLowerCase().contains('ai')) term = "ML Model";
    if (repoName.toLowerCase().contains('web')) term = "Web App";
    if (repoName.toLowerCase().contains('bot')) term = "Chatbot";

    List<Map<String, String>> ideas = [];
    for (int i = 0; i < 3; i++) {
      String keyword = keywords[rand.nextInt(keywords.length)];
      String type = projectTypes[rand.nextInt(projectTypes.length)];
      ideas.add({
        "title": "A new $keyword $type",
        "description":
            "An advanced $term that uses $keyword to create a new $type for solving real-world problems.",
      });
    }
    return ideas;
  }
}

// 🔹 This is the Bottom Sheet UI
class AiIdeaGeneratorSheet extends StatelessWidget {
  final RepoDetails repo;
  const AiIdeaGeneratorSheet({super.key, required this.repo});

  @override
  Widget build(BuildContext context) {
    final ideas = AiIdeaGenerator.generate(repo.name);

    return DraggableScrollableSheet(
      initialChildSize: 0.6,
      minChildSize: 0.4,
      maxChildSize: 0.9,
      builder: (_, controller) {
        return Container(
          // 🔹 MODIFIED: Light UI
          decoration: const BoxDecoration(
            color: AppColors.cardColor,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: Column(
            children: [
              // Handle
              Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              Text(
                "AI Project Ideas",
                style: GoogleFonts.poppins(
                  color: AppColors.titleBlack,
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                "Based on '${repo.name}'",
                style: const TextStyle(color: AppColors.textGrey, fontSize: 14),
              ),
              const SizedBox(height: 16),
              // List of ideas
              Expanded(
                child: ListView.builder(
                  controller: controller,
                  padding: const EdgeInsets.all(16),
                  itemCount: ideas.length,
                  itemBuilder: (context, index) {
                    final idea = ideas[index];
                    return Card(
                      color: AppColors.scaffoldBackground,
                      elevation: 0,
                      margin: const EdgeInsets.only(bottom: 12),
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              idea['title']!,
                              style: const TextStyle(
                                color: AppColors.titleBlack,
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              idea['description']!,
                              style: const TextStyle(
                                color: AppColors.textGrey,
                                fontSize: 14,
                              ),
                            ),
                            const SizedBox(height: 12),
                            Align(
                              alignment: Alignment.centerRight,
                              child: ElevatedButton(
                                // ⭐ ⭐ ⭐ ⭐ ⭐
                                // 🔹 FIXED: This button now works
                                // ⭐ ⭐ ⭐ ⭐ ⭐
                                onPressed: () {
                                  // 1. Get the provider
                                  final homeProvider =
                                      context.read<HomeProvider>();

                                  // 2. Set the new search term
                                  homeProvider.setSearchTerm(idea['title']!);

                                  // 3. Pop the Bottom Sheet
                                  Navigator.pop(context);

                                  // 4. Pop the Details Screen to go back to Home
                                  Navigator.pop(context);
                                },
                                child: const Text("Explore Similar"),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

//==================================================================
// 6. WIDGETS (lib/widgets/)
//==================================================================

// --- lib/widgets/repo_card.dart ---

class RepoCard extends StatelessWidget {
  final GithubRepo repo;
  final VoidCallback? onDismissed; // For saved screen

  const RepoCard({super.key, required this.repo, this.onDismissed});

  @override
  Widget build(BuildContext context) {
    // We use Consumer here to get the latest save state
    final savedProvider = context.watch<SavedProvider>();
    final isSaved = savedProvider.isRepoSaved(repo.fullName);

    final cardContent = Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () {
          // Navigate to details screen
          Navigator.push(
            context,
            MaterialPageRoute(
              builder:
                  (context) => DetailsScreen(
                    owner: repo.owner.login,
                    repoName: repo.name,
                  ),
            ),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 🔹 Row 1: Avatar, Name, Save Icon
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    backgroundImage: NetworkImage(repo.owner.avatarUrl),
                    radius: 20,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          repo.name,
                          style: GoogleFonts.poppins(
                            color: AppColors.titleBlack,
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          repo.owner.login,
                          style: GoogleFonts.poppins(
                            color: AppColors.textGrey,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                  // 🔹 Save Icon Button
                  IconButton(
                    icon: Icon(
                      isSaved ? Icons.bookmark : Icons.bookmark_border,
                      color:
                          isSaved ? AppColors.appBarColor : AppColors.textGrey,
                    ),
                    onPressed: () {
                      context.read<SavedProvider>().toggleSave(repo);
                    },
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // 🔹 Row 2: Description
              // ⭐ ⭐ ⭐ ⭐ ⭐
              // 🔹 FIXED: Added a SizedBox to make all card heights consistent
              // ⭐ ⭐ ⭐ ⭐ ⭐
              SizedBox(
                height: 45, // Height for ~2 lines of text
                child: Text(
                  repo.description,
                  style: GoogleFonts.poppins(
                    color: AppColors.textGrey,
                    fontSize: 14,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(height: 16),

              // 🔹 Row 3: Stats (Stars, Forks, Language)
              // ⭐ ⭐ ⭐ ⭐ ⭐
              // 🔹 FIXED: This is the new, correct layout to prevent overflow
              // ⭐ ⭐ ⭐ ⭐ ⭐
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // This Expanded contains all the stats
                  Expanded(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        // Each stat is flexible within the row
                        Flexible(
                          child: _buildStatIcon(
                            Icons.star_border,
                            repo.stars.toString(),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Flexible(
                          child: _buildStatIcon(
                            Icons.fork_right,
                            repo.forks.toString(),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Flexible(
                          child: _buildStatIcon(Icons.code, repo.language),
                        ),
                      ],
                    ),
                  ),
                  // This SizedBox provides spacing
                  const SizedBox(width: 8),
                  // This is the button, it is NOT expanded
                  SizedBox(
                    height: 45, // Smaller button
                    child: ElevatedButton(
                      onPressed: () => _launchURL(context, repo.htmlUrl),
                      // 🔹 FIXED: Shortened text to prevent overflow
                      child: const Text("View On GitHub"),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );

    if (onDismissed != null) {
      // 🔹 If onDismissed is provided, make the card swipeable
      return Dismissible(
        key: Key(repo.id.toString()),
        direction: DismissDirection.endToStart,
        onDismissed: (_) => onDismissed!(),
        background: Container(
          decoration: BoxDecoration(
            color: Colors.redAccent,
            borderRadius: BorderRadius.circular(12),
          ),
          margin: const EdgeInsets.only(bottom: 16),
          padding: const EdgeInsets.symmetric(horizontal: 20),
          alignment: Alignment.centerRight,
          child: const Icon(Icons.delete_outline, color: Colors.white),
        ),
        child: cardContent,
      );
    }

    return cardContent;
  }

  Widget _buildStatIcon(IconData icon, String text) {
    return Row(
      // 🔹 FIXED: Added MainAxisSize.min to help Flexible work
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: AppColors.textGrey, size: 16),
        const SizedBox(width: 4),
        // 🔹 FIXED: Wrapped text in Flexible to allow it to truncate
        Flexible(
          child: Text(
            text,
            style: GoogleFonts.poppins(
              color: AppColors.titleBlack,
              fontSize: 13,
              fontWeight: FontWeight.w500,
            ),
            // 🔹 ADDED: overflow and maxLines to prevent wrapping
            overflow: TextOverflow.ellipsis,
            maxLines: 1,
          ),
        ),
      ],
    );
  }

  void _launchURL(BuildContext context, String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Could not launch $url')));
    }
  }
}

// --- lib/widgets/loading_shimmer.dart ---

class LoadingShimmer extends StatelessWidget {
  final bool isDark;
  const LoadingShimmer({super.key, this.isDark = true});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: 5,
      itemBuilder: (context, index) {
        return Shimmer.fromColors(
          // 🔹 MODIFIED: Use light or dark shimmer
          baseColor: isDark ? Colors.grey[800]! : Colors.grey[300]!,
          highlightColor: isDark ? Colors.grey[700]! : Colors.grey[100]!,
          child: Card(
            margin: const EdgeInsets.only(bottom: 16),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      _buildShimmerBox(width: 40, height: 40, radius: 20),
                      const SizedBox(width: 12),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildShimmerBox(width: 150, height: 18),
                          const SizedBox(height: 6),
                          _buildShimmerBox(width: 100, height: 14),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  _buildShimmerBox(width: double.infinity, height: 14),
                  const SizedBox(height: 6),
                  _buildShimmerBox(width: 200, height: 14),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      _buildShimmerBox(width: 50, height: 14),
                      const SizedBox(width: 16),
                      _buildShimmerBox(width: 50, height: 14),
                      const SizedBox(width: 16),
                      _buildShimmerBox(width: 80, height: 14),
                      const Spacer(),
                      _buildShimmerBox(width: 100, height: 35),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildShimmerBox({
    required double width,
    required double height,
    double radius = 8,
  }) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Colors.white, // Shimmer will color this
        borderRadius: BorderRadius.circular(radius),
      ),
    );
  }
}

// --- lib/widgets/error_display.dart ---

class ErrorDisplay extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;
  final bool isDark; // 🔹 To control text color

  const ErrorDisplay({
    super.key,
    required this.message,
    required this.onRetry,
    this.isDark = true,
  });

  @override
  Widget build(BuildContext context) {
    // 🔹 MODIFIED: Text color is now dynamic
    final Color textColor = isDark ? Colors.white70 : AppColors.textGrey;
    final Color titleColor = isDark ? Colors.white : AppColors.titleBlack;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.cloud_off, color: textColor, size: 50),
            const SizedBox(height: 16),
            Text(
              "An error occurred",
              style: GoogleFonts.poppins(
                color: titleColor,
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              message,
              style: GoogleFonts.poppins(color: textColor, fontSize: 14),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              icon: const Icon(Icons.refresh),
              label: const Text("Retry"),
              onPressed: onRetry,
            ),
          ],
        ),
      ),
    );
  }
}
