class Event {
  final int? id;
  final String title;
  final DateTime date;
  final String? startTime;
  final String? endTime;
  final String? location;
  final String category;
  final String? notes;
  final DateTime createdAt;

  Event({
    this.id,
    required this.title,
    required this.date,
    this.startTime,
    this.endTime,
    this.location,
    this.category = 'Personal',
    this.notes,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'date': date.toIso8601String(),
      'startTime': startTime,
      'endTime': endTime,
      'location': location,
      'category': category,
      'notes': notes,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory Event.fromMap(Map<String, dynamic> map) {
    return Event(
      id: map['id'],
      title: map['title'],
      date: DateTime.parse(map['date']),
      startTime: map['startTime'],
      endTime: map['endTime'],
      location: map['location'],
      category: map['category'] ?? 'Personal',
      notes: map['notes'],
      createdAt: DateTime.parse(map['createdAt']),
    );
  }

  Event copyWith({
    int? id,
    String? title,
    DateTime? date,
    String? startTime,
    String? endTime,
    String? location,
    String? category,
    String? notes,
  }) {
    return Event(
      id: id ?? this.id,
      title: title ?? this.title,
      date: date ?? this.date,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      location: location ?? this.location,
      category: category ?? this.category,
      notes: notes ?? this.notes,
      createdAt: createdAt,
    );
  }
}
