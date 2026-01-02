class AdminProfileModel {
  String fullName;
  String email;
  String? phoneNumber;
  String? bio;
  bool is2FAEnabled;
  bool emailNotificationsEnabled;
  String selectedTheme;
  String selectedLanguage;
  String? profilePicUrl;

  AdminProfileModel({
    required this.fullName,
    required this.email,
    this.phoneNumber,
    this.bio,
    this.is2FAEnabled = false,
    this.emailNotificationsEnabled = true,
    this.selectedTheme = 'Light',
    this.selectedLanguage = 'English',
    this.profilePicUrl,
  });

  factory AdminProfileModel.fromMap(Map<String, dynamic> data) {
    return AdminProfileModel(
      fullName: data['fullName'] ?? '',
      email: data['email'] ?? '',
      phoneNumber: data['phoneNumber'],
      bio: data['bio'],
      is2FAEnabled: data['is2FAEnabled'] ?? false,
      emailNotificationsEnabled: data['emailNotificationsEnabled'] ?? true,
      selectedTheme: data['selectedTheme'] ?? 'Light',
      selectedLanguage: data['selectedLanguage'] ?? 'English',
      profilePicUrl: data['profilePicUrl'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'fullName': fullName,
      'email': email,
      'phoneNumber': phoneNumber,
      'bio': bio,
      'is2FAEnabled': is2FAEnabled,
      'emailNotificationsEnabled': emailNotificationsEnabled,
      'selectedTheme': selectedTheme,
      'selectedLanguage': selectedLanguage,
      'profilePicUrl': profilePicUrl,
    };
  }
}
