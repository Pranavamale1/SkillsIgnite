// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:webview_flutter/webview_flutter.dart';
// import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';

// class BookApp extends StatelessWidget {
//   const BookApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Student Book Finder',
//       debugShowCheckedModeBanner: false,
//       theme: ThemeData(
//         fontFamily: 'Poppins',
//         colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF003566)),
//         scaffoldBackgroundColor: const Color(0xFFEDF2FB),
//         useMaterial3: true,
//       ),
//       home: const BookSearchPage(),
//     );
//   }
// }

// class BookSearchPage extends StatefulWidget {
//   const BookSearchPage({super.key});

//   @override
//   State<BookSearchPage> createState() => _BookSearchPageState();
// }

// class _BookSearchPageState extends State<BookSearchPage>
//     with SingleTickerProviderStateMixin {
//   final TextEditingController _controller = TextEditingController();
//   List<dynamic> _books = [];
//   bool _loading = false;

//   Future<void> fetchBooks(String query) async {
//     if (query.trim().isEmpty) return;
//     setState(() => _loading = true);

//     final url = Uri.parse('https://openlibrary.org/search.json?q=$query');
//     final response = await http.get(url);

//     if (response.statusCode == 200) {
//       final data = jsonDecode(response.body);
//       setState(() {
//         _books = data['docs'];
//         _loading = false;
//       });
//     } else {
//       setState(() => _loading = false);
//       ScaffoldMessenger.of(
//         context,
//       ).showSnackBar(const SnackBar(content: Text('Failed to load books')));
//     }
//   }

//   String getCoverUrl(dynamic book) {
//     if (book['cover_i'] != null) {
//       return "https://covers.openlibrary.org/b/id/${book['cover_i']}-L.jpg";
//     }
//     return "https://openlibrary.org/images/icons/avatar_book-sm.png";
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: const Color(0xFF003566),
//         elevation: 8,
//         shadowColor: Colors.black26,
//         title: const Text(
//           '📚 Student Book Finder',
//           style: TextStyle(
//             color: Colors.white,
//             fontWeight: FontWeight.bold,
//             fontSize: 22,
//           ),
//         ),
//         centerTitle: true,
//       ),
//       body: Column(
//         children: [
//           // 🔍 Search Bar
//           Container(
//             padding: const EdgeInsets.all(16),
//             decoration: const BoxDecoration(
//               color: Color(0xFF003566),
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.black26,
//                   blurRadius: 10,
//                   offset: Offset(0, 4),
//                 ),
//               ],
//             ),
//             child: Row(
//               children: [
//                 Expanded(
//                   child: TextField(
//                     controller: _controller,
//                     style: const TextStyle(color: Colors.white, fontSize: 18),
//                     decoration: InputDecoration(
//                       hintText: 'Search books, authors or subjects...',
//                       hintStyle: TextStyle(
//                         color: Colors.white.withOpacity(0.8),
//                         fontSize: 16,
//                       ),
//                       filled: true,
//                       fillColor: const Color(0xFF1E6091),
//                       prefixIcon: const Icon(
//                         Icons.search,
//                         color: Colors.white70,
//                       ),
//                       border: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(14),
//                         borderSide: BorderSide.none,
//                       ),
//                     ),
//                     onSubmitted: fetchBooks,
//                   ),
//                 ),
//                 const SizedBox(width: 10),
//                 ElevatedButton(
//                   onPressed: () => fetchBooks(_controller.text),
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.white,
//                     foregroundColor: const Color(0xFF003566),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                     padding: const EdgeInsets.all(16),
//                     elevation: 4,
//                   ),
//                   child: const Icon(Icons.arrow_forward_rounded, size: 22),
//                 ),
//               ],
//             ),
//           ),

//           // 📖 Book List / Loading / Empty State
//           Expanded(
//             child: AnimatedSwitcher(
//               duration: const Duration(milliseconds: 500),
//               child: _loading
//                   ? const Center(child: CircularProgressIndicator())
//                   : _books.isEmpty
//                   ? const Center(
//                       child: Text(
//                         '🔎 Search for books to get started!',
//                         style: TextStyle(
//                           fontSize: 20,
//                           fontWeight: FontWeight.w500,
//                           color: Colors.black54,
//                         ),
//                       ),
//                     )
//                   : AnimationLimiter(
//                       child: ListView.builder(
//                         padding: const EdgeInsets.all(16),
//                         itemCount: _books.length,
//                         itemBuilder: (context, index) {
//                           final book = _books[index];
//                           final title = book['title'] ?? 'No Title';
//                           final author = (book['author_name'] != null)
//                               ? book['author_name'][0]
//                               : 'Unknown Author';
//                           final workKey = book['key'];
//                           final coverUrl = getCoverUrl(book);

//                           return AnimationConfiguration.staggeredList(
//                             position: index,
//                             duration: const Duration(milliseconds: 350),
//                             child: SlideAnimation(
//                               verticalOffset: 40.0,
//                               child: FadeInAnimation(
//                                 child: GestureDetector(
//                                   onTap: () {
//                                     final readUrl =
//                                         "https://openlibrary.org$workKey";
//                                     Navigator.push(
//                                       context,
//                                       PageRouteBuilder(
//                                         transitionDuration: const Duration(
//                                           milliseconds: 600,
//                                         ),
//                                         pageBuilder: (_, __, ___) =>
//                                             BookReaderPage(
//                                               title: title,
//                                               readUrl: readUrl,
//                                             ),
//                                         transitionsBuilder:
//                                             (
//                                               context,
//                                               animation,
//                                               secondaryAnimation,
//                                               child,
//                                             ) {
//                                               return FadeTransition(
//                                                 opacity: animation,
//                                                 child: SlideTransition(
//                                                   position: Tween<Offset>(
//                                                     begin: const Offset(0, 0.1),
//                                                     end: Offset.zero,
//                                                   ).animate(animation),
//                                                   child: child,
//                                                 ),
//                                               );
//                                             },
//                                       ),
//                                     );
//                                   },
//                                   child: Container(
//                                     margin: const EdgeInsets.only(bottom: 16),
//                                     decoration: BoxDecoration(
//                                       color: Colors.white.withOpacity(0.95),
//                                       borderRadius: BorderRadius.circular(20),
//                                       boxShadow: [
//                                         BoxShadow(
//                                           color: Colors.black.withOpacity(0.1),
//                                           blurRadius: 10,
//                                           spreadRadius: 1,
//                                           offset: const Offset(0, 6),
//                                         ),
//                                       ],
//                                     ),
//                                     child: Row(
//                                       children: [
//                                         Hero(
//                                           tag: 'book-$index',
//                                           child: ClipRRect(
//                                             borderRadius:
//                                                 const BorderRadius.only(
//                                                   topLeft: Radius.circular(20),
//                                                   bottomLeft: Radius.circular(
//                                                     20,
//                                                   ),
//                                                 ),
//                                             child: Image.network(
//                                               coverUrl,
//                                               width: 90,
//                                               height: 130,
//                                               fit: BoxFit.cover,
//                                             ),
//                                           ),
//                                         ),
//                                         const SizedBox(width: 14),
//                                         Expanded(
//                                           child: Padding(
//                                             padding: const EdgeInsets.symmetric(
//                                               vertical: 16,
//                                               horizontal: 4,
//                                             ),
//                                             child: Column(
//                                               crossAxisAlignment:
//                                                   CrossAxisAlignment.start,
//                                               children: [
//                                                 Text(
//                                                   title,
//                                                   maxLines: 2,
//                                                   overflow:
//                                                       TextOverflow.ellipsis,
//                                                   style: const TextStyle(
//                                                     fontSize: 18,
//                                                     fontWeight: FontWeight.w600,
//                                                     color: Color(0xFF001845),
//                                                   ),
//                                                 ),
//                                                 const SizedBox(height: 6),
//                                                 Text(
//                                                   author,
//                                                   style: const TextStyle(
//                                                     fontSize: 15,
//                                                     color: Colors.black54,
//                                                   ),
//                                                 ),
//                                                 const SizedBox(height: 10),
//                                                 Container(
//                                                   padding: const EdgeInsets.all(
//                                                     6,
//                                                   ),
//                                                   decoration: BoxDecoration(
//                                                     color: const Color(
//                                                       0xFF003566,
//                                                     ).withOpacity(0.1),
//                                                     borderRadius:
//                                                         BorderRadius.circular(
//                                                           8,
//                                                         ),
//                                                   ),
//                                                   child: const Text(
//                                                     'Read More →',
//                                                     style: TextStyle(
//                                                       color: Color(0xFF003566),
//                                                       fontWeight:
//                                                           FontWeight.bold,
//                                                     ),
//                                                   ),
//                                                 ),
//                                               ],
//                                             ),
//                                           ),
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           );
//                         },
//                       ),
//                     ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// class BookReaderPage extends StatefulWidget {
//   final String title;
//   final String readUrl;

//   const BookReaderPage({super.key, required this.title, required this.readUrl});

//   @override
//   State<BookReaderPage> createState() => _BookReaderPageState();
// }

// class _BookReaderPageState extends State<BookReaderPage> {
//   late final WebViewController _controller;
//   bool _loading = true;

//   @override
//   void initState() {
//     super.initState();
//     _controller = WebViewController()
//       ..setJavaScriptMode(JavaScriptMode.unrestricted)
//       ..setNavigationDelegate(
//         NavigationDelegate(
//           onPageFinished: (_) {
//             setState(() => _loading = false);
//           },
//         ),
//       )
//       ..loadRequest(Uri.parse(widget.readUrl));
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFEDF2FB),
//       appBar: AppBar(
//         backgroundColor: const Color(0xFF003566),
//         title: Text(
//           widget.title,
//           style: const TextStyle(
//             color: Colors.white,
//             fontWeight: FontWeight.bold,
//             fontSize: 20,
//           ),
//         ),
//         iconTheme: const IconThemeData(color: Colors.white),
//       ),
//       body: Stack(
//         children: [
//           WebViewWidget(controller: _controller),
//           if (_loading)
//             const Center(
//               child: CircularProgressIndicator(color: Color(0xFF003566)),
//             ),
//         ],
//       ),
//     );
//   }
// }

/********************************************************************************************************************************** */
// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:webview_flutter/webview_flutter.dart';
// import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';

// class BookApp extends StatelessWidget {
//   const BookApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Student Book Finder',
//       debugShowCheckedModeBanner: false,
//       theme: ThemeData(
//         fontFamily: 'Poppins',
//         colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF003566)),
//         scaffoldBackgroundColor: const Color(0xFFEDF2FB),
//         useMaterial3: true,
//       ),
//       home: const BookSearchPage(),
//     );
//   }
// }

// class BookSearchPage extends StatefulWidget {
//   const BookSearchPage({super.key});

//   @override
//   State<BookSearchPage> createState() => _BookSearchPageState();
// }

// class _BookSearchPageState extends State<BookSearchPage>
//     with SingleTickerProviderStateMixin {
//   final TextEditingController _controller = TextEditingController();
//   List<dynamic> _books = [];
//   bool _loading = false;

//   Future<void> fetchBooks(String query) async {
//     if (query.trim().isEmpty) return;
//     setState(() => _loading = true);

//     final url = Uri.parse(
//       'https://openlibrary.org/search.json?q=${Uri.encodeQueryComponent(query)}',
//     );
//     final response = await http.get(url);

//     if (response.statusCode == 200) {
//       final data = jsonDecode(response.body);
//       setState(() {
//         _books = data['docs'];
//         _loading = false;
//       });
//     } else {
//       setState(() => _loading = false);
//       ScaffoldMessenger.of(
//         context,
//       ).showSnackBar(const SnackBar(content: Text('Failed to load books')));
//     }
//   }

//   String getCoverUrl(dynamic book) {
//     if (book['cover_i'] != null) {
//       return "https://covers.openlibrary.org/b/id/${book['cover_i']}-L.jpg";
//     }
//     return "https://openlibrary.org/images/icons/avatar_book-sm.png";
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: const Color(0xFF003566),
//         elevation: 8,
//         shadowColor: Colors.black26,
//         title: const Text(
//           '📚 Student Book Finder',
//           style: TextStyle(
//             color: Colors.white,
//             fontWeight: FontWeight.bold,
//             fontSize: 22,
//           ),
//         ),
//         centerTitle: true,
//       ),
//       body: Column(
//         children: [
//           Container(
//             padding: const EdgeInsets.all(16),
//             decoration: const BoxDecoration(color: Color(0xFF003566)),
//             child: Row(
//               children: [
//                 Expanded(
//                   child: TextField(
//                     controller: _controller,
//                     style: const TextStyle(color: Colors.white, fontSize: 18),
//                     decoration: InputDecoration(
//                       hintText: 'Search books, authors or subjects...',
//                       hintStyle: TextStyle(color: Colors.white70, fontSize: 16),
//                       filled: true,
//                       fillColor: const Color(0xFF1E6091),
//                       prefixIcon: const Icon(
//                         Icons.search,
//                         color: Colors.white70,
//                       ),
//                       border: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(14),
//                         borderSide: BorderSide.none,
//                       ),
//                     ),
//                     onSubmitted: fetchBooks,
//                   ),
//                 ),
//                 const SizedBox(width: 10),
//                 ElevatedButton(
//                   onPressed: () => fetchBooks(_controller.text),
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.white,
//                     foregroundColor: const Color(0xFF003566),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                     padding: const EdgeInsets.all(16),
//                     elevation: 4,
//                   ),
//                   child: const Icon(Icons.arrow_forward_rounded, size: 22),
//                 ),
//               ],
//             ),
//           ),

//           Expanded(
//             child: AnimatedSwitcher(
//               duration: const Duration(milliseconds: 500),
//               child:
//                   _loading
//                       ? const Center(child: CircularProgressIndicator())
//                       : _books.isEmpty
//                       ? const Center(
//                         child: Text(
//                           '🔎 Search for books to get started!',
//                           style: TextStyle(
//                             fontSize: 20,
//                             fontWeight: FontWeight.w500,
//                             color: Colors.black54,
//                           ),
//                         ),
//                       )
//                       : AnimationLimiter(
//                         child: ListView.builder(
//                           padding: const EdgeInsets.all(16),
//                           itemCount: _books.length,
//                           itemBuilder: (context, index) {
//                             final book = _books[index];
//                             final title = book['title'] ?? 'No Title';
//                             final author =
//                                 book['author_name'] != null
//                                     ? book['author_name'][0]
//                                     : 'Unknown Author';
//                             final workKey = book['key'];
//                             final coverUrl = getCoverUrl(book);

//                             return AnimationConfiguration.staggeredList(
//                               position: index,
//                               duration: const Duration(milliseconds: 350),
//                               child: SlideAnimation(
//                                 verticalOffset: 40.0,
//                                 child: FadeInAnimation(
//                                   child: GestureDetector(
//                                     onTap: () {
//                                       final readUrl =
//                                           "https://openlibrary.org$workKey";
//                                       Navigator.push(
//                                         context,
//                                         PageRouteBuilder(
//                                           transitionDuration: const Duration(
//                                             milliseconds: 600,
//                                           ),
//                                           pageBuilder:
//                                               (_, __, ___) => BookReaderPage(
//                                                 title: title,
//                                                 readUrl: readUrl,
//                                                 coverUrl: coverUrl,
//                                                 heroTag: 'book-$index',
//                                               ),
//                                         ),
//                                       );
//                                     },
//                                     child: Container(
//                                       margin: const EdgeInsets.only(bottom: 16),
//                                       decoration: BoxDecoration(
//                                         color: Colors.white.withOpacity(0.95),
//                                         borderRadius: BorderRadius.circular(20),
//                                         boxShadow: [
//                                           BoxShadow(
//                                             color: Colors.black.withOpacity(
//                                               0.1,
//                                             ),
//                                             blurRadius: 10,
//                                             spreadRadius: 1,
//                                             offset: const Offset(0, 6),
//                                           ),
//                                         ],
//                                       ),
//                                       child: Row(
//                                         children: [
//                                           Hero(
//                                             tag: 'book-$index',
//                                             child: ClipRRect(
//                                               borderRadius:
//                                                   const BorderRadius.only(
//                                                     topLeft: Radius.circular(
//                                                       20,
//                                                     ),
//                                                     bottomLeft: Radius.circular(
//                                                       20,
//                                                     ),
//                                                   ),
//                                               child: Image.network(
//                                                 coverUrl,
//                                                 width: 90,
//                                                 height: 130,
//                                                 fit: BoxFit.cover,
//                                               ),
//                                             ),
//                                           ),
//                                           const SizedBox(width: 14),
//                                           Expanded(
//                                             child: Padding(
//                                               padding:
//                                                   const EdgeInsets.symmetric(
//                                                     vertical: 16,
//                                                     horizontal: 4,
//                                                   ),
//                                               child: Column(
//                                                 crossAxisAlignment:
//                                                     CrossAxisAlignment.start,
//                                                 children: [
//                                                   Text(
//                                                     title,
//                                                     maxLines: 2,
//                                                     overflow:
//                                                         TextOverflow.ellipsis,
//                                                     style: const TextStyle(
//                                                       fontSize: 18,
//                                                       fontWeight:
//                                                           FontWeight.w600,
//                                                       color: Color(0xFF001845),
//                                                     ),
//                                                   ),
//                                                   const SizedBox(height: 6),
//                                                   Text(
//                                                     author,
//                                                     style: const TextStyle(
//                                                       fontSize: 15,
//                                                       color: Colors.black54,
//                                                     ),
//                                                   ),
//                                                 ],
//                                               ),
//                                             ),
//                                           ),
//                                         ],
//                                       ),
//                                     ),
//                                   ),
//                                 ),
//                               ),
//                             );
//                           },
//                         ),
//                       ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// class BookReaderPage extends StatefulWidget {
//   final String title;
//   final String readUrl;
//   final String coverUrl;
//   final String heroTag;

//   const BookReaderPage({
//     super.key,
//     required this.title,
//     required this.readUrl,
//     required this.coverUrl,
//     required this.heroTag,
//   });

//   @override
//   State<BookReaderPage> createState() => _BookReaderPageState();
// }

// class _BookReaderPageState extends State<BookReaderPage> {
//   late final WebViewController _controller;
//   bool _loading = true;

//   @override
//   void initState() {
//     super.initState();
//     _controller =
//         WebViewController()
//           ..setJavaScriptMode(JavaScriptMode.unrestricted)
//           ..setNavigationDelegate(
//             NavigationDelegate(
//               onPageFinished: (_) {
//                 setState(() => _loading = false);
//               },
//             ),
//           )
//           ..loadRequest(Uri.parse(widget.readUrl));
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFEDF2FB),
//       appBar: AppBar(
//         backgroundColor: const Color(0xFF003566),
//         title: Text(
//           widget.title,
//           style: const TextStyle(
//             color: Colors.white,
//             fontWeight: FontWeight.bold,
//             fontSize: 20,
//           ),
//         ),
//         iconTheme: const IconThemeData(color: Colors.white),
//       ),
//       body: Column(
//         children: [
//           Hero(
//             tag: widget.heroTag,
//             child: ClipRRect(
//               borderRadius: const BorderRadius.only(
//                 bottomLeft: Radius.circular(20),
//                 bottomRight: Radius.circular(20),
//               ),
//               child: Image.network(
//                 widget.coverUrl,
//                 width: double.infinity,
//                 height: 230,
//                 fit: BoxFit.cover,
//               ),
//             ),
//           ),
//           Expanded(
//             child: Stack(
//               children: [
//                 WebViewWidget(controller: _controller),
//                 if (_loading)
//                   const Center(
//                     child: CircularProgressIndicator(color: Color(0xFF003566)),
//                   ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

/********************************************************************** */

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:webview_flutter/webview_flutter.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';

class BookApp extends StatelessWidget {
  const BookApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Student Book Finder',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Poppins',
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF003566)),
        scaffoldBackgroundColor: const Color(0xFFEDF2FB),
        useMaterial3: true,
      ),
      home: const BookSearchPage(),
    );
  }
}

class BookSearchPage extends StatefulWidget {
  const BookSearchPage({super.key});

  @override
  State<BookSearchPage> createState() => _BookSearchPageState();
}

class _BookSearchPageState extends State<BookSearchPage>
    with SingleTickerProviderStateMixin {
  final TextEditingController _controller = TextEditingController();
  List<dynamic> _books = [];
  bool _loading = false;

  /// ✅ Default books to show when search is empty
  final List<Map<String, String>> _defaultBooks = [
    {
      'title': 'Harry Potter and the Sorcerer\'s Stone',
      'author': 'J.K. Rowling',
      'cover': 'https://covers.openlibrary.org/b/id/7984916-L.jpg',
      'key': '/works/OL82563W',
    },
    {
      'title': 'Sherlock Holmes Collection',
      'author': 'Arthur Conan Doyle',
      'cover': 'https://covers.openlibrary.org/b/id/8231996-L.jpg',
      'key': '/works/OL45804W',
    },
    {
      'title': 'Atomic Habits',
      'author': 'James Clear',
      'cover': 'https://covers.openlibrary.org/b/id/9875298-L.jpg',
      'key': '/works/OL20617830W',
    },
  ];

  Future<void> fetchBooks(String query) async {
    if (query.trim().isEmpty) return;
    setState(() => _loading = true);

    final url = Uri.parse(
      'https://openlibrary.org/search.json?q=${Uri.encodeQueryComponent(query)}',
    );
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      setState(() {
        _books = data['docs'];
        _loading = false;
      });
    } else {
      setState(() => _loading = false);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Failed to load books')));
    }
  }

  String getCoverUrl(dynamic book) {
    if (book['cover_i'] != null) {
      return "https://covers.openlibrary.org/b/id/${book['cover_i']}-L.jpg";
    }
    return "https://openlibrary.org/images/icons/avatar_book-sm.png";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF003566),
        elevation: 8,
        shadowColor: Colors.black26,
        title: const Text(
          '📚 Student Book Finder',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: const BoxDecoration(color: Color(0xFF003566)),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    style: const TextStyle(color: Colors.white, fontSize: 18),
                    decoration: InputDecoration(
                      hintText: 'Search books, authors or subjects...',
                      hintStyle: TextStyle(color: Colors.white70, fontSize: 16),
                      filled: true,
                      fillColor: const Color(0xFF1E6091),
                      prefixIcon: const Icon(
                        Icons.search,
                        color: Colors.white70,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: BorderSide.none,
                      ),
                    ),
                    onSubmitted: fetchBooks,
                  ),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: () => fetchBooks(_controller.text),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: const Color(0xFF003566),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: const EdgeInsets.all(16),
                    elevation: 4,
                  ),
                  child: const Icon(Icons.arrow_forward_rounded, size: 22),
                ),
              ],
            ),
          ),
          Expanded(
            child:
                _loading
                    ? const Center(child: CircularProgressIndicator())
                    : (_books.isEmpty
                        ? _buildDefaultBooks() // ✅ Show recommended books instead of blank page
                        : _buildBookList(_books)),
          ),
        ],
      ),
    );
  }

  /// ✅ Widget to show default books (when no search done)
  Widget _buildDefaultBooks() {
    return AnimationLimiter(
      child: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: _defaultBooks.length,
        itemBuilder: (context, index) {
          final book = _defaultBooks[index];
          return AnimationConfiguration.staggeredList(
            position: index,
            duration: const Duration(milliseconds: 500),
            child: SlideAnimation(
              verticalOffset: 50,
              child: FadeInAnimation(
                child: _bookTile(
                  title: book['title']!,
                  author: book['author']!,
                  coverUrl: book['cover']!,
                  bookKey: book['key']!,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  /// ✅ Book List for searched books
  Widget _buildBookList(List<dynamic> books) {
    return AnimationLimiter(
      child: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: books.length,
        itemBuilder: (context, index) {
          final book = books[index];
          final title = book['title'] ?? 'No Title';
          final author =
              (book['author_name'] != null)
                  ? (book['author_name'] as List).join(', ')
                  : 'Unknown';
          final coverUrl = getCoverUrl(book);
          final bookKey = book['key'] ?? '';
          return AnimationConfiguration.staggeredList(
            position: index,
            duration: const Duration(milliseconds: 500),
            child: SlideAnimation(
              verticalOffset: 60,
              child: FadeInAnimation(
                child: _bookTile(
                  title: title,
                  author: author,
                  coverUrl: coverUrl,
                  bookKey: bookKey,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  /// ✅ Reusable Book Tile Widget
  Widget _bookTile({
    required String title,
    required String author,
    required String coverUrl,
    required String bookKey,
  }) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          PageRouteBuilder(
            transitionDuration: const Duration(milliseconds: 550),
            pageBuilder:
                (_, animation, __) => FadeTransition(
                  opacity: animation,
                  child: BookReaderPage(
                    title: title,
                    coverUrl: coverUrl,
                    bookKey: bookKey,
                  ),
                ),
          ),
        );
      },
      child: Card(
        elevation: 6,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        margin: const EdgeInsets.symmetric(vertical: 8),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              Hero(
                tag: coverUrl,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(
                    coverUrl,
                    height: 90,
                    width: 70,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      author,
                      style: const TextStyle(
                        fontSize: 15,
                        color: Colors.black54,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.arrow_forward_ios, color: Colors.grey, size: 18),
            ],
          ),
        ),
      ),
    );
  }
}

class BookReaderPage extends StatefulWidget {
  final String title;
  final String coverUrl;
  final String bookKey;

  const BookReaderPage({
    super.key,
    required this.title,
    required this.coverUrl,
    required this.bookKey,
  });

  @override
  State<BookReaderPage> createState() => _BookReaderPageState();
}

class _BookReaderPageState extends State<BookReaderPage> {
  late final WebViewController _controller;

  @override
  void initState() {
    super.initState();
    _controller =
        WebViewController()
          ..setJavaScriptMode(JavaScriptMode.unrestricted)
          ..loadRequest(Uri.parse('https://openlibrary.org${widget.bookKey}'));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title, style: const TextStyle(color: Colors.white)),
        backgroundColor: const Color(0xFF003566),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Column(
        children: [
          Hero(
            tag: widget.coverUrl,
            child: Container(
              padding: const EdgeInsets.all(16),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: Image.network(widget.coverUrl, height: 200),
              ),
            ),
          ),
          const Divider(thickness: 1),
          Expanded(child: WebViewWidget(controller: _controller)),
        ],
      ),
    );
  }
}
