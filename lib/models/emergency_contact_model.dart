class EmergencyContactModel {
  final String id;
  final String title;
  final String category; // Police, Fire, Ambulance, Hospital, RWA, Security, Electricity/Water, Lift Emergency
  final String phoneNumber;
  final String alternateNumber;
  final String description;
  final String iconName;

  EmergencyContactModel({
    required this.id,
    required this.title,
    required this.category,
    required this.phoneNumber,
    this.alternateNumber = '',
    this.description = '',
    this.iconName = 'phone',
  });

  factory EmergencyContactModel.fromMap(Map<String, dynamic> map, String id) {
    return EmergencyContactModel(
      id: id,
      title: map['title'] ?? '',
      category: map['category'] ?? 'General',
      phoneNumber: map['phoneNumber'] ?? '',
      alternateNumber: map['alternateNumber'] ?? '',
      description: map['description'] ?? '',
      iconName: map['iconName'] ?? 'phone',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'category': category,
      'phoneNumber': phoneNumber,
      'alternateNumber': alternateNumber,
      'description': description,
      'iconName': iconName,
    };
  }
}
