class NoticeModel {
  final String id;
  final String title;
  final String description;
  final String category; // Water, Electricity, Lift, Security, Parking, RWA Meeting, GBM, Festival, NBCC
  final String datePublished;
  final String publishedBy;
  final String imageUrl;
  final String attachmentPdfUrl;
  final bool isImportant;
  final bool isPublic;

  NoticeModel({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.datePublished,
    this.publishedBy = 'RWA Office',
    this.imageUrl = '',
    this.attachmentPdfUrl = '',
    this.isImportant = false,
    this.isPublic = true,
  });

  factory NoticeModel.fromMap(Map<String, dynamic> map, String id) {
    return NoticeModel(
      id: id,
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      category: map['category'] ?? 'General',
      datePublished: map['datePublished'] ?? '',
      publishedBy: map['publishedBy'] ?? 'RWA Office',
      imageUrl: map['imageUrl'] ?? '',
      attachmentPdfUrl: map['attachmentPdfUrl'] ?? '',
      isImportant: map['isImportant'] ?? false,
      isPublic: map['isPublic'] ?? true,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'description': description,
      'category': category,
      'datePublished': datePublished,
      'publishedBy': publishedBy,
      'imageUrl': imageUrl,
      'attachmentPdfUrl': attachmentPdfUrl,
      'isImportant': isImportant,
      'isPublic': isPublic,
    };
  }
}
