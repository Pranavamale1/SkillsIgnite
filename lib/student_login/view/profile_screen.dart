// import 'package:flutter/material.dart';

// class ProfileScreen extends StatelessWidget {
//   const ProfileScreen({Key? key}) : super(key: key);

//   // Hardcoded email as requested
//   final String userEmail = 'john.doe@gmail.com';

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Profile'),
//         centerTitle: true,
//         backgroundColor: Colors.white,
//         elevation: 0,
//         iconTheme: const IconThemeData(color: Colors.black87),
//         titleTextStyle: const TextStyle(
//           color: Colors.black87,
//           fontSize: 20,
//           fontWeight: FontWeight.w600,
//         ),
//       ),
//       backgroundColor: Colors.white,
//       body: Padding(
//         padding: const EdgeInsets.all(24.0),
//         child: Column(
//           children: [
//             // Glow circle behind avatar
//             Container(
//               decoration: BoxDecoration(
//                 shape: BoxShape.circle,
//                 color: Colors.blue.shade50,
//                 boxShadow: [
//                   BoxShadow(
//                     color: Colors.blue.withOpacity(0.2),
//                     spreadRadius: 15,
//                     blurRadius: 35,
//                   ),
//                 ],
//               ),
//               child: const CircleAvatar(
//                 radius: 60,
//                 backgroundColor: Colors.transparent,
//                 child: Icon(
//                   Icons.person_outline,
//                   color: Colors.blueAccent,
//                   size: 70,
//                 ),
//               ),
//             ),
//             const SizedBox(height: 32),
//             Text(
//               'Welcome Back!',
//               style: TextStyle(
//                 fontSize: 28,
//                 color: Colors.blueGrey.shade900,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//             const SizedBox(height: 6),
//             Text(
//               userEmail,
//               style: TextStyle(fontSize: 18, color: Colors.black87),
//               textAlign: TextAlign.center,
//             ),
//             const SizedBox(height: 24),
//             Text(
//               'Manage your profile information and settings below.',
//               textAlign: TextAlign.center,
//               style: TextStyle(fontSize: 16, color: Colors.blueGrey.shade600),
//             ),
//             const SizedBox(height: 40),
//             ListTile(
//               leading: const Icon(
//                 Icons.email_outlined,
//                 color: Colors.blueAccent,
//               ),
//               title: const Text('Email Address'),
//               subtitle: Text(userEmail),
//               trailing: IconButton(
//                 icon: const Icon(Icons.edit, color: Colors.blueAccent),
//                 onPressed: () {
//                   // Add your email update logic here
//                 },
//               ),
//             ),
//             const Divider(),
//             ListTile(
//               leading: const Icon(Icons.lock_outline, color: Colors.blueAccent),
//               title: const Text('Change Password'),
//               trailing: IconButton(
//                 icon: const Icon(
//                   Icons.arrow_forward_ios,
//                   color: Colors.blueAccent,
//                 ),
//                 onPressed: () {
//                   // Add your password change logic here
//                 },
//               ),
//             ),
//             const Spacer(),
//             SizedBox(
//               width: double.infinity,
//               child: ElevatedButton.icon(
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: Colors.redAccent,
//                   padding: const EdgeInsets.symmetric(vertical: 14),
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(16),
//                   ),
//                 ),
//                 icon: const Icon(Icons.logout),
//                 label: const Text(
//                   'Logout',
//                   style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
//                 ),
//                 onPressed: () {
//                   // Logout logic, e.g. navigate to login screen
//                   Navigator.of(context).popUntil((route) => route.isFirst);
//                 },
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
