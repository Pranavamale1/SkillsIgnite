import 'dart:async';
import 'dart:convert';
import 'dart:ui';
import 'package:flutter/material.dart';

// -------------------------------------------------------------------
// 🔹 DEPENDENCIES FOR UI & LOGIC
// -------------------------------------------------------------------
import 'package:google_fonts/google_fonts.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

// -------------------------------------------------------------------
// 🔹 DEPENDENCIES FOR CODE EDITOR (REMOVED)
// -------------------------------------------------------------------
// (No 'code_text_field' or 'highlight' packages are needed anymore)
// -------------------------------------------------------------------

//==================================================================
// 1. APP ENTRY POINT (main.dart)
//==================================================================

class AiMyApp extends StatelessWidget {
  const AiMyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => CodeRunnerProvider(),
      child: MaterialApp(
        title: 'Smart Code Runner',
        debugShowCheckedModeBanner: false,
        home: const AiCodeRunnerScreen(),
        // 🔹 MODIFIED: Apply the new light visual style
        builder: (context, child) {
          return AppVisualStyle.build(context, child);
        },
      ),
    );
  }
}

//==================================================================
// 2. APP VISUAL STYLE (AppVisualStyle.dart)
//==================================================================

class AppVisualStyle {
  // 🔹 NEW: "Unstop" Inspired Light Palette
  static const Color kPrimaryColor = Color.fromARGB(
    255,
    1,
    31,
    68,
  ); // Dark Blue from image
  static const Color kAccentBlue = Color.fromARGB(
    255,
    1,
    31,
    68,
  ); // Brighter accent
  static const Color kScaffoldBackground = Color(0xffF8F9FB); // Light Grey
  static const Color kCardColor = Color(0xffFFFFFF); // Pure White
  static const Color kBorderColor = Color(0xffE0E0E0); // Light Grey Border
  static const Color kErrorColor = Color(0xffD90429); // Bright Red
  static const Color kSuccessColor = Color(0xff22C55E);
  static const Color kConsoleColor = Color(
    0xffFFFFFF,
  ); // 🔹 MODIFIED: White console
  static const Color kConsoleTextPrimary = Color(
    0xff212529,
  ); // 🔹 MODIFIED: Black console text
  static const Color kTextPrimary = Color(0xff212529); // Dark Text
  static const Color kTextSecondary = Color(0xff6C757D); // Grey Text

  // 🔹 NEW: Build Method for applying visual styles
  static Widget build(BuildContext context, Widget? child) {
    return Theme(
      data: ThemeData(
        brightness: Brightness.light,
        primaryColor: const Color.fromARGB(
          255,
          1,
          31,
          68,
        ), // The main blue for the app
        scaffoldBackgroundColor: kScaffoldBackground,
        colorScheme: const ColorScheme.light(
          primary: Color.fromARGB(255, 1, 31, 68),
          secondary: Color.fromARGB(255, 1, 31, 68),
          background: kScaffoldBackground,
          surface: kCardColor,
          error: kErrorColor,
          onPrimary: Colors.white,
          onBackground: kTextPrimary,
          onSurface: kTextPrimary,
        ),

        // 🔹 NEW: Using Manrope font for a clean, modern feel
        textTheme: GoogleFonts.manropeTextTheme(
          const TextTheme(
            titleLarge: TextStyle(
              fontWeight: FontWeight.w700,
              color: kTextPrimary,
              fontSize: 24,
            ),
            titleMedium: TextStyle(
              fontWeight: FontWeight.w600,
              color: kTextPrimary,
              fontSize: 18,
            ),
            bodyMedium: TextStyle(
              color: kTextSecondary,
              height: 1.5,
              fontSize: 15,
            ),
            labelLarge: TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
          ),
        ),

        // 🔹 Define Card Styling
        cardColor: kCardColor,
        cardTheme: CardThemeData(
          color: kCardColor,
          elevation: 4,
          shadowColor: Colors.black.withOpacity(0.05),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          margin: EdgeInsets.zero,
        ),

        // 🔹 Define AppBar Styling
        appBarTheme: AppBarTheme(
          // 🔹 MODIFIED: Use the blue from your image
          backgroundColor: kPrimaryColor,
          elevation: 0,
          centerTitle: true,
          iconTheme: const IconThemeData(color: Colors.white),
          titleTextStyle: GoogleFonts.manrope(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Colors.white, // 🔹 "AI Code Runner" is white
          ),
        ),

        // 🔹 Define Button Styling
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Color.fromARGB(255, 1, 31, 68),
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            textStyle: GoogleFonts.manrope(
              fontWeight: FontWeight.w600,
              fontSize: 15,
            ),
            elevation: 2,
            shadowColor: kAccentBlue.withOpacity(0.3),
          ),
        ),

        // 🔹 Define Input (Dropdown) Styling
        inputDecorationTheme: const InputDecorationTheme(
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        ),

        // 🔹 Define TabBar Styling
        tabBarTheme: TabBarThemeData(
          labelColor: kAccentBlue,
          unselectedLabelColor: kTextSecondary,
          indicator: const UnderlineTabIndicator(
            borderSide: BorderSide(color: kAccentBlue, width: 3),
          ),
          indicatorSize: TabBarIndicatorSize.tab,
          labelStyle: GoogleFonts.manrope(
            fontWeight: FontWeight.w600,
            fontSize: 15,
          ),
          unselectedLabelStyle: GoogleFonts.manrope(
            fontWeight: FontWeight.w500,
            fontSize: 15,
          ),
        ),

        // 🔹 Define Chip Styling
        chipTheme: ChipThemeData(
          backgroundColor: Colors.white,
          selectedColor: kAccentBlue.withOpacity(0.1),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          side: BorderSide(color: kBorderColor),
          labelStyle: TextStyle(
            color: kTextSecondary,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
      child: child!,
    );
  }
}

//==================================================================
// 3. MODELS (models/)
//==================================================================

// --- lib/models/judge_language.dart ---
class JudgeLanguage {
  final int id;
  final String name;
  final String? version;

  JudgeLanguage({required this.id, required this.name, this.version});

  factory JudgeLanguage.fromJson(Map<String, dynamic> j) {
    return JudgeLanguage(id: j['id'], name: j['name'], version: j['version']);
  }
}

// --- lib/models/submission_history.dart ---
class SubmissionHistory {
  final String language;
  final int languageId;
  final String sourceCode;
  final String? stdout;
  final String? stderr;
  final String? compileOutput;
  final String? time;
  final String? memory;
  final DateTime timestamp;

  SubmissionHistory({
    required this.language,
    required this.languageId,
    required this.sourceCode,
    this.stdout,
    this.stderr,
    this.compileOutput,
    this.time,
    this.memory,
    required this.timestamp,
  });

  Map<String, dynamic> toJson() => {
    'language': language,
    'languageId': languageId,
    'sourceCode': sourceCode,
    'stdout': stdout,
    'stderr': stderr,
    'compileOutput': compileOutput,
    'time': time,
    'memory': memory,
    'timestamp': timestamp.toIso8601String(),
  };

  factory SubmissionHistory.fromJson(Map<String, dynamic> j) {
    return SubmissionHistory(
      language: j['language'],
      languageId: j['languageId'],
      sourceCode: j['sourceCode'],
      stdout: j['stdout'],
      stderr: j['stderr'],
      compileOutput: j['compileOutput'],
      time: j['time'],
      memory: j['memory'],
      timestamp: DateTime.parse(j['timestamp']),
    );
  }
}

//==================================================================
// 4. PROVIDER (providers/code_runner_provider.dart)
//==================================================================

class CodeRunnerProvider extends ChangeNotifier {
  // 🔹 Services
  final Judge0Service _judge0 = Judge0Service();
  final GeminiService _geminiService = GeminiService();
  final HistoryService _historyService = HistoryService();

  // 🔹 Controllers
  // 🔹 FIXED: Replaced CodeController with a standard TextEditingController
  final TextEditingController codeController = TextEditingController(
    text: "print('Hello Harshad!')",
  );

  // 🔹 State
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  bool _isLoadingLanguages = true;
  bool get isLoadingLanguages => _isLoadingLanguages;

  String? _languageError;
  String? get languageError => _languageError;

  bool _explainLoading = false;
  bool get explainLoading => _explainLoading;

  List<JudgeLanguage> _languages = [];
  List<JudgeLanguage> get languages => _languages;

  JudgeLanguage? _selectedLanguage;
  JudgeLanguage? get selectedLanguage => _selectedLanguage;

  List<SubmissionHistory> _history = [];
  List<SubmissionHistory> get history => _history;

  // 🔹 Result Fields
  String _output = "";
  String get output => _output;
  String _stderr = "";
  String get stderr => _stderr;
  String _compileOutput = "";
  String get compileOutput => _compileOutput;
  String _time = "";
  String get time => _time;
  String _memory = "";
  String get memory => _memory;
  String _aiExplanation = "";
  String get aiExplanation => _aiExplanation;

  // 🔹 Constructor
  CodeRunnerProvider() {
    loadInitialData();
  }

  // 🔹 Public Methods
  Future<void> loadInitialData() async {
    await loadHistory();
    await fetchLanguages();
  }

  Future<void> fetchLanguages() async {
    _isLoadingLanguages = true;
    _languageError = null;
    notifyListeners();

    try {
      _languages = await _judge0.getLanguages();
      if (_languages.isNotEmpty) {
        _selectedLanguage = _languages.firstWhere(
          (l) => l.name.toLowerCase().contains('python'),
          orElse: () => _languages.first,
        );
      } else {
        _languageError = "No languages returned from API.";
      }
    } catch (e) {
      _languageError =
          "Failed to load languages. Check your RapidAPI Key on line 417.";
    } finally {
      _isLoadingLanguages = false;
      notifyListeners();
    }
  }

  Future<void> runCode() async {
    if (_selectedLanguage == null) {
      _error = "No language selected";
      notifyListeners();
      return;
    }

    _setLoading(true);
    _clearOutputs();

    try {
      final result = await _judge0.runCode(
        _selectedLanguage!.id,
        codeController.text,
      );

      _output = result['stdout'] ?? "";
      _stderr = result['stderr'] ?? "";
      _compileOutput = result['compile_output'] ?? "";
      _time = result['time']?.toString() ?? "";
      _memory = result['memory']?.toString() ?? "";

      final historyItem = SubmissionHistory(
        language: _selectedLanguage!.name,
        languageId: _selectedLanguage!.id,
        sourceCode: codeController.text,
        stdout: _output,
        stderr: _stderr,
        compileOutput: _compileOutput,
        time: _time,
        memory: _memory,
        timestamp: DateTime.now(),
      );
      await _historyService.saveHistoryItem(historyItem);
      await loadHistory();
    } catch (e) {
      _error = "Run error: $e";
    } finally {
      _setLoading(false);
    }
  }

  Future<void> explainCode() async {
    if (_selectedLanguage == null) {
      _error = "No language selected";
      notifyListeners();
      return;
    }

    _setExplainLoading(true);
    _aiExplanation = "";
    try {
      _aiExplanation = await _geminiService.explainCode(
        _selectedLanguage!.name,
        codeController.text,
      );
    } catch (e) {
      _error = "AI Explain Error: Check your Gemini API Key on line 457.";
    } finally {
      _setExplainLoading(false);
    }
  }

  Future<void> loadHistory() async {
    _history = await _historyService.loadHistory();
    notifyListeners();
  }

  Future<void> clearHistory() async {
    await _historyService.clearHistory();
    await loadHistory();
  }

  void loadFromHistory(SubmissionHistory item) {
    codeController.text = item.sourceCode;

    _selectedLanguage = _languages.firstWhere(
      (l) => l.id == item.languageId,
      orElse: () => _languages.first,
    );

    _output = item.stdout ?? "";
    _stderr = item.stderr ?? "";
    _compileOutput = item.compileOutput ?? "";
    _time = item.time ?? "";
    _memory = item.memory ?? "";
    _aiExplanation = "";
    notifyListeners();
  }

  void onLanguageChanged(JudgeLanguage? newLang) {
    _selectedLanguage = newLang;
    notifyListeners();
  }

  void clearAll() {
    codeController.text = "";
    _clearOutputs();
    notifyListeners();
  }

  // 🔹 Private Helpers
  void _clearOutputs() {
    _output = "";
    _stderr = "";
    _compileOutput = "";
    _time = "";
    _memory = "";
    _aiExplanation = "";
    _error = null;
  }

  void _setLoading(bool val) {
    _isLoading = val;
    notifyListeners();
  }

  void _setExplainLoading(bool val) {
    _explainLoading = val;
    notifyListeners();
  }

  // 🔹 Error handling
  String? _error;
  String? get error => _error;
  void clearError() {
    _error = null;
  }

  // 🔹 Dispose the controller
  @override
  void dispose() {
    codeController.dispose();
    super.dispose();
  }
}

//==================================================================
// 5. SERVICES (services/)
//==================================================================

// --- lib/services/judge0_service.dart ---
class Judge0Service {
  // ❗❗❗ PASTE YOUR NEW RAPIDAPI KEY HERE ❗❗❗
  // 1. Go to https://rapidapi.com/judge0-CE/api/judge0-ce
  // 2. Generate a new key and paste it here
  static const String _HOST = 'judge0-ce.p.rapidapi.com';
  static const String _API_KEY =
      '5979d54148msha922974889b6255p1ca1b4jsncb6f5bd9a6a7';

  Future<List<JudgeLanguage>> getLanguages() async {
    if (_API_KEY == 'PASTE_YOUR_RAPIDAPI_KEY_HERE' || _API_KEY == '') {
      throw Exception("Please set _API_KEY in Judge0Service (line 417)");
    }
    final uri = Uri.https(_HOST, '/languages');
    final resp = await http.get(
      uri,
      headers: {'X-RapidAPI-Key': _API_KEY, 'X-RapidAPI-Host': _HOST},
    );

    if (resp.statusCode == 200) {
      final List<dynamic> parsed = jsonDecode(resp.body);
      final langs = parsed.map((e) => JudgeLanguage.fromJson(e)).toList();
      langs.sort((a, b) => a.name.compareTo(b.name));
      return langs;
    } else {
      throw Exception('Failed to fetch languages: ${resp.body}');
    }
  }

  Future<Map<String, dynamic>> runCode(
    int languageId,
    String sourceCode,
  ) async {
    final url = Uri.https(_HOST, '/submissions', {
      'base64_encoded': 'false',
      'wait': 'true',
    });

    final body = jsonEncode({
      'language_id': languageId,
      'source_code': sourceCode,
    });

    final resp = await http.post(
      url,
      headers: {
        'Content-Type': 'application/json',
        'X-RapidAPI-Key': _API_KEY,
        'X-RapidAPI-Host': _HOST,
      },
      body: body,
    );

    if (resp.statusCode == 201 || resp.statusCode == 200) {
      return jsonDecode(resp.body);
    } else {
      throw Exception('Judge0 failed: ${resp.statusCode} ${resp.body}');
    }
  }
}

// --- lib/services/gemini_service.dart ---
class GeminiService {
  // ❗❗❗ PASTE YOUR NEW GEMINI API KEY HERE ❗❗❗
  // 1. Go to https://aistudio.google.com/app/apikey
  // 2. Generate a new key and paste it here
  static const String _API_KEY = 'GEMINI_API_KEY_REDACTED';

  Future<String> explainCode(String languageName, String code) async {
    if (_API_KEY == 'PASTE_YOUR_GEMINI_API_KEY_HERE' || _API_KEY == '') {
      throw Exception("Please set _API_KEY in GeminiService (line 457)");
    }

    final prompt =
        "Explain the following $languageName code snippet line-by-line. "
        "If there are errors or potential issues, mention them and provide corrected code if needed. "
        "Be concise and give a short example usage if applicable.\n\nCode:\n$code";

    final url = Uri.https(
      'generativelanguage.googleapis.com',
      '/v1beta/models/gemini-2.5-flash:generateContent',
      {'key': _API_KEY},
    );

    final body = jsonEncode({
      "contents": [
        {
          "parts": [
            {"text": prompt},
          ],
        },
      ],
    });

    final resp = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: body,
    );

    if (resp.statusCode == 200) {
      final r = jsonDecode(resp.body);
      return r['candidates']?[0]?['content']?['parts']?[0]?['text'] ??
          "No explanation found.";
    } else {
      final errorData = jsonDecode(resp.body);
      throw Exception(
        'Gemini error ${resp.statusCode}: ${errorData['error']?['message'] ?? resp.body}',
      );
    }
  }
}

// --- lib/services/history_service.dart ---
class HistoryService {
  static const String _historyKey = 'submission_history';

  Future<void> saveHistoryItem(SubmissionHistory item) async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList(_historyKey) ?? <String>[];
    list.insert(0, jsonEncode(item.toJson()));
    // keep last 50
    final truncated = list.take(50).toList();
    await prefs.setStringList(_historyKey, truncated);
  }

  Future<List<SubmissionHistory>> loadHistory() async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList(_historyKey) ?? <String>[];
    return list.map((s) => SubmissionHistory.fromJson(jsonDecode(s))).toList();
  }

  Future<void> clearHistory() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_historyKey);
  }
}

//==================================================================
// 6. SCREEN (screens/ai_code_runner_screen.dart)
//==================================================================

class AiCodeRunnerScreen extends StatefulWidget {
  const AiCodeRunnerScreen({super.key});
  @override
  State<AiCodeRunnerScreen> createState() => _AiCodeRunnerScreenState();
}

class _AiCodeRunnerScreenState extends State<AiCodeRunnerScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<CodeRunnerProvider>().addListener(_handleProviderErrors);
    });
  }

  void _handleProviderErrors() {
    if (mounted) {
      final provider = context.read<CodeRunnerProvider>();
      if (provider.error != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(provider.error!),
            backgroundColor: AppVisualStyle.kErrorColor,
          ),
        );
        provider.clearError();
      }
    }
  }

  @override
  void dispose() {
    if (mounted) {
      context.read<CodeRunnerProvider>().removeListener(_handleProviderErrors);
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.read<CodeRunnerProvider>();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 1, 26, 64), // Dark Purple
        title: const Text(
          "Smart Code Runner",
          style: TextStyle(color: Colors.white), // White title
        ),
        iconTheme: const IconThemeData(
          color: Colors.white,
        ), // Makes back button / icons white
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_sweep_outlined),
            tooltip: "Clear All",
            color: Colors.white, // Forces action icon to white
            onPressed: provider.clearAll,
          ),
          const SizedBox(width: 10),
        ],
      ),

      body: DefaultTabController(
        length: 2, // "Output" and "AI Explanation"
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top card: language selector + run button
              const LanguageSelectorBar(),
              const SizedBox(height: 16),

              // Editor (big)
              Text(
                "  Code Editor",
                style: TextStyle(
                  fontSize: 14,
                  color: AppVisualStyle.kTextSecondary,
                ),
              ),
              const SizedBox(height: 8),
              const Expanded(flex: 6, child: CodeEditorPanel()),
              const SizedBox(height: 16),

              // Actions: Explain + Clear
              const _ActionButtons(),
              const SizedBox(height: 16),

              // 🔹 NEW: TabBar to switch between Output and AI
              Container(
                decoration: BoxDecoration(
                  color: AppVisualStyle.kCardColor,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(10),
                    topRight: Radius.circular(10),
                  ),
                  border: Border(
                    bottom: BorderSide(color: AppVisualStyle.kBorderColor),
                  ),
                ),
                child: const TabBar(
                  tabs: [
                    Tab(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.terminal, size: 18),
                          SizedBox(width: 8),
                          Text("Output"),
                        ],
                      ),
                    ),
                    Tab(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.smart_toy_outlined, size: 18),
                          SizedBox(width: 8),
                          Text("AI Explanation"),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // 🔹 NEW: TabBarView to show the selected panel
              const Expanded(
                flex: 4,
                child: TabBarView(
                  children: [OutputPanel(), AiExplanationPanel()],
                ),
              ),

              // History summary (small chips)
              const HistoryBar(),
            ],
          ),
        ),
      ),
    );
  }
}

//==================================================================
// 7. WIDGETS (widgets/)
//==================================================================

// --- lib/widgets/language_selector_bar.dart ---
class LanguageSelectorBar extends StatelessWidget {
  const LanguageSelectorBar({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CodeRunnerProvider>();

    return Card(
      elevation: 4,
      shadowColor: Colors.black.withOpacity(0.1),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        child: Row(
          children: [
            Expanded(child: _LanguageDropdown()),
            const SizedBox(width: 12),
            _RunButton(),
          ],
        ),
      ),
    );
  }
}

// 🔹 NEW: Extracted Dropdown to handle its own state
class _LanguageDropdown extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CodeRunnerProvider>();

    // State 1: Loading
    if (provider.isLoadingLanguages) {
      return const Row(
        children: [
          SizedBox(
            width: 12,
            height: 12,
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
          SizedBox(width: 12),
          Text("Loading Languages..."),
        ],
      );
    }

    // State 2: Error
    if (provider.languageError != null) {
      return Row(
        children: [
          const Icon(
            Icons.error_outline,
            color: AppVisualStyle.kErrorColor,
            size: 18,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              provider.languageError!,
              style: const TextStyle(
                color: AppVisualStyle.kErrorColor,
                fontSize: 12,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          IconButton(
            icon: const Icon(Icons.refresh, size: 20),
            onPressed:
                () => context.read<CodeRunnerProvider>().fetchLanguages(),
            tooltip: "Retry",
          ),
        ],
      );
    }

    // State 3: Success
    return DropdownButtonHideUnderline(
      child: DropdownButton<JudgeLanguage>(
        value: provider.selectedLanguage,
        isExpanded: true,
        items:
            provider.languages
                .map(
                  (l) => DropdownMenuItem(
                    value: l,
                    child: Text(
                      "${l.name} (${l.version ?? '...'})",
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                )
                .toList(),
        onChanged: (val) {
          provider.onLanguageChanged(val);
        },
      ),
    );
  }
}

class _RunButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CodeRunnerProvider>();

    return Container(
      decoration: BoxDecoration(
        color: AppVisualStyle.kAccentBlue,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: AppVisualStyle.kAccentBlue.withOpacity(0.3),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap:
              provider.isLoading
                  ? null
                  : () => context.read<CodeRunnerProvider>().runCode(),
          borderRadius: BorderRadius.circular(10),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Row(
              children: [
                if (provider.isLoading)
                  const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Colors.white,
                    ),
                  )
                else
                  const Icon(Icons.play_arrow, color: Colors.white, size: 20),
                const SizedBox(width: 8),
                Text(
                  provider.isLoading ? "Running..." : "Run",
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// --- lib/widgets/code_editor_panel.dart ---
class CodeEditorPanel extends StatelessWidget {
  const CodeEditorPanel({super.key});

  @override
  Widget build(BuildContext context) {
    // 🔹 FIXED: Get the standard controller
    final controller = context.watch<CodeRunnerProvider>().codeController;

    return Card(
      elevation: 2,
      shadowColor: Colors.black.withOpacity(0.1),
      clipBehavior: Clip.antiAlias,
      // 🔹 FIXED: Replaced CodeField with a standard TextField
      child: TextField(
        controller: controller,
        style: const TextStyle(
          fontFamily: 'Fira Code',
          fontSize: 14,
          height: 1.5,
        ),
        maxLines: null, // Makes it expandable
        expands: true,
        keyboardType: TextInputType.multiline,
        decoration: const InputDecoration(
          filled: true,
          fillColor: Color(0xffFFFFFF), // White editor background
          border: InputBorder.none,
          contentPadding: EdgeInsets.all(16),
        ),
      ),
    );
  }
}

// --- lib/widgets/output_panel.dart ---
class OutputPanel extends StatelessWidget {
  const OutputPanel({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CodeRunnerProvider>();

    String outputText;
    Color textColor =
        AppVisualStyle.kConsoleTextPrimary; // 🔹 Default black text

    if (provider.compileOutput.isNotEmpty) {
      outputText = "Compile Output:\n${provider.compileOutput}";
      textColor = AppVisualStyle.kErrorColor;
    } else if (provider.stderr.isNotEmpty) {
      outputText = "Runtime Error:\n${provider.stderr}";
      textColor = AppVisualStyle.kErrorColor;
    } else if (provider.output.isNotEmpty) {
      outputText =
          "Output (Time: ${provider.time}s, Memory: ${provider.memory} KB):\n\n${provider.output}";
      textColor = AppVisualStyle.kConsoleTextPrimary; // 🔹 Black text
    } else {
      outputText =
          "Welcome to the AI Code Runner!\n\n1. Write your code in the editor above.\n2. Select your language.\n3. Press 'Run' to see the output here.";
      textColor = AppVisualStyle.kTextSecondary; // 🔹 Grey text
    }

    return Container(
      decoration: BoxDecoration(
        color: AppVisualStyle.kConsoleColor, // 🔹 MODIFIED: White background
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(10),
          bottomRight: Radius.circular(10),
        ),
        border: Border.all(color: AppVisualStyle.kBorderColor),
      ),
      padding: const EdgeInsets.all(16),
      width: double.infinity, // Ensure it fills the Expanded widget
      child: SingleChildScrollView(
        child: SelectableText(
          outputText,
          style: TextStyle(
            fontFamily: 'Fira Code',
            color: textColor, // 🔹 Dynamic color (black, red, or grey)
            fontSize: 13,
          ),
        ),
      ),
    );
  }
}

// --- lib/widgets/ai_explanation_panel.dart ---
class AiExplanationPanel extends StatelessWidget {
  const AiExplanationPanel({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CodeRunnerProvider>();
    final theme = Theme.of(context);

    return Container(
      decoration: BoxDecoration(
        color: AppVisualStyle.kCardColor,
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(10),
          bottomRight: Radius.circular(10),
        ),
        border: Border.all(color: AppVisualStyle.kBorderColor),
      ),
      padding: const EdgeInsets.all(16),
      width: double.infinity, // Ensure it fills the Expanded.
      child: SingleChildScrollView(
        child:
            provider.explainLoading
                ? const Center(
                  child: Padding(
                    padding: EdgeInsets.all(20.0),
                    child: CircularProgressIndicator(),
                  ),
                )
                : Text(
                  provider.aiExplanation.isNotEmpty
                      ? provider.aiExplanation
                      : "After running your code, click the 'Explain with AI' button to get a line-by-line explanation and suggestions here.",
                  style: theme.textTheme.bodyMedium?.copyWith(
                    height: 1.6,
                    color: AppVisualStyle.kTextPrimary,
                  ),
                ),
      ),
    );
  }
}

// --- lib/widgets/history_bar.dart ---
class HistoryBar extends StatelessWidget {
  const HistoryBar({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CodeRunnerProvider>();

    if (provider.history.isEmpty) {
      return const SizedBox(height: 72); // Keep space
    }

    return SizedBox(
      height: 72,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.only(left: 4.0, top: 16.0, bottom: 8.0),
            child: Text(
              "History",
              style: TextStyle(
                fontSize: 14,
                color: AppVisualStyle.kTextSecondary,
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: provider.history.length + 1, // +1 for clear button
              itemBuilder: (context, index) {
                if (index == 0) {
                  // Clear Button
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: Tooltip(
                      message: "Clear History",
                      child: ActionChip(
                        avatar: Icon(
                          Icons.delete_sweep_outlined,
                          color: AppVisualStyle.kTextSecondary,
                          size: 20,
                        ),
                        label: const Text("Clear All"),
                        onPressed:
                            () =>
                                context
                                    .read<CodeRunnerProvider>()
                                    .clearHistory(),
                      ),
                    ),
                  );
                }

                final h = provider.history[index - 1]; // Adjust index
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: ActionChip(
                    label: Text(
                      "${h.language} • ${h.timestamp.hour}:${h.timestamp.minute.toString().padLeft(2, '0')}",
                    ),
                    onPressed:
                        () => context
                            .read<CodeRunnerProvider>()
                            .loadFromHistory(h),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// --- Small helper widget for the "Explain" button ---
class _ActionButtons extends StatelessWidget {
  const _ActionButtons();

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CodeRunnerProvider>();

    return ElevatedButton.icon(
      onPressed: provider.explainLoading ? null : provider.explainCode,
      icon:
          provider.explainLoading
              ? const SizedBox(
                width: 18,
                height: 18,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Colors.white,
                ),
              )
              : const Icon(Icons.smart_toy_outlined, size: 20),
      label: const Text("Explain with AI"),
      style: ElevatedButton.styleFrom(
        minimumSize: const Size(double.infinity, 50),
      ),
    );
  }
}
