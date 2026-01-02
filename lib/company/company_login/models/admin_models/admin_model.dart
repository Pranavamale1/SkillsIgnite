class AdminModel {
  String? email;
  String? password;
  bool rememberMe;

  AdminModel({this.email, this.password, this.rememberMe = false});

  // Converts model data to a Map (useful for database or local storage)
  Map<String, dynamic> toMap() {
    return {'email': email, 'password': password, 'rememberMe': rememberMe};
  }

  // Creates a model object from a Map
  factory AdminModel.fromMap(Map<String, dynamic> map) {
    return AdminModel(
      email: map['email'],
      password: map['password'],
      rememberMe: map['rememberMe'] ?? false,
    );
  }

  // Clears sensitive information (optional)
  void clearSensitiveData() {
    password = '';
  }
}
