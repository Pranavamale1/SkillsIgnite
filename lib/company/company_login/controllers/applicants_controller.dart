import 'package:flutter/material.dart';
import '../models/applicant.dart';

class ApplicantsController extends ChangeNotifier {
  final List<Applicant> _applicants = [
    Applicant(
      id: '1',
      name: 'Rahul Sharma',
      email: 'rahul.sharma@example.com',
      phone: '+91 98765 43210',
      college: 'IIT Delhi',
      branch: 'Computer Science Engineering',
      degree: 'B.Tech',
      year: '2025',
      cgpa: 8.5,
      address: '123, Model Town, Delhi, India - 110009',
      appliedFor: 'Software Engineer',
      status: ApplicantStatus.underReview,
      skills: [
        'React.js',
        'Node.js',
        'Python',
        'JavaScript',
        'TypeScript',
        'MongoDB',
        'Express.js',
        'AWS',
        'Docker',
        'Git',
      ],
      certifications: [
        Certification(
          name: 'AWS Certified Developer',
          issuer: 'Amazon Web Services',
          year: '2024',
        ),
        Certification(
          name: 'React Advanced Patterns',
          issuer: 'Udemy',
          year: '2024',
        ),
      ],
      experience: [
        Experience(
          role: 'Frontend Developer Intern',
          company: 'Tech Startup Inc.',
          duration: 'Jun 2024 - Aug 2024',
          description:
              'Developed responsive web applications using React and TypeScript',
        ),
      ],
      projects: [
        Project(
          name: 'E-Commerce Platform',
          tech: 'React, Node.js, MongoDB',
          description:
              'Full-stack e-commerce application with payment integration',
        ),
      ],
    ),
    Applicant(
      id: '2',
      name: 'Priya Patel',
      email: 'priya.patel@example.com',
      phone: '+91 98765 43211',
      college: 'NIT Trichy',
      branch: 'Information Technology',
      degree: 'B.Tech',
      year: '2025',
      cgpa: 9.2,
      address: '456, Park Street, Chennai, India - 600001',
      appliedFor: 'Frontend Developer',
      status: ApplicantStatus.shortlisted,
      skills: ['React', 'JavaScript', 'TypeScript', 'HTML', 'CSS', 'Tailwind'],
      certifications: [
        Certification(
          name: 'Frontend Masters',
          issuer: 'Frontend Masters',
          year: '2024',
        ),
      ],
      experience: [],
      projects: [
        Project(
          name: 'Portfolio Website',
          tech: 'React, TypeScript',
          description: 'Personal portfolio with modern UI/UX',
        ),
      ],
    ),
  ];

  List<Applicant> get applicants => _applicants;

  Applicant? getApplicantById(String id) {
    try {
      return _applicants.firstWhere((a) => a.id == id);
    } catch (e) {
      return null;
    }
  }

  void updateApplicantStatus(String id, ApplicantStatus status) {
    final index = _applicants.indexWhere((a) => a.id == id);
    if (index != -1) {
      _applicants[index] = _applicants[index].copyWith(status: status);
      notifyListeners();
    }
  }
}
