// import 'package:flutter/material.dart';
// import '../models/job.dart';

// class JobsController extends ChangeNotifier {
//   final List<Job> _jobs = [
//     Job(
//       id: '1',
//       title: 'Software Engineer',
//       workType: 'Hybrid',
//       experienceLevel: 'Fresher (0-1 years)',
//       description:
//           'We are looking for talented software engineers to join our team.',
//       college: 'IIT Delhi, NIT Trichy',
//       branch: 'Computer Science',
//       year: '2025',
//       cgpa: 7.5,
//       skills: ['React', 'Node.js', 'Python'],
//       minSalary: '800000',
//       maxSalary: '1200000',
//       duration: 30,
//       status: JobStatus.active,
//       applicants: 45,
//       postedDate: DateTime.parse('2025-01-15'),
//     ),
//     Job(
//       id: '2',
//       title: 'Frontend Developer',
//       workType: 'Remote',
//       experienceLevel: 'Fresher (0-1 years)',
//       description: 'Join our frontend team to build amazing user interfaces.',
//       college: 'All IITs, NITs',
//       branch: 'Computer Science',
//       year: '2025',
//       cgpa: 7.0,
//       skills: ['React', 'JavaScript', 'TypeScript'],
//       minSalary: '700000',
//       maxSalary: '1000000',
//       duration: 45,
//       status: JobStatus.active,
//       applicants: 32,
//       postedDate: DateTime.parse('2025-01-20'),
//     ),
//   ];

//   List<Job> get jobs => _jobs;

//   Job? getJobById(String id) {
//     try {
//       return _jobs.firstWhere((job) => job.id == id);
//     } catch (e) {
//       return null;
//     }
//   }

//   void addJob(Job job) {
//     _jobs.add(job);
//     notifyListeners();
//   }

//   void updateJob(Job job) {
//     final index = _jobs.indexWhere((j) => j.id == job.id);
//     if (index != -1) {
//       _jobs[index] = job;
//       notifyListeners();
//     }
//   }

//   void deleteJob(String id) {
//     _jobs.removeWhere((job) => job.id == id);
//     notifyListeners();
//   }
// }
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/job.dart';

class JobsController extends ChangeNotifier {
  final CollectionReference _jobsCollection = FirebaseFirestore.instance
      .collection('jobs');

  List<Job> _jobs = [];

  List<Job> get jobs => _jobs;

  // Constructor to start listening to Firestore updates immediately
  JobsController() {
    _listenToJobs();
  }

  // Listen to real-time updates from Firestore jobs collection
  void _listenToJobs() {
    _jobsCollection.snapshots().listen((snapshot) {
      _jobs =
          snapshot.docs.map((doc) {
            final data = doc.data() as Map<String, dynamic>;
            return Job.fromJson(data);
          }).toList();
      notifyListeners();
    });
  }

  // Add new job document to Firestore
  Future<void> addJob(Job job) async {
    try {
      await _jobsCollection.doc(job.id).set(job.toJson());
      // _jobs and listeners get updated via snapshot listener
    } catch (e) {
      debugPrint('Failed to add job: $e');
      rethrow;
    }
  }

  // Update existing job document in Firestore
  Future<void> updateJob(Job job) async {
    try {
      await _jobsCollection.doc(job.id).update(job.toJson());
      // _jobs and listeners get updated via snapshot listener
    } catch (e) {
      debugPrint('Failed to update job: $e');
      rethrow;
    }
  }

  // Delete job document from Firestore
  Future<void> deleteJob(String id) async {
    try {
      await _jobsCollection.doc(id).delete();
      // _jobs and listeners get updated via snapshot listener
    } catch (e) {
      debugPrint('Failed to delete job: $e');
      rethrow;
    }
  }

  // Fetch job by id from local list
  Job? getJobById(String id) {
    try {
      return _jobs.firstWhere((job) => job.id == id);
    } catch (e) {
      return null;
    }
  }
}
