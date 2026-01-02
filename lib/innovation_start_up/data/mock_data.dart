import '../models/user_model.dart';
import '../models/pitch_model.dart';
import '../models/transaction_model.dart';
import '../models/notification_model.dart';

class MockData {
  // Mock Students
  static final List<User> students = [
    User(
      id: 's1',
      name: 'Rahul Sharma',
      email: 'rahul@student.com',
      role: UserRole.student,
      institutionName: 'IIT Delhi',
      walletBalance: 150000,
    ),
    User(
      id: 's2',
      name: 'Priya Patel',
      email: 'priya@student.com',
      role: UserRole.student,
      institutionName: 'NIT Trichy',
      walletBalance: 75000,
    ),
    User(
      id: 's3',
      name: 'Arjun Kumar',
      email: 'arjun@student.com',
      role: UserRole.student,
      institutionName: 'BITS Pilani',
      walletBalance: 200000,
    ),
  ];

  // Mock Companies
  static final List<User> companies = [
    User(
      id: 'c1',
      name: 'Vikram Singh',
      email: 'vikram@techcorp.com',
      role: UserRole.company,
      companyName: 'TechCorp India',
    ),
    User(
      id: 'c2',
      name: 'Ananya Reddy',
      email: 'ananya@innovate.com',
      role: UserRole.company,
      companyName: 'Innovate Labs',
    ),
    User(
      id: 'c3',
      name: 'Rohan Mehta',
      email: 'rohan@futureventures.com',
      role: UserRole.company,
      companyName: 'Future Ventures',
    ),
  ];

  // Mock Admins
  static final List<User> admins = [
    User(
      id: 'a1',
      name: 'Admin User',
      email: 'admin@platform.com',
      role: UserRole.admin,
    ),
  ];

  // Mock Pitches
  static final List<Pitch> pitches = [
    Pitch(
      id: 'p1',
      studentId: 's1',
      studentName: 'Rahul Sharma',
      institutionName: 'IIT Delhi',
      title: 'AI-Powered Healthcare Assistant',
      tagline: 'Revolutionizing patient care with intelligent diagnostics',
      description: 'An innovative AI system that helps doctors diagnose diseases faster and more accurately using machine learning algorithms trained on millions of medical records.',
      category: PitchCategory.aiMl,
      fundingRequested: 500000,
      status: PitchStatus.funded,
      aiSummary: 'Healthcare AI platform using ML for faster, accurate disease diagnosis.',
      teamMembers: ['Rahul Sharma', 'Amit Kumar', 'Sneha Gupta'],
      createdAt: DateTime.now().subtract(const Duration(days: 15)),
      views: 245,
      shortlistedBy: ['c1', 'c2'],
      fundedBy: 'c1',
      fundedByCompany: 'TechCorp India',
      fundedAmount: 500000,
    ),
    Pitch(
      id: 'p2',
      studentId: 's2',
      studentName: 'Priya Patel',
      institutionName: 'NIT Trichy',
      title: 'Smart Agriculture IoT System',
      tagline: 'Empowering farmers with real-time crop monitoring',
      description: 'IoT-based solution that monitors soil moisture, temperature, and crop health in real-time, helping farmers make data-driven decisions and increase yield.',
      category: PitchCategory.iot,
      fundingRequested: 350000,
      status: PitchStatus.shortlisted,
      aiSummary: 'IoT system for real-time agricultural monitoring and optimization.',
      teamMembers: ['Priya Patel', 'Rajesh Iyer'],
      createdAt: DateTime.now().subtract(const Duration(days: 10)),
      views: 189,
      shortlistedBy: ['c2', 'c3'],
    ),
    Pitch(
      id: 'p3',
      studentId: 's3',
      studentName: 'Arjun Kumar',
      institutionName: 'BITS Pilani',
      title: 'Blockchain-Based Supply Chain',
      tagline: 'Transparent and secure supply chain management',
      description: 'A blockchain solution that provides end-to-end transparency in supply chains, reducing fraud and improving efficiency across multiple industries.',
      category: PitchCategory.blockchain,
      fundingRequested: 750000,
      status: PitchStatus.approved,
      aiSummary: 'Blockchain platform for transparent supply chain tracking.',
      teamMembers: ['Arjun Kumar', 'Neha Singh', 'Karan Patel', 'Divya Reddy'],
      createdAt: DateTime.now().subtract(const Duration(days: 8)),
      views: 312,
      shortlistedBy: ['c1'],
    ),
    Pitch(
      id: 'p4',
      studentId: 's1',
      studentName: 'Rahul Sharma',
      institutionName: 'IIT Delhi',
      title: 'EdTech Learning Platform',
      tagline: 'Personalized learning experiences for every student',
      description: 'An adaptive learning platform that customizes educational content based on individual student performance and learning pace.',
      category: PitchCategory.edtech,
      fundingRequested: 400000,
      status: PitchStatus.pending,
      teamMembers: ['Rahul Sharma', 'Pooja Sharma'],
      createdAt: DateTime.now().subtract(const Duration(days: 5)),
      views: 156,
    ),
    Pitch(
      id: 'p5',
      studentId: 's2',
      studentName: 'Priya Patel',
      institutionName: 'NIT Trichy',
      title: 'Green Energy Optimizer',
      tagline: 'Maximizing renewable energy efficiency',
      description: 'Smart energy management system that optimizes the usage of solar and wind power for residential and commercial buildings.',
      category: PitchCategory.greentech,
      fundingRequested: 600000,
      status: PitchStatus.pending,
      teamMembers: ['Priya Patel', 'Aditya Verma', 'Sanjay Kumar'],
      createdAt: DateTime.now().subtract(const Duration(days: 3)),
      views: 98,
    ),
  ];

  // Mock Transactions
  static final List<Transaction> transactions = [
    Transaction(
      id: 't1',
      pitchId: 'p1',
      pitchTitle: 'AI-Powered Healthcare Assistant',
      studentId: 's1',
      studentName: 'Rahul Sharma',
      companyId: 'c1',
      companyName: 'TechCorp India',
      amount: 500000,
      status: TransactionStatus.completed,
      timestamp: DateTime.now().subtract(const Duration(days: 5)),
      paymentMethod: PaymentMethod.bankTransfer,
      notes: 'Excited to support this innovative healthcare solution!',
    ),
    Transaction(
      id: 't2',
      pitchId: 'p3',
      pitchTitle: 'Blockchain-Based Supply Chain',
      studentId: 's3',
      studentName: 'Arjun Kumar',
      companyId: 'c2',
      companyName: 'Innovate Labs',
      amount: 300000,
      status: TransactionStatus.pending,
      timestamp: DateTime.now().subtract(const Duration(days: 2)),
      paymentMethod: PaymentMethod.upi,
    ),
  ];

  // Mock Notifications
  static List<NotificationModel> getNotificationsForUser(String userId) {
    return [
      NotificationModel(
        id: 'n1',
        userId: userId,
        type: NotificationType.pitchUpdate,
        title: 'Pitch Status Updated',
        message: 'Your pitch "AI-Powered Healthcare Assistant" has been shortlisted!',
        timestamp: DateTime.now().subtract(const Duration(hours: 2)),
        isRead: false,
        relatedId: 'p1',
      ),
      NotificationModel(
        id: 'n2',
        userId: userId,
        type: NotificationType.funding,
        title: 'Funding Received',
        message: 'TechCorp India has funded your project with ₹5L',
        timestamp: DateTime.now().subtract(const Duration(days: 1)),
        isRead: false,
        relatedId: 't1',
      ),
      NotificationModel(
        id: 'n3',
        userId: userId,
        type: NotificationType.message,
        title: 'New Message',
        message: 'You have a new message from Innovate Labs',
        timestamp: DateTime.now().subtract(const Duration(days: 2)),
        isRead: true,
      ),
    ];
  }

  // Get all users
  static List<User> getAllUsers() {
    return [...students, ...companies, ...admins];
  }

  // Platform Statistics
  static Map<String, dynamic> getPlatformStats() {
    return {
      'totalPitches': pitches.length,
      'totalStudents': students.length,
      'totalCompanies': companies.length,
      'totalFunding': pitches
          .where((p) => p.fundedAmount != null)
          .fold(0.0, (sum, p) => sum + p.fundedAmount!),
      'pendingPitches': pitches.where((p) => p.status == PitchStatus.pending).length,
      'approvedPitches': pitches.where((p) => p.status == PitchStatus.approved).length,
      'fundedPitches': pitches.where((p) => p.status == PitchStatus.funded).length,
    };
  }
}
