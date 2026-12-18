class ComplaintModel {
  final String id;
  final String residentUid;
  final String residentName;
  final String residentPhone;
  final String towerNumber;
  final String flatNumber;
  final String category; // Security, Lifts, Water Supply, Electricity, Sanitation, Civil, Parking, Horticulture, Other
  final String title;
  final String description;
  final String photoUrl;
  final String complaintDate;
  final String status; // Submitted, Under Review, Assigned, In Progress, Resolved, Closed
  final String assignedStaffName;
  final String adminRemarks;

  ComplaintModel({
    required this.id,
    required this.residentUid,
    required this.residentName,
    required this.residentPhone,
    required this.towerNumber,
    required this.flatNumber,
    required this.category,
    required this.title,
    required this.description,
    this.photoUrl = '',
    required this.complaintDate,
    this.status = 'Submitted',
    this.assignedStaffName = 'Unassigned',
    this.adminRemarks = '',
  });

  factory ComplaintModel.fromMap(Map<String, dynamic> map, String id) {
    return ComplaintModel(
      id: id,
      residentUid: map['residentUid'] ?? '',
      residentName: map['residentName'] ?? '',
      residentPhone: map['residentPhone'] ?? '',
      towerNumber: map['towerNumber'] ?? '',
      flatNumber: map['flatNumber'] ?? '',
      category: map['category'] ?? 'Other Issues',
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      photoUrl: map['photoUrl'] ?? '',
      complaintDate: map['complaintDate'] ?? '',
      status: map['status'] ?? 'Submitted',
      assignedStaffName: map['assignedStaffName'] ?? 'Unassigned',
      adminRemarks: map['adminRemarks'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'residentUid': residentUid,
      'residentName': residentName,
      'residentPhone': residentPhone,
      'towerNumber': towerNumber,
      'flatNumber': flatNumber,
      'category': category,
      'title': title,
      'description': description,
      'photoUrl': photoUrl,
      'complaintDate': complaintDate,
      'status': status,
      'assignedStaffName': assignedStaffName,
      'adminRemarks': adminRemarks,
    };
  }
}
