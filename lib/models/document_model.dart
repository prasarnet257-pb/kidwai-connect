class DocumentModel {
  final String id;
  final String title;
  final String category; // RWA Bye-Laws, Society Guidelines, Circulars, NBCC Handover, Maintenance Rates
  final String fileUrl;
  final String uploadDate;
  final String fileSize;

  DocumentModel({
    required this.id,
    required this.title,
    required this.category,
    required this.fileUrl,
    required this.uploadDate,
    this.fileSize = '1.2 MB',
  });

  factory DocumentModel.fromMap(Map<String, dynamic> map, String id) {
    return DocumentModel(
      id: id,
      title: map['title'] ?? '',
      category: map['category'] ?? 'General',
      fileUrl: map['fileUrl'] ?? '',
      uploadDate: map['uploadDate'] ?? '',
      fileSize: map['fileSize'] ?? '1.2 MB',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'category': category,
      'fileUrl': fileUrl,
      'uploadDate': uploadDate,
      'fileSize': fileSize,
    };
  }
}
