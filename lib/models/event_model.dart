// lib/models/event_model.dart
class Event {
  String title;
  String category;
  DateTime date;
  String time;
  String? location;
  String? notes;
  bool isDone;

  Event({
    required this.title,
    required this.category,
    required this.date,
    required this.time,
    this.location,
    this.notes,
    this.isDone = false,
  });

  factory Event.fromJson(Map<String, dynamic> json) => Event(
    title: json['title'] as String,
    category: json['category'] as String,
    date: DateTime.parse(json['date'] as String),
    time: json['time'] as String,
    location: json['location'] as String?,
    notes: json['notes'] as String?,
    isDone: json['isDone'] as bool? ?? false,
  );

  Map<String, dynamic> toJson() => {
    'title': title,
    'category': category,
    'date': date.toIso8601String(),
    'time': time,
    'location': location,
    'notes': notes,
    'isDone': isDone,
  };
}
