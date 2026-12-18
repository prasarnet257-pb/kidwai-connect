class UserModel {
  final String uid;
  final String fullName;
  final String phoneNumber;
  final String towerNumber;
  final String flatNumber;
  final String email;
  final String residentCategory; // Owner, Tenant, Family Member
  final String role; // Super Administrator, RWA President, RWA Secretary, RWA Executive Member, Tower Coordinator, Verified Resident, Shopkeeper, Public Guest
  final bool isVerified;
  final String photoUrl;
  final String createdAt;
  final bool consentShareContact;

  UserModel({
    required this.uid,
    required this.fullName,
    required this.phoneNumber,
    required this.towerNumber,
    required this.flatNumber,
    this.email = '',
    required this.residentCategory,
    required this.role,
    this.isVerified = false,
    this.photoUrl = '',
    required this.createdAt,
    this.consentShareContact = false,
  });

  factory UserModel.fromMap(Map<String, dynamic> map, String id) {
    return UserModel(
      uid: id,
      fullName: map['fullName'] ?? '',
      phoneNumber: map['phoneNumber'] ?? '',
      towerNumber: map['towerNumber'] ?? '',
      flatNumber: map['flatNumber'] ?? '',
      email: map['email'] ?? '',
      residentCategory: map['residentCategory'] ?? 'Owner',
      role: map['role'] ?? 'Verified Resident',
      isVerified: map['isVerified'] ?? false,
      photoUrl: map['photoUrl'] ?? '',
      createdAt: map['createdAt'] ?? '',
      consentShareContact: map['consentShareContact'] ?? false,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'fullName': fullName,
      'phoneNumber': phoneNumber,
      'towerNumber': towerNumber,
      'flatNumber': flatNumber,
      'email': email,
      'residentCategory': residentCategory,
      'role': role,
      'isVerified': isVerified,
      'photoUrl': photoUrl,
      'createdAt': createdAt,
      'consentShareContact': consentShareContact,
    };
  }

  bool get isAdmin =>
      role == 'Super Administrator' ||
      role == 'RWA President' ||
      role == 'RWA Secretary' ||
      role == 'RWA Executive Member';

  bool get isShopkeeper => role == 'Shopkeeper';
}
