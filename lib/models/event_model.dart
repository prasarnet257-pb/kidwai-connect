class EventModel {
  final String id;
  final String title;
  final String description;
  final String eventDate;
  final String time;
  final String venue;
  final String organizer;
  final String imageUrl;
  final bool isPublic;

  EventModel({
    required this.id,
    required this.title,
    required this.description,
    required this.eventDate,
    required this.time,
    required this.venue,
    this.organizer = 'RWA Cultural Committee',
    this.imageUrl = '',
    this.isPublic = true,
  });

  factory EventModel.fromMap(Map<String, dynamic> map, String id) {
    return EventModel(
      id: id,
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      eventDate: map['eventDate'] ?? '',
      time: map['time'] ?? '',
      venue: map['venue'] ?? '',
      organizer: map['organizer'] ?? 'RWA Cultural Committee',
      imageUrl: map['imageUrl'] ?? '',
      isPublic: map['isPublic'] ?? true,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'description': description,
      'eventDate': eventDate,
      'time': time,
      'venue': venue,
      'organizer': organizer,
      'imageUrl': imageUrl,
      'isPublic': isPublic,
    };
  }
}
