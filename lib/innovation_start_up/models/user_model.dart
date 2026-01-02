enum UserRole { student, company, admin }

class User {
  final String id;
  final String name;
  final String email;
  final UserRole role;
  final String? institutionName; // For students
  final String? companyName; // For companies
  final double walletBalance; // For students

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
    this.institutionName,
    this.companyName,
    this.walletBalance = 0,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      role: UserRole.values.firstWhere(
        (e) => e.toString() == 'UserRole.${json['role']}',
      ),
      institutionName: json['institutionName'],
      companyName: json['companyName'],
      walletBalance: (json['walletBalance'] ?? 0).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'role': role.toString().split('.').last,
      'institutionName': institutionName,
      'companyName': companyName,
      'walletBalance': walletBalance,
    };
  }

  User copyWith({
    String? id,
    String? name,
    String? email,
    UserRole? role,
    String? institutionName,
    String? companyName,
    double? walletBalance,
  }) {
    return User(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      role: role ?? this.role,
      institutionName: institutionName ?? this.institutionName,
      companyName: companyName ?? this.companyName,
      walletBalance: walletBalance ?? this.walletBalance,
    );
  }
}
