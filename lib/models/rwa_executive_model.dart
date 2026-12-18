class RwaExecutiveModel {
  final String id;
  final String name;
  final String designation; // President, Vice President, Secretary, Joint Secretary, Treasurer, Executive Member, Tower Coordinator
  final String towerOrArea;
  final String publicPhoneNumber;
  final String email;
  final String photoUrl;
  final bool isAuthorizedToDisplayContact;
  final int displayOrder;

  RwaExecutiveModel({
    required this.id,
    required this.name,
    required this.designation,
    required this.towerOrArea,
    this.publicPhoneNumber = '',
    this.email = '',
    this.photoUrl = '',
    this.isAuthorizedToDisplayContact = false,
    this.displayOrder = 0,
  });

  factory RwaExecutiveModel.fromMap(Map<String, dynamic> map, String id) {
    return RwaExecutiveModel(
      id: id,
      name: map['name'] ?? '',
      designation: map['designation'] ?? '',
      towerOrArea: map['towerOrArea'] ?? '',
      publicPhoneNumber: map['publicPhoneNumber'] ?? '',
      email: map['email'] ?? '',
      photoUrl: map['photoUrl'] ?? '',
      isAuthorizedToDisplayContact: map['isAuthorizedToDisplayContact'] ?? false,
      displayOrder: map['displayOrder'] ?? 0,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'designation': designation,
      'towerOrArea': towerOrArea,
      'publicPhoneNumber': publicPhoneNumber,
      'email': email,
      'photoUrl': photoUrl,
      'isAuthorizedToDisplayContact': isAuthorizedToDisplayContact,
      'displayOrder': displayOrder,
    };
  }
}
