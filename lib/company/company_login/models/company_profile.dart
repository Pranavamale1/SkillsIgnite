class CompanyProfile {
  final String logo;
  final String name;
  final String email;
  final String phone;
  final String address;
  final String website;
  final String description;

  CompanyProfile({
    required this.logo,
    required this.name,
    required this.email,
    required this.phone,
    required this.address,
    required this.website,
    required this.description,
  });

  CompanyProfile copyWith({
    String? logo,
    String? name,
    String? email,
    String? phone,
    String? address,
    String? website,
    String? description,
  }) {
    return CompanyProfile(
      logo: logo ?? this.logo,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      address: address ?? this.address,
      website: website ?? this.website,
      description: description ?? this.description,
    );
  }
}
