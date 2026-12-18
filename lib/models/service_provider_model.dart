class ServiceProviderModel {
  final String id;
  final String name;
  final String category; // House Maids, Cooks, Drivers, Plumbers, Electricians, etc.
  final String phoneNumber;
  final String photoUrl;
  final String availability; // Full Time, Part Time, On-Call, 09:00 AM - 06:00 PM
  final List<String> towersServed;
  final String experienceYears;
  final String description;
  final bool isRwaVerified;
  final String verificationBadgeDate;

  ServiceProviderModel({
    required this.id,
    required this.name,
    required this.category,
    required this.phoneNumber,
    this.photoUrl = '',
    this.availability = 'Available',
    required this.towersServed,
    this.experienceYears = '1+ Year',
    this.description = '',
    this.isRwaVerified = true,
    this.verificationBadgeDate = '',
  });

  factory ServiceProviderModel.fromMap(Map<String, dynamic> map, String id) {
    return ServiceProviderModel(
      id: id,
      name: map['name'] ?? '',
      category: map['category'] ?? '',
      phoneNumber: map['phoneNumber'] ?? '',
      photoUrl: map['photoUrl'] ?? '',
      availability: map['availability'] ?? 'Available',
      towersServed: List<String>.from(map['towersServed'] ?? []),
      experienceYears: map['experienceYears'] ?? '1+ Year',
      description: map['description'] ?? '',
      isRwaVerified: map['isRwaVerified'] ?? true,
      verificationBadgeDate: map['verificationBadgeDate'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'category': category,
      'phoneNumber': phoneNumber,
      'photoUrl': photoUrl,
      'availability': availability,
      'towersServed': towersServed,
      'experienceYears': experienceYears,
      'description': description,
      'isRwaVerified': isRwaVerified,
      'verificationBadgeDate': verificationBadgeDate,
    };
  }
}
