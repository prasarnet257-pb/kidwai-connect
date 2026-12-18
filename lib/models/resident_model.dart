class ResidentModel {
  final String id;
  final String name;
  final String towerNumber;
  final String floorNumber;
  final String flatNumber;
  final String residentCategory; // Owner, Tenant, Family Member
  final String photoUrl;
  final String publicPhone;
  final bool hasConsentedToContact;
  final bool isVerified;

  ResidentModel({
    required this.id,
    required this.name,
    required this.towerNumber,
    required this.floorNumber,
    required this.flatNumber,
    required this.residentCategory,
    this.photoUrl = '',
    this.publicPhone = '',
    this.hasConsentedToContact = false,
    this.isVerified = true,
  });

  factory ResidentModel.fromMap(Map<String, dynamic> map, String id) {
    return ResidentModel(
      id: id,
      name: map['name'] ?? '',
      towerNumber: map['towerNumber'] ?? '',
      floorNumber: map['floorNumber'] ?? '',
      flatNumber: map['flatNumber'] ?? '',
      residentCategory: map['residentCategory'] ?? 'Owner',
      photoUrl: map['photoUrl'] ?? '',
      publicPhone: map['publicPhone'] ?? '',
      hasConsentedToContact: map['hasConsentedToContact'] ?? false,
      isVerified: map['isVerified'] ?? true,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'towerNumber': towerNumber,
      'floorNumber': floorNumber,
      'flatNumber': flatNumber,
      'residentCategory': residentCategory,
      'photoUrl': photoUrl,
      'publicPhone': publicPhone,
      'hasConsentedToContact': hasConsentedToContact,
      'isVerified': isVerified,
    };
  }
}
