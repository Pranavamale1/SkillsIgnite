
class UserInput {
  final String age;
  final String gender;
  final String fitnessGoal;
  final String experienceLevel;
  final List<String> equipment;

  UserInput({
    required this.age,
    required this.gender,
    required this.fitnessGoal,
    required this.experienceLevel,
    required this.equipment,
  });

  Map<String, dynamic> toJson() => {
        'age': age,
        'gender': gender,
        'fitnessGoal': fitnessGoal,
        'experienceLevel': experienceLevel,
        'equipment': equipment,
      };

  factory UserInput.fromJson(Map<String, dynamic> json) => UserInput(
        age: json['age'] ?? '',
        gender: json['gender'] ?? '',
        fitnessGoal: json['fitnessGoal'] ?? '',
        experienceLevel: json['experienceLevel'] ?? '',
        equipment: List<String>.from(json['equipment'] ?? []),
      );

  UserInput copyWith({
    String? age,
    String? gender,
    String? fitnessGoal,
    String? experienceLevel,
    List<String>? equipment,
  }) {
    return UserInput(
      age: age ?? this.age,
      gender: gender ?? this.gender,
      fitnessGoal: fitnessGoal ?? this.fitnessGoal,
      experienceLevel: experienceLevel ?? this.experienceLevel,
      equipment: equipment ?? this.equipment,
    );
  }
}